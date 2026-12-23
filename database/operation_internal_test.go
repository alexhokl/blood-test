package database

import (
	"errors"
	"path/filepath"
	"testing"
	"time"

	"gorm.io/gorm"
)

// The values below are made up. Real results never go into this repository.

func openTestDB(t *testing.T) *gorm.DB {
	t.Helper()
	db, err := Open(filepath.Join(t.TempDir(), "test.db"))
	if err != nil {
		t.Fatalf("Open: %v", err)
	}
	return db
}

func ptr(v float64) *float64 { return &v }

func mustUser(t *testing.T, db *gorm.DB, name string) uint {
	t.Helper()
	u, err := EnsureUser(db, name)
	if err != nil {
		t.Fatalf("EnsureUser: %v", err)
	}
	return u.ID
}

func seedTests(t *testing.T, db *gorm.DB, userID uint) {
	t.Helper()
	for _, test := range []Test{
		{Code: "ldl_cholesterol", Name: "LDL Cholesterol", Panel: "Lipid Profile", Aliases: []string{"LDL", "LDL Cholesterol", " ldl "}},
		{Code: "hdl_cholesterol", Name: "HDL Cholesterol", Panel: "Lipid Profile"},
		{Code: "blood_group", Name: "Blood Group", Panel: "Serology"},
	} {
		if _, err := UpsertTest(db, userID, test); err != nil {
			t.Fatalf("UpsertTest: %v", err)
		}
	}
}

var day1 = time.Date(2024, 1, 2, 1, 30, 0, 0, time.UTC)
var day2 = time.Date(2024, 6, 3, 2, 0, 0, 0, time.UTC)

func TestOpenIsIdempotent(t *testing.T) {
	path := filepath.Join(t.TempDir(), "test.db")
	for i := 0; i < 2; i++ {
		if _, err := Open(path); err != nil {
			t.Fatalf("Open #%d: %v", i+1, err)
		}
	}
}

func TestStatus(t *testing.T) {
	cases := []struct {
		name string
		r    Result
		want Status
	}{
		{"no value", Result{RefHigh: ptr(5)}, StatusUnknown},
		{"no range", Result{ValueNumber: ptr(5)}, StatusUnknown},
		{"low", Result{ValueNumber: ptr(1), RefLow: ptr(2), RefHigh: ptr(3)}, StatusLow},
		{"high", Result{ValueNumber: ptr(4), RefLow: ptr(2), RefHigh: ptr(3)}, StatusHigh},
		{"on bound", Result{ValueNumber: ptr(3), RefHigh: ptr(3)}, StatusNormal},
		{"lower bound only", Result{ValueNumber: ptr(1.5), RefLow: ptr(1)}, StatusNormal},
	}
	for _, c := range cases {
		if got := c.r.Status(); got != c.want {
			t.Errorf("%s: got %v, want %v", c.name, got, c.want)
		}
	}
}

func TestUpsertTest(t *testing.T) {
	db := openTestDB(t)
	u := mustUser(t, db, "a")
	seedTests(t, db, u)

	got, err := UpsertTest(db, u, Test{Code: " LDL_Cholesterol ", Name: "LDL-C", Panel: "Lipids"})
	if err != nil {
		t.Fatal(err)
	}
	if got.Code != "ldl_cholesterol" || got.Name != "LDL-C" || len(got.Aliases) != 0 {
		t.Errorf("unexpected upsert result %+v", got)
	}
	tests, _ := ListTests(db, u)
	if len(tests) != 3 {
		t.Errorf("got %d tests, want 3", len(tests))
	}
	if _, err := UpsertTest(db, u, Test{Code: "x"}); !errors.Is(err, ErrInvalid) {
		t.Errorf("missing name: got %v", err)
	}
}

func TestCleanAliases(t *testing.T) {
	got := cleanAliases([]string{"LDL", " ldl ", "", "DL Cholesterol"})
	if len(got) != 2 || got[0] != "DL Cholesterol" || got[1] != "LDL" {
		t.Errorf("got %v", got)
	}
}

