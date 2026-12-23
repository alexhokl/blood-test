package cmd

import (
	"bytes"
	"strings"
	"testing"
	"time"

	"google.golang.org/protobuf/encoding/protojson"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/timestamppb"

	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

// The values below are made up. Real results never go into this repository.

func TestParseTime(t *testing.T) {
	for _, in := range []string{"2026-01-05", "2026-01-05 09:30", "2026-01-05T09:30", "2026-01-05T09:30:00+08:00"} {
		if _, err := parseTime(in); err != nil {
			t.Errorf("%q: %v", in, err)
		}
	}
	if _, err := parseTime("05/01/2026"); err == nil {
		t.Error("expected an error for an unsupported layout")
	}
	got, _ := parseTime("2026-01-05T09:30:00+08:00")
	if !got.Equal(time.Date(2026, 1, 5, 1, 30, 0, 0, time.UTC)) {
		t.Errorf("zone not honoured: %v", got)
	}
}

func TestParseEndOfDay(t *testing.T) {
	ts, err := parseEndOfDay("2026-01-05")
	if err != nil {
		t.Fatal(err)
	}
	local := ts.AsTime().In(time.Local)
	if local.Day() != 5 || local.Hour() != 23 {
		t.Errorf("got %v", local)
	}
	if ts, _ := parseEndOfDay(""); ts != nil {
		t.Error("empty value gave a bound")
	}
}

func TestSetValue(t *testing.T) {
	r := &pb.Result{}
	setValue(r, " 5.20 ")
	if r.ValueNumber == nil || r.GetValueNumber() != 5.2 || r.GetValueText() != "" {
		t.Errorf("number: %v", r)
	}
	setValue(r, "A Positive")
	if r.ValueNumber != nil || r.GetValueText() != "A Positive" {
		t.Errorf("text: %v", r)
	}
}

func TestFormatRange(t *testing.T) {
	cases := map[string]*pb.ReferenceRange{
		"":         nil,
		"<5.2":     {High: proto.Float64(5.2), Text: "<5.2"},
		"40 - 129": {Low: proto.Float64(40), High: proto.Float64(129)},
		">=1":      {Low: proto.Float64(1)},
		"<=21":     {High: proto.Float64(21)},
	}
	for want, ref := range cases {
		if got := formatRange(ref); got != want {
			t.Errorf("got %q, want %q", got, want)
		}
	}
}

func TestValidateOutputFormat(t *testing.T) {
	if validateOutputFormat("json") != nil || validateOutputFormat("table") != nil {
		t.Error("valid formats rejected")
	}
	if validateOutputFormat("yaml") == nil {
		t.Error("yaml accepted")
	}
}

func TestReadImportFileRejectsUnknownFields(t *testing.T) {
	if _, err := readImportFile(strings.NewReader(`{"reports":[{"lab":"A","labnumber":"1"}]}`)); err == nil {
		t.Error("misspelt key accepted")
	}
	req, err := readImportFile(strings.NewReader(`{"tests":[{"code":"x","name":"X"}],"reports":[{"lab":"A","lab_number":"1","collected_at":"2026-01-05T09:30:00+08:00","results":[{"test_code":"x","value_number":1.5}]}]}`))
	if err != nil {
		t.Fatal(err)
	}
	if req.GetReports()[0].GetResults()[0].GetValueNumber() != 1.5 {
		t.Errorf("unexpected request %v", req)
	}
}

func TestExportRoundTrips(t *testing.T) {
	reports := []*pb.Report{{
		Id: 9, Lab: "Lab A", LabNumber: "1", CollectedAt: timestamppb.New(time.Date(2026, 1, 5, 1, 30, 0, 0, time.UTC)),
		Results: []*pb.Result{
			{Id: 3, ReportId: 9, TestCode: "x", ValueNumber: proto.Float64(1.5), Reference: &pb.ReferenceRange{High: proto.Float64(2)}, Status: pb.ResultStatus_RESULT_STATUS_NORMAL},
			{Id: 4, ReportId: 9, TestCode: "y", ValueText: "Negative", Reference: &pb.ReferenceRange{}},
		},
	}}
	exported := exportRequest([]*pb.Test{{Code: "x", Name: "X"}, {Code: "y", Name: "Y"}}, reports)

	var buf bytes.Buffer
	if err := writeJSON(&buf, exported); err != nil {
		t.Fatal(err)
	}
	if strings.Contains(buf.String(), `"id"`) || strings.Contains(buf.String(), "status") {
		t.Errorf("export carries server fields:\n%s", buf.String())
	}
	back, err := readImportFile(&buf)
	if err != nil {
		t.Fatal(err)
	}
	if !proto.Equal(back, exported) {
		t.Errorf("round trip changed the request:\n%s\n%s", protojson.Format(back), protojson.Format(exported))
	}
	if back.GetReports()[0].GetResults()[1].Reference != nil {
		t.Error("empty reference range kept")
	}
}

func TestWriteReportTableCountsOutOfRange(t *testing.T) {
	var buf bytes.Buffer
	err := writeReportTable(&buf, []*pb.Report{{
		Id: 1, Lab: "Lab A", LabNumber: "1", CollectedAt: timestamppb.Now(),
		Results: []*pb.Result{{Status: pb.ResultStatus_RESULT_STATUS_HIGH}, {Status: pb.ResultStatus_RESULT_STATUS_NORMAL}},
	}})
	if err != nil {
		t.Fatal(err)
	}
	lines := strings.Split(strings.TrimSpace(buf.String()), "\n")
	fields := strings.Fields(lines[len(lines)-1])
	if len(lines) != 2 || fields[len(fields)-2] != "2" || fields[len(fields)-1] != "1" {
		t.Errorf("unexpected table:\n%s", buf.String())
	}
}
