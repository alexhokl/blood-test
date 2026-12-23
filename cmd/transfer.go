package cmd

import (
	"fmt"
	"io"
	"os"

	"github.com/spf13/cobra"
	"google.golang.org/grpc"
	"google.golang.org/protobuf/encoding/protojson"

	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

// The import file is the JSON form of bloodtest.v1.ImportReportsRequest:
//
//	{
//	  "tests": [{"code": "ldl_cholesterol", "name": "LDL Cholesterol", ...}],
//	  "reports": [{"lab": "...", "lab_number": "...",
//	               "collected_at": "2026-01-05T09:30:00+08:00",
//	               "results": [{"test_code": "ldl_cholesterol", "value_number": 2.9, ...}]}]
//	}
//
// export writes the same form, so its output can be imported again.

// readImportFile parses an import file. Unknown fields are rejected so that a
// misspelt key fails loudly instead of dropping a value.
func readImportFile(r io.Reader) (*pb.ImportReportsRequest, error) {
	data, err := io.ReadAll(r)
	if err != nil {
		return nil, fmt.Errorf("failed to read the import file: %w", err)
	}
	req := &pb.ImportReportsRequest{}
	if err := protojson.Unmarshal(data, req); err != nil {
		return nil, fmt.Errorf("failed to parse the import file: %w", err)
	}
	return req, nil
}

// exportRequest turns reports and tests into an import request. Server
// assigned ids and computed statuses are left out: they mean nothing to
// another server.
func exportRequest(tests []*pb.Test, reports []*pb.Report) *pb.ImportReportsRequest {
	for _, r := range reports {
		r.Id = 0
		for _, res := range r.GetResults() {
			res.Id = 0
			res.ReportId = 0
			res.Status = pb.ResultStatus_RESULT_STATUS_UNSPECIFIED
			if ref := res.GetReference(); ref.GetText() == "" && ref.Low == nil && ref.High == nil {
				res.Reference = nil
			}
		}
	}
	return &pb.ImportReportsRequest{Tests: tests, Reports: reports}
}

var importCmd = &cobra.Command{
	Use:   "import <file.json>",
	Short: "Import tests and reports from a JSON file (- for stdin)",
	Long: `Import tests and reports from a JSON file.

Tests are upserted by code. Each report is merged into the one with the same
lab and lab number: a missing report is created, and an existing one gains
only the results for tests it does not hold yet. Importing the same file
twice changes nothing. The whole file is imported in one transaction.`,
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		in := cmd.InOrStdin()
		if args[0] != "-" {
			file, err := os.Open(args[0])
			if err != nil {
				return fmt.Errorf("failed to open the import file: %w", err)
			}
			defer func() { _ = file.Close() }()
			in = file
		}
		req, err := readImportFile(in)
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewImportServiceClient(conn).ImportReports(cmd.Context(), req)
			if err != nil {
				return fmt.Errorf("failed to import: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res)
			}
			_, err = fmt.Fprintf(cmd.OutOrStdout(),
				"Tests upserted: %d\nReports created: %d\nReports merged: %d\nResults added: %d\nResults skipped: %d\n",
				res.GetTestsUpserted(), res.GetReportsCreated(), res.GetReportsMerged(), res.GetResultsAdded(), res.GetResultsSkipped())
			return err
		})
	},
}

var exportCmd = &cobra.Command{
	Use:         "export",
	Short:       "Write all tests and reports as JSON, in the format import reads",
	Example:     `  blood-test export > blood_test_backup.json`,
	Args:        cobra.NoArgs,
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, _ []string) error {
		return withConn(func(conn *grpc.ClientConn) error {
			tests, err := pb.NewTestServiceClient(conn).ListTests(cmd.Context(), &pb.ListTestsRequest{})
			if err != nil {
				return fmt.Errorf("failed to list tests: %w", err)
			}
			reports, err := pb.NewReportServiceClient(conn).ListReports(cmd.Context(), &pb.ListReportsRequest{})
			if err != nil {
				return fmt.Errorf("failed to list reports: %w", err)
			}
			return writeJSON(cmd.OutOrStdout(), exportRequest(tests.GetTests(), reports.GetReports()))
		})
	},
}

func init() {
	rootCmd.AddCommand(importCmd, exportCmd)
}
