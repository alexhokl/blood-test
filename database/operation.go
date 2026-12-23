package database

import (
	"errors"
	"fmt"
	"sort"
	"strings"
	"time"

	"gorm.io/gorm"
	"gorm.io/gorm/clause"
)

// LocalUsername is the user the server runs as when Tailscale authentication
// is not enabled.
const LocalUsername = "local"

// Errors returned by the operations. The gRPC layer maps them to status codes.
var (
	ErrNotFound = errors.New("not found")
	ErrInvalid  = errors.New("invalid argument")
	ErrConflict = errors.New("already exists")
)

func invalid(format string, args ...any) error {
	return fmt.Errorf("%w: %s", ErrInvalid, fmt.Sprintf(format, args...))
}

// EnsureUser resolves a username to a user, creating it on first sight.
func EnsureUser(db *gorm.DB, username string) (*User, error) {
	var user User
	if err := db.FirstOrCreate(&user, User{Username: username}).Error; err != nil {
		return nil, fmt.Errorf("failed to resolve the user: %w", err)
	}
	return &user, nil
}

// NormaliseCode trims a test code and lower cases it.
func NormaliseCode(code string) string {
	return strings.ToLower(strings.TrimSpace(code))
}

// --- Tests ------------------------------------------------------------------

// ListTests returns the user's catalogue ordered by panel then name.
func ListTests(db *gorm.DB, userID uint) ([]Test, error) {
	var tests []Test
	if err := db.Where("user_id = ?", userID).Order("panel, name").Find(&tests).Error; err != nil {
		return nil, fmt.Errorf("failed to list tests: %w", err)
	}
	return tests, nil
}

// GetTestByCode returns the user's test with the given code.
func GetTestByCode(db *gorm.DB, userID uint, code string) (*Test, error) {
	var test Test
	err := db.Where("user_id = ? AND code = ?", userID, NormaliseCode(code)).First(&test).Error
	if errors.Is(err, gorm.ErrRecordNotFound) {
		return nil, fmt.Errorf("test %q: %w", NormaliseCode(code), ErrNotFound)
	}
	if err != nil {
		return nil, fmt.Errorf("failed to get test: %w", err)
	}
	return &test, nil
}

// UpsertTest creates the test or replaces the name, panel and aliases of the
// one with the same code.
func UpsertTest(db *gorm.DB, userID uint, in Test) (*Test, error) {
	in.Code = NormaliseCode(in.Code)
	in.Name = strings.TrimSpace(in.Name)
	in.Panel = strings.TrimSpace(in.Panel)
	if in.Code == "" {
		return nil, invalid("test code is required")
	}
	if in.Name == "" {
		return nil, invalid("name of test %q is required", in.Code)
	}
	in.Aliases = cleanAliases(in.Aliases)

	var test Test
	err := db.Where("user_id = ? AND code = ?", userID, in.Code).First(&test).Error
	switch {
	case errors.Is(err, gorm.ErrRecordNotFound):
		test = Test{UserID: userID, Code: in.Code, Name: in.Name, Panel: in.Panel, Aliases: in.Aliases}
		if err := db.Create(&test).Error; err != nil {
			return nil, fmt.Errorf("failed to create test: %w", err)
		}
	case err != nil:
		return nil, fmt.Errorf("failed to get test: %w", err)
	default:
		test.Name, test.Panel, test.Aliases = in.Name, in.Panel, in.Aliases
		if err := db.Save(&test).Error; err != nil {
			return nil, fmt.Errorf("failed to update test: %w", err)
		}
	}
	return &test, nil
}

func cleanAliases(aliases []string) []string {
	seen := map[string]bool{}
	out := []string{}
	for _, a := range aliases {
		a = strings.TrimSpace(a)
		if a == "" || seen[strings.ToLower(a)] {
			continue
		}
		seen[strings.ToLower(a)] = true
		out = append(out, a)
	}
	sort.Strings(out)
	return out
}

// --- Reports ----------------------------------------------------------------

// ReportFilter limits ListReports and ListResultsByTest to a collection
// window. A nil bound is open.
type ReportFilter struct {
	From *time.Time
	To   *time.Time
}