func TestReportLifecycle(t *testing.T) {
	db := openTestDB(t)
	u := mustUser(t, db, "a")
	other := mustUser(t, db, "b")
	seedTests(t, db, u)

	report, err := CreateReport(db, u, Report{Lab: "Lab A", LabNumber: "001", CollectedAt: day1}, []ResultInput{
		{TestCode: "ldl_cholesterol", Result: Result{ValueNumber: ptr(3.1), Unit: "mmol/L", RefHigh: ptr(3.3), RefText: "<3.3"}},
		{TestCode: "blood_group", Result: Result{ValueText: "O Positive"}},
	})
	if err != nil {
		t.Fatalf("CreateReport: %v", err)
	}
	if len(report.Results) != 2 {
		t.Fatalf("got %d results", len(report.Results))
	}

	if _, err := CreateReport(db, u, Report{Lab: "Lab A", LabNumber: "001", CollectedAt: day2}, nil); !errors.Is(err, ErrConflict) {
		t.Errorf("duplicate lab number: got %v", err)
	}
	if _, err := CreateReport(db, u, Report{Lab: "Lab A", LabNumber: "002", CollectedAt: day2}, []ResultInput{{TestCode: "nope", Result: Result{ValueText: "x"}}}); !errors.Is(err, ErrInvalid) {
		t.Errorf("unknown test: got %v", err)
	}
	if reports, _ := ListReports(db, u, ReportFilter{}); len(reports) != 1 {
		t.Errorf("failed create left %d reports", len(reports))
	}
	if _, err := GetReport(db, other, report.ID); !errors.Is(err, ErrNotFound) {
		t.Errorf("other user read the report: %v", err)
	}

	report.Notes = "fasting"
	updated, err := UpdateReport(db, u, *report)
	if err != nil || updated.Notes != "fasting" || len(updated.Results) != 2 {
		t.Fatalf("UpdateReport: %v %+v", err, updated)
	}

	added, err := AddResult(db, u, report.ID, ResultInput{TestCode: "hdl_cholesterol", Result: Result{ValueNumber: ptr(1.2), RefLow: ptr(1.0)}})
	if err != nil {
		t.Fatalf("AddResult: %v", err)
	}
	if added.Test.Code != "hdl_cholesterol" || added.Status() != StatusNormal {
		t.Errorf("unexpected added result %+v", added)
	}
	if _, err := AddResult(db, u, report.ID, ResultInput{TestCode: "hdl_cholesterol", Result: Result{ValueNumber: ptr(1)}}); !errors.Is(err, ErrConflict) {
		t.Errorf("duplicate test in report: got %v", err)
	}

	changed, err := UpdateResult(db, u, added.ID, ResultInput{TestCode: "hdl_cholesterol", Result: Result{ValueNumber: ptr(0.8), RefLow: ptr(1.0)}})
	if err != nil || changed.Status() != StatusLow {
		t.Fatalf("UpdateResult: %v %+v", err, changed)
	}
	if err := DeleteResult(db, other, added.ID); !errors.Is(err, ErrNotFound) {
		t.Errorf("other user deleted a result: %v", err)
	}
	if err := DeleteResult(db, u, added.ID); err != nil {
		t.Errorf("DeleteResult: %v", err)
	}

	if err := DeleteReport(db, u, report.ID); err != nil {
		t.Fatalf("DeleteReport: %v", err)
	}
	var count int64
	db.Model(&Result{}).Count(&count)
	if count != 0 {
		t.Errorf("%d results left after deleting the report", count)
	}
	if err := DeleteReport(db, u, report.ID); !errors.Is(err, ErrNotFound) {
		t.Errorf("second delete: %v", err)
	}
}

