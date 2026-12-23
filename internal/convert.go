package internal

import (
	"time"

	"google.golang.org/protobuf/types/known/timestamppb"

	"github.com/alexhokl/blood-test/database"
	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

func toProtoTest(t *database.Test) *pb.Test {
	return &pb.Test{
		Code:    t.Code,
		Name:    t.Name,
		Panel:   t.Panel,
		Aliases: append([]string{}, t.Aliases...),
	}
}

func fromProtoTest(t *pb.Test) database.Test {
	return database.Test{
		Code:    t.GetCode(),
		Name:    t.GetName(),
		Panel:   t.GetPanel(),
		Aliases: t.GetAliases(),
	}
}

func toProtoStatus(s database.Status) pb.ResultStatus {
	switch s {
	case database.StatusNormal:
		return pb.ResultStatus_RESULT_STATUS_NORMAL
	case database.StatusLow:
		return pb.ResultStatus_RESULT_STATUS_LOW
	case database.StatusHigh:
		return pb.ResultStatus_RESULT_STATUS_HIGH
	default:
		return pb.ResultStatus_RESULT_STATUS_UNSPECIFIED
	}
}

func toProtoResult(r *database.Result) *pb.Result {
	return &pb.Result{
		Id:          uint64(r.ID),
		ReportId:    uint64(r.ReportID),
		TestCode:    r.Test.Code,
		ValueNumber: r.ValueNumber,
		ValueText:   r.ValueText,
		Unit:        r.Unit,
		Reference: &pb.ReferenceRange{
			Low:  r.RefLow,
			High: r.RefHigh,
			Text: r.RefText,
		},
		LabFlag: r.LabFlag,
		Comment: r.Comment,
		Status:  toProtoStatus(r.Status()),
	}
}

func fromProtoResult(r *pb.Result) database.ResultInput {
	ref := r.GetReference()
	return database.ResultInput{
		TestCode: r.GetTestCode(),
		Result: database.Result{
			ValueNumber: r.ValueNumber,
			ValueText:   r.GetValueText(),
			Unit:        r.GetUnit(),
			RefLow:      optionalLow(ref),
			RefHigh:     optionalHigh(ref),
			RefText:     ref.GetText(),
			LabFlag:     r.GetLabFlag(),
			Comment:     r.GetComment(),
		},
	}
}

func fromProtoResults(results []*pb.Result) []database.ResultInput {
	out := make([]database.ResultInput, 0, len(results))
	for _, r := range results {
		out = append(out, fromProtoResult(r))
	}
	return out
}

func timestampOrNil(t *time.Time) *timestamppb.Timestamp {
	if t == nil {
		return nil
	}
	return timestamppb.New(*t)
}

func timeOrNil(ts *timestamppb.Timestamp) *time.Time {
	if ts == nil {
		return nil
	}
	t := ts.AsTime()
	return &t
}

func toProtoReport(r *database.Report) *pb.Report {
	results := make([]*pb.Result, 0, len(r.Results))
	for i := range r.Results {
		results = append(results, toProtoResult(&r.Results[i]))
	}
	return &pb.Report{
		Id:          uint64(r.ID),
		Lab:         r.Lab,
		LabNumber:   r.LabNumber,
		Specimen:    r.Specimen,
		CollectedAt: timestamppb.New(r.CollectedAt),
		ReportedAt:  timestampOrNil(r.ReportedAt),
		SourceFile:  r.SourceFile,
		Notes:       r.Notes,
		Results:     results,
	}
}

// fromProtoReport converts the header fields of a report. A missing
// collected_at stays the zero time, which validation rejects.
func fromProtoReport(r *pb.Report) database.Report {
	report := database.Report{
		Lab:        r.GetLab(),
		LabNumber:  r.GetLabNumber(),
		Specimen:   r.GetSpecimen(),
		ReportedAt: timeOrNil(r.GetReportedAt()),
		SourceFile: r.GetSourceFile(),
		Notes:      r.GetNotes(),
	}
	report.ID = uint(r.GetId())
	if r.GetCollectedAt() != nil {
		report.CollectedAt = r.GetCollectedAt().AsTime()
	}
	return report
}

func filterFrom(from, to *timestamppb.Timestamp) database.ReportFilter {
	return database.ReportFilter{From: timeOrNil(from), To: timeOrNil(to)}
}

// optionalLow and optionalHigh read a bound of a range that may be nil.
func optionalLow(r *pb.ReferenceRange) *float64 {
	if r == nil {
		return nil
	}
	return r.Low
}

func optionalHigh(r *pb.ReferenceRange) *float64 {
	if r == nil {
		return nil
	}
	return r.High
}