func (f ReportFilter) apply(q *gorm.DB, column string) *gorm.DB {
	if f.From != nil {
		q = q.Where(column+" >= ?", f.From.UTC())
	}
	if f.To != nil {
		q = q.Where(column+" <= ?", f.To.UTC())
	}
	return q
}

func preloadResults(q *gorm.DB) *gorm.DB {
	return q.Preload("Results", func(db *gorm.DB) *gorm.DB {
		return db.Joins("Test").Order("Test.panel, Test.name")
	})
}

// ListReports returns the user's reports with results, oldest first.
func ListReports(db *gorm.DB, userID uint, filter ReportFilter) ([]Report, error) {
	q := filter.apply(db.Where("user_id = ?", userID), "collected_at")
	var reports []Report
	if err := preloadResults(q).Order("collected_at, id").Find(&reports).Error; err != nil {
		return nil, fmt.Errorf("failed to list reports: %w", err)
	}
	return reports, nil
}

// GetReport returns one of the user's reports with its results.
func GetReport(db *gorm.DB, userID, id uint) (*Report, error) {
	var report Report
	err := preloadResults(db.Where("user_id = ? AND id = ?", userID, id)).First(&report).Error
	if errors.Is(err, gorm.ErrRecordNotFound) {
		return nil, fmt.Errorf("report %d: %w", id, ErrNotFound)
	}
	if err != nil {
		return nil, fmt.Errorf("failed to get report: %w", err)
	}
	return &report, nil
}

// ResultInput is a result as supplied by a caller, referring to its test by
// code.
type ResultInput struct {
	TestCode string
	Result   Result
}

func validateReport(r *Report) error {
	r.Lab = strings.TrimSpace(r.Lab)
	r.LabNumber = strings.TrimSpace(r.LabNumber)
	if r.Lab == "" {
		return invalid("lab is required")
	}
	if r.LabNumber == "" {
		return invalid("lab number is required")
	}
	if r.CollectedAt.IsZero() {
		return invalid("collection time is required")
	}
	r.CollectedAt = r.CollectedAt.UTC()
	if r.ReportedAt != nil {
		t := r.ReportedAt.UTC()
		r.ReportedAt = &t
	}
	return nil
}

// CreateReport creates a report with its results in one transaction.
func CreateReport(db *gorm.DB, userID uint, report Report, results []ResultInput) (*Report, error) {
	if err := validateReport(&report); err != nil {
		return nil, err
	}
	report.ID = 0
	report.UserID = userID
	report.Results = nil

	err := db.Transaction(func(tx *gorm.DB) error {
		if err := tx.Create(&report).Error; err != nil {
			if errors.Is(err, gorm.ErrDuplicatedKey) {
				return fmt.Errorf("report %s %s: %w", report.Lab, report.LabNumber, ErrConflict)
			}
			return fmt.Errorf("failed to create report: %w", err)
		}
		for _, in := range results {
			if _, err := addResult(tx, userID, report.ID, in); err != nil {
				return err
			}
		}
		return nil
	})
	if err != nil {
		return nil, err
	}
	return GetReport(db, userID, report.ID)
}

// UpdateReport replaces the header fields of a report.
func UpdateReport(db *gorm.DB, userID uint, in Report) (*Report, error) {
	if err := validateReport(&in); err != nil {
		return nil, err
	}
	existing, err := GetReport(db, userID, in.ID)
	if err != nil {
		return nil, err
	}
	err = db.Model(&Report{}).Where("id = ?", existing.ID).Updates(map[string]any{
		"lab":          in.Lab,
		"lab_number":   in.LabNumber,
		"specimen":     strings.TrimSpace(in.Specimen),
		"collected_at": in.CollectedAt,
		"reported_at":  in.ReportedAt,
		"source_file":  strings.TrimSpace(in.SourceFile),
		"notes":        strings.TrimSpace(in.Notes),
	}).Error
	if errors.Is(err, gorm.ErrDuplicatedKey) {
		return nil, fmt.Errorf("report %s %s: %w", in.Lab, in.LabNumber, ErrConflict)
	}
	if err != nil {
		return nil, fmt.Errorf("failed to update report: %w", err)
	}
	return GetReport(db, userID, in.ID)
}