func TestListReportsFilterAndTrend(t *testing.T) {
	db := openTestDB(t)
	u := mustUser(t, db, "a")
	seedTests(t, db, u)
	for i, at := range []time.Time{day2, day1} {
		_, err := CreateReport(db, u, Report{Lab: "Lab A", LabNumber: string(rune('1' + i)), CollectedAt: at}, []ResultInput{
			{TestCode: "ldl_cholesterol", Result: Result{ValueNumber: ptr(float64(i + 2))}},
		})
		if err != nil {
			t.Fatal(err)
		}
	}
	all, _ := ListReports(db, u, ReportFilter{})
	if len(all) != 2 || !all[0].CollectedAt.Equal(day1) {
		t.Fatalf("reports not oldest first: %+v", all)
	}
	from := day1.Add(time.Hour)
	later, _ := ListReports(db, u, ReportFilter{From: &from})
	if len(later) != 1 {
		t.Errorf("filter: got %d reports", len(later))
	}

	test, points, err := ListResultsByTest(db, u, "LDL_CHOLESTEROL", ReportFilter{})
	if err != nil {
		t.Fatal(err)
	}
	if test.Code != "ldl_cholesterol" || len(points) != 2 || *points[0].Result.ValueNumber != 3 || points[0].Lab != "Lab A" {
		t.Errorf("unexpected trend %+v", points)
	}
	if _, _, err := ListResultsByTest(db, u, "nope", ReportFilter{}); !errors.Is(err, ErrNotFound) {
		t.Errorf("unknown code: %v", err)
	}
}

func TestImportIsIdempotentAndMerges(t *testing.T) {
	db := openTestDB(t)
	u := mustUser(t, db, "a")
	tests := []Test{
		{Code: "ldl_cholesterol", Name: "LDL Cholesterol"},
		{Code: "hdl_cholesterol", Name: "HDL Cholesterol"},
	}
	// The second document repeats draw 001 with one more test, as a lab
	// report does when it prints earlier results beside the new ones.
	reports := []ImportReport{
		{Report: Report{Lab: "Lab A", LabNumber: "001", CollectedAt: day1}, Results: []ResultInput{
			{TestCode: "ldl_cholesterol", Result: Result{ValueNumber: ptr(4)}},
		}},
		{Report: Report{Lab: "Lab A", LabNumber: "002", CollectedAt: day2}, Results: []ResultInput{
			{TestCode: "ldl_cholesterol", Result: Result{ValueNumber: ptr(2)}},
		}},
		{Report: Report{Lab: "Lab A", LabNumber: "001", CollectedAt: day1}, Results: []ResultInput{
			{TestCode: "ldl_cholesterol", Result: Result{ValueNumber: ptr(4)}},
			{TestCode: "hdl_cholesterol", Result: Result{ValueNumber: ptr(1.5)}},
		}},
	}

	first, err := Import(db, u, tests, reports)
	if err != nil {
		t.Fatalf("Import: %v", err)
	}
	want := ImportSummary{TestsUpserted: 2, ReportsCreated: 2, ReportsMerged: 1, ResultsAdded: 3, ResultsSkipped: 1}
	if *first != want {
		t.Errorf("first import: got %+v, want %+v", *first, want)
	}

	second, err := Import(db, u, tests, reports)
	if err != nil {
		t.Fatalf("second Import: %v", err)
	}
	want = ImportSummary{TestsUpserted: 2, ReportsMerged: 3, ResultsSkipped: 4}
	if *second != want {
		t.Errorf("second import: got %+v, want %+v", *second, want)
	}

	// A bad row rolls back the whole batch.
	bad := []ImportReport{
		{Report: Report{Lab: "Lab B", LabNumber: "9", CollectedAt: day1}, Results: []ResultInput{{TestCode: "ldl_cholesterol", Result: Result{ValueNumber: ptr(1)}}}},
		{Report: Report{Lab: "Lab B", LabNumber: "10", CollectedAt: day1}, Results: []ResultInput{{TestCode: "missing", Result: Result{ValueNumber: ptr(1)}}}},
	}
	if _, err := Import(db, u, nil, bad); !errors.Is(err, ErrInvalid) {
		t.Errorf("bad import: got %v", err)
	}
	if reports, _ := ListReports(db, u, ReportFilter{}); len(reports) != 2 {
		t.Errorf("bad import left %d reports, want 2", len(reports))
	}
}
