package cmd

import (
	"fmt"
	"io"
	"strconv"
	"strings"
	"text/tabwriter"
	"time"

	"google.golang.org/protobuf/encoding/protojson"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/timestamppb"

	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

const (
	outputTable = "table"
	outputJSON  = "json"
)

func validateOutputFormat(format string) error {
	switch format {
	case outputTable, outputJSON:
		return nil
	default:
		return fmt.Errorf("unsupported output format %q (use %s or %s)", format, outputTable, outputJSON)
	}
}

func wantJSON() bool { return rootOpts.output == outputJSON }

var jsonOptions = protojson.MarshalOptions{Multiline: true, Indent: "  ", UseProtoNames: true}

func writeJSON(out io.Writer, message proto.Message) error {
	data, err := jsonOptions.Marshal(message)
	if err != nil {
		return fmt.Errorf("failed to encode JSON: %w", err)
	}
	_, err = fmt.Fprintln(out, string(data))
	return err
}

// timeLayouts are the forms a date or time can be given in on the command
// line. Forms without a zone are read in the local time zone.
var timeLayouts = []string{
	time.RFC3339,
	"2006-01-02 15:04",
	"2006-01-02T15:04",
	"2006-01-02",
}

func parseTime(value string) (time.Time, error) {
	value = strings.TrimSpace(value)
	for _, layout := range timeLayouts {
		if t, err := time.ParseInLocation(layout, value, time.Local); err == nil {
			return t, nil
		}
	}
	return time.Time{}, fmt.Errorf("cannot read %q as a time (use YYYY-MM-DD, \"YYYY-MM-DD HH:MM\" or RFC 3339)", value)
}

// parseOptionalTimestamp returns nil for an empty value.
func parseOptionalTimestamp(value string) (*timestamppb.Timestamp, error) {
	if strings.TrimSpace(value) == "" {
		return nil, nil
	}
	t, err := parseTime(value)
	if err != nil {
		return nil, err
	}
	return timestamppb.New(t), nil
}

// parseEndOfDay is parseOptionalTimestamp for an upper bound: a bare date
// covers the whole of that day.
func parseEndOfDay(value string) (*timestamppb.Timestamp, error) {
	value = strings.TrimSpace(value)
	if value == "" {
		return nil, nil
	}
	if t, err := time.ParseInLocation("2006-01-02", value, time.Local); err == nil {
		return timestamppb.New(t.Add(24*time.Hour - time.Nanosecond)), nil
	}
	return parseOptionalTimestamp(value)
}

func formatTime(ts *timestamppb.Timestamp) string {
	if ts == nil {
		return "-"
	}
	return ts.AsTime().In(time.Local).Format("2006-01-02 15:04")
}

func formatDate(ts *timestamppb.Timestamp) string {
	if ts == nil {
		return "-"
	}
	return ts.AsTime().In(time.Local).Format("2006-01-02")
}

func formatNumber(v float64) string {
	return strconv.FormatFloat(v, 'f', -1, 64)
}

// formatValue shows a numeric value, else the text value.
func formatValue(r *pb.Result) string {
	if r.ValueNumber != nil {
		return formatNumber(r.GetValueNumber())
	}
	return r.GetValueText()
}

// formatRange prefers the range as the lab printed it.
func formatRange(ref *pb.ReferenceRange) string {
	if ref == nil {
		return ""
	}
	if ref.GetText() != "" {
		return ref.GetText()
	}
	switch {
	case ref.Low != nil && ref.High != nil:
		return formatNumber(ref.GetLow()) + " - " + formatNumber(ref.GetHigh())
	case ref.Low != nil:
		return ">=" + formatNumber(ref.GetLow())
	case ref.High != nil:
		return "<=" + formatNumber(ref.GetHigh())
	}
	return ""
}

func formatStatus(s pb.ResultStatus) string {
	switch s {
	case pb.ResultStatus_RESULT_STATUS_NORMAL:
		return "normal"
	case pb.ResultStatus_RESULT_STATUS_LOW:
		return "LOW"
	case pb.ResultStatus_RESULT_STATUS_HIGH:
		return "HIGH"
	default:
		return "-"
	}
}

type table struct {
	w *tabwriter.Writer
}

func newTable(out io.Writer, header ...string) *table {
	t := &table{w: tabwriter.NewWriter(out, 0, 0, 2, ' ', 0)}
	t.row(header...)
	return t
}

func (t *table) row(cells ...string) {
	_, _ = fmt.Fprintln(t.w, strings.Join(cells, "\t"))
}

func (t *table) flush() error {
	if err := t.w.Flush(); err != nil {
		return fmt.Errorf("failed to write output: %w", err)
	}
	return nil
}

func writeNone(out io.Writer) error {
	_, err := fmt.Fprintln(out, "  (none)")
	return err
}

func writeReportTable(out io.Writer, reports []*pb.Report) error {
	if len(reports) == 0 {
		return writeNone(out)
	}
	t := newTable(out, "ID", "COLLECTED", "LAB", "LAB NO", "RESULTS", "OUT OF RANGE")
	for _, r := range reports {
		outOfRange := 0
		for _, res := range r.GetResults() {
			if s := res.GetStatus(); s == pb.ResultStatus_RESULT_STATUS_LOW || s == pb.ResultStatus_RESULT_STATUS_HIGH {
				outOfRange++
			}
		}
		t.row(
			strconv.FormatUint(r.GetId(), 10),
			formatTime(r.GetCollectedAt()),
			r.GetLab(),
			r.GetLabNumber(),
			strconv.Itoa(len(r.GetResults())),
			strconv.Itoa(outOfRange),
		)
	}
	return t.flush()
}

func writeReportDetail(out io.Writer, r *pb.Report, names map[string]string) error {
	fields := [][2]string{
		{"ID", strconv.FormatUint(r.GetId(), 10)},
		{"Lab", r.GetLab()},
		{"Lab number", r.GetLabNumber()},
		{"Specimen", r.GetSpecimen()},
		{"Collected", formatTime(r.GetCollectedAt())},
		{"Reported", formatTime(r.GetReportedAt())},
		{"Source file", r.GetSourceFile()},
		{"Notes", r.GetNotes()},
	}
	for _, f := range fields {
		if f[1] == "" {
			continue
		}
		if _, err := fmt.Fprintf(out, "%-12s %s\n", f[0]+":", f[1]); err != nil {
			return err
		}
	}
	if _, err := fmt.Fprintln(out); err != nil {
		return err
	}
	return writeResultTable(out, r.GetResults(), names)
}

func writeResultTable(out io.Writer, results []*pb.Result, names map[string]string) error {
	if len(results) == 0 {
		return writeNone(out)
	}
	t := newTable(out, "ID", "TEST", "VALUE", "UNIT", "RANGE", "STATUS", "FLAG")
	for _, r := range results {
		name := names[r.GetTestCode()]
		if name == "" {
			name = r.GetTestCode()
		}
		t.row(
			strconv.FormatUint(r.GetId(), 10),
			name,
			formatValue(r),
			r.GetUnit(),
			formatRange(r.GetReference()),
			formatStatus(r.GetStatus()),
			r.GetLabFlag(),
		)
	}
	return t.flush()
}

func writeTestTable(out io.Writer, tests []*pb.Test) error {
	if len(tests) == 0 {
		return writeNone(out)
	}
	t := newTable(out, "CODE", "NAME", "PANEL", "ALIASES")
	for _, test := range tests {
		t.row(test.GetCode(), test.GetName(), test.GetPanel(), strings.Join(test.GetAliases(), ", "))
	}
	return t.flush()
}

func writeTrendTable(out io.Writer, res *pb.ListResultsByTestResponse) error {
	if _, err := fmt.Fprintf(out, "%s (%s)\n\n", res.GetTest().GetName(), res.GetTest().GetCode()); err != nil {
		return err
	}
	if len(res.GetPoints()) == 0 {
		return writeNone(out)
	}
	t := newTable(out, "COLLECTED", "LAB", "VALUE", "UNIT", "RANGE", "STATUS")
	for _, p := range res.GetPoints() {
		r := p.GetResult()
		t.row(formatDate(p.GetCollectedAt()), p.GetLab(), formatValue(r), r.GetUnit(), formatRange(r.GetReference()), formatStatus(r.GetStatus()))
	}
	return t.flush()
}