// DeleteReport deletes a report and its results.
func DeleteReport(db *gorm.DB, userID, id uint) error {
	return db.Transaction(func(tx *gorm.DB) error {
		res := tx.Where("user_id = ? AND id = ?", userID, id).Delete(&Report{})
		if res.Error != nil {
			return fmt.Errorf("failed to delete report: %w", res.Error)
		}
		if res.RowsAffected == 0 {
			return fmt.Errorf("report %d: %w", id, ErrNotFound)
		}
		// The foreign key cascade covers this when foreign keys are on;
		// deleting explicitly keeps a database opened without them clean.
		if err := tx.Where("report_id = ?", id).Delete(&Result{}).Error; err != nil {
			return fmt.Errorf("failed to delete results: %w", err)
		}
		return nil
	})
}

// --- Results ----------------------------------------------------------------

func prepareResult(tx *gorm.DB, userID uint, in ResultInput) (Result, error) {
	test, err := GetTestByCode(tx, userID, in.TestCode)
	if err != nil {
		if errors.Is(err, ErrNotFound) {
			return Result{}, invalid("unknown test code %q", NormaliseCode(in.TestCode))
		}
		return Result{}, err
	}
	r := in.Result
	r.TestID = test.ID
	r.Test = *test
	r.ValueText = strings.TrimSpace(r.ValueText)
	r.Unit = strings.TrimSpace(r.Unit)
	r.RefText = strings.TrimSpace(r.RefText)
	r.LabFlag = strings.TrimSpace(r.LabFlag)
	r.Comment = strings.TrimSpace(r.Comment)
	if r.ValueNumber == nil && r.ValueText == "" {
		return Result{}, invalid("result of %q has no value", test.Code)
	}
	if r.RefLow != nil && r.RefHigh != nil && *r.RefLow > *r.RefHigh {
		return Result{}, invalid("reference range of %q has low above high", test.Code)
	}
	return r, nil
}

func addResult(tx *gorm.DB, userID, reportID uint, in ResultInput) (*Result, error) {
	r, err := prepareResult(tx, userID, in)
	if err != nil {
		return nil, err
	}
	r.ID = 0
	r.ReportID = reportID
	if err := tx.Omit(clause.Associations).Create(&r).Error; err != nil {
		if errors.Is(err, gorm.ErrDuplicatedKey) {
			return nil, fmt.Errorf("result of %q in report %d: %w", r.Test.Code, reportID, ErrConflict)
		}
		return nil, fmt.Errorf("failed to create result: %w", err)
	}
	return &r, nil
}

// GetResult returns one of the user's results with its test.
func GetResult(db *gorm.DB, userID, id uint) (*Result, error) {
	var result Result
	err := db.Joins("Test").Joins("Report").
		Where("results.id = ? AND Report.user_id = ?", id, userID).
		First(&result).Error
	if errors.Is(err, gorm.ErrRecordNotFound) {
		return nil, fmt.Errorf("result %d: %w", id, ErrNotFound)
	}
	if err != nil {
		return nil, fmt.Errorf("failed to get result: %w", err)
	}
	return &result, nil
}

// AddResult adds a result to one of the user's reports.
func AddResult(db *gorm.DB, userID, reportID uint, in ResultInput) (*Result, error) {
	if _, err := GetReport(db, userID, reportID); err != nil {
		return nil, err
	}
	r, err := addResult(db, userID, reportID, in)
	if err != nil {
		return nil, err
	}
	return GetResult(db, userID, r.ID)
}

// UpdateResult replaces the fields of a result. Its report stays the same.
func UpdateResult(db *gorm.DB, userID, id uint, in ResultInput) (*Result, error) {
	existing, err := GetResult(db, userID, id)
	if err != nil {
		return nil, err
	}
	r, err := prepareResult(db, userID, in)
	if err != nil {
		return nil, err
	}
	err = db.Model(&Result{}).Where("id = ?", existing.ID).Updates(map[string]any{
		"test_id":      r.TestID,
		"value_number": r.ValueNumber,
		"value_text":   r.ValueText,
		"unit":         r.Unit,
		"ref_low":      r.RefLow,
		"ref_high":     r.RefHigh,
		"ref_text":     r.RefText,
		"lab_flag":     r.LabFlag,
		"comment":      r.Comment,
	}).Error
	if errors.Is(err, gorm.ErrDuplicatedKey) {
		return nil, fmt.Errorf("result of %q in report %d: %w", r.Test.Code, existing.ReportID, ErrConflict)
	}
	if err != nil {
		return nil, fmt.Errorf("failed to update result: %w", err)
	}
	return GetResult(db, userID, id)
}

// DeleteResult deletes one of the user's results.
func DeleteResult(db *gorm.DB, userID, id uint) error {
	existing, err := GetResult(db, userID, id)
	if err != nil {
		return err
	}
	if err := db.Delete(&Result{}, existing.ID).Error; err != nil {
		return fmt.Errorf("failed to delete result: %w", err)
	}
	return nil
}

// TrendPoint is a result of one test with the report fields a trend needs.
type TrendPoint struct {
	CollectedAt time.Time
	Lab         string
	Result      Result
}

// ListResultsByTest returns the results of one test, oldest first.
func ListResultsByTest(db *gorm.DB, userID uint, code string, filter ReportFilter) (*Test, []TrendPoint, error) {
	test, err := GetTestByCode(db, userID, code)
	if err != nil {
		return nil, nil, err
	}
	q := db.Joins("Report").Where("results.test_id = ? AND Report.user_id = ?", test.ID, userID)
	q = filter.apply(q, "Report.collected_at")
	var results []Result
	if err := q.Order("Report.collected_at, results.id").Find(&results).Error; err != nil {
		return nil, nil, fmt.Errorf("failed to list results: %w", err)
	}
	points := make([]TrendPoint, 0, len(results))
	for _, r := range results {
		r.Test = *test
		points = append(points, TrendPoint{CollectedAt: r.Report.CollectedAt, Lab: r.Report.Lab, Result: r})
	}
	return test, points, nil
}

// --- Import -----------------------------------------------------------------

// ImportReport is a report with its results, as read from an import file.
type ImportReport struct {
	Report  Report
	Results []ResultInput
}

// ImportSummary counts what an import changed.
type ImportSummary struct {
	TestsUpserted  int
	ReportsCreated int
	ReportsMerged  int
	ResultsAdded   int
	ResultsSkipped int
}

// Import upserts the tests, then merges each report into the one with the
// same lab and lab number, all in one transaction. An existing report gains
// only the results for tests it does not hold yet, so importing the same
// file twice adds nothing.
func Import(db *gorm.DB, userID uint, tests []Test, reports []ImportReport) (*ImportSummary, error) {
	summary := &ImportSummary{}
	err := db.Transaction(func(tx *gorm.DB) error {
		for _, t := range tests {
			if _, err := UpsertTest(tx, userID, t); err != nil {
				return err
			}
			summary.TestsUpserted++
		}
		for i, in := range reports {
			report := in.Report
			if err := validateReport(&report); err != nil {
				return fmt.Errorf("report %d: %w", i+1, err)
			}
			var existing Report
			err := tx.Where("user_id = ? AND lab = ? AND lab_number = ?", userID, report.Lab, report.LabNumber).
				First(&existing).Error
			switch {
			case errors.Is(err, gorm.ErrRecordNotFound):
				report.ID = 0
				report.UserID = userID
				report.Results = nil
				if err := tx.Create(&report).Error; err != nil {
					return fmt.Errorf("failed to create report %s %s: %w", report.Lab, report.LabNumber, err)
				}
				existing = report
				summary.ReportsCreated++
			case err != nil:
				return fmt.Errorf("failed to get report: %w", err)
			default:
				summary.ReportsMerged++
			}

			for _, r := range in.Results {
				test, err := GetTestByCode(tx, userID, r.TestCode)
				if err != nil {
					return fmt.Errorf("report %s %s: %w", report.Lab, report.LabNumber, invalid("unknown test code %q", NormaliseCode(r.TestCode)))
				}
				var count int64
				if err := tx.Model(&Result{}).Where("report_id = ? AND test_id = ?", existing.ID, test.ID).Count(&count).Error; err != nil {
					return fmt.Errorf("failed to check result: %w", err)
				}
				if count > 0 {
					summary.ResultsSkipped++
					continue
				}
				if _, err := addResult(tx, userID, existing.ID, r); err != nil {
					return fmt.Errorf("report %s %s: %w", report.Lab, report.LabNumber, err)
				}
				summary.ResultsAdded++
			}
		}
		return nil
	})
	if err != nil {
		return nil, err
	}
	return summary, nil
}
