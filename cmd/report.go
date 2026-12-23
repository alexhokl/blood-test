package cmd

import (
	"context"
	"fmt"
	"strconv"

	"github.com/spf13/cobra"
	"github.com/spf13/pflag"
	"google.golang.org/grpc"

	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

var requiresServiceAnnotation = map[string]string{annotationRequiresService: "true"}

// withConn dials the service, runs fn and closes the connection.
func withConn(fn func(conn *grpc.ClientConn) error) error {
	conn, err := dial()
	if err != nil {
		return err
	}
	defer func() { _ = conn.Close() }()
	return fn(conn)
}

func parseID(value, what string) (uint64, error) {
	id, err := strconv.ParseUint(value, 10, 64)
	if err != nil || id == 0 {
		return 0, fmt.Errorf("invalid %s id %q", what, value)
	}
	return id, nil
}

// testNames maps test codes to display names, for result tables.
func testNames(ctx context.Context, conn *grpc.ClientConn) (map[string]string, error) {
	res, err := pb.NewTestServiceClient(conn).ListTests(ctx, &pb.ListTestsRequest{})
	if err != nil {
		return nil, fmt.Errorf("failed to list tests: %w", err)
	}
	names := map[string]string{}
	for _, t := range res.GetTests() {
		names[t.GetCode()] = t.GetName()
	}
	return names, nil
}

var reportCmd = &cobra.Command{
	Use:   "report",
	Short: "Create, list, show, update and delete reports",
}

type reportFlags struct {
	lab, labNumber, specimen, collected, reported, sourceFile, notes string
}

func (f *reportFlags) register(flags *pflag.FlagSet) {
	flags.StringVar(&f.lab, "lab", "", "Name of the laboratory")
	flags.StringVar(&f.labNumber, "lab-number", "", "Lab number printed on the report")
	flags.StringVar(&f.specimen, "specimen", "", "Specimen (e.g. Blood)")
	flags.StringVar(&f.collected, "collected", "", "Collection time (YYYY-MM-DD or \"YYYY-MM-DD HH:MM\", local time)")
	flags.StringVar(&f.reported, "reported", "", "Report time")
	flags.StringVar(&f.sourceFile, "source-file", "", "Name of the document the values came from")
	flags.StringVar(&f.notes, "notes", "", "Notes")
}

// apply copies the flags that were set onto report.
func (f *reportFlags) apply(flags *pflag.FlagSet, report *pb.Report) error {
	if flags.Changed("lab") {
		report.Lab = f.lab
	}
	if flags.Changed("lab-number") {
		report.LabNumber = f.labNumber
	}
	if flags.Changed("specimen") {
		report.Specimen = f.specimen
	}
	if flags.Changed("source-file") {
		report.SourceFile = f.sourceFile
	}
	if flags.Changed("notes") {
		report.Notes = f.notes
	}
	if flags.Changed("collected") {
		ts, err := parseOptionalTimestamp(f.collected)
		if err != nil {
			return err
		}
		report.CollectedAt = ts
	}
	if flags.Changed("reported") {
		ts, err := parseOptionalTimestamp(f.reported)
		if err != nil {
			return err
		}
		report.ReportedAt = ts
	}
	return nil
}

var createReportFlags reportFlags

var reportCreateCmd = &cobra.Command{
	Use:   "create",
	Short: "Create a report without results (add them with result add)",
	Example: `  blood-test report create --lab "Example Lab" --lab-number 12345 \
    --collected "2026-01-05 09:30" --specimen Blood`,
	Args:        cobra.NoArgs,
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, _ []string) error {
		report := &pb.Report{}
		if err := createReportFlags.apply(cmd.Flags(), report); err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewReportServiceClient(conn).CreateReport(cmd.Context(), &pb.CreateReportRequest{Report: report})
			if err != nil {
				return fmt.Errorf("failed to create the report: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res.GetReport())
			}
			_, err = fmt.Fprintf(cmd.OutOrStdout(), "Created report %d\n", res.GetReport().GetId())
			return err
		})
	},
}

var listReportsFrom, listReportsTo string

var reportListCmd = &cobra.Command{
	Use:         "list",
	Short:       "List reports, oldest first",
	Args:        cobra.NoArgs,
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, _ []string) error {
		from, err := parseOptionalTimestamp(listReportsFrom)
		if err != nil {
			return err
		}
		to, err := parseEndOfDay(listReportsTo)
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewReportServiceClient(conn).ListReports(cmd.Context(), &pb.ListReportsRequest{From: from, To: to})
			if err != nil {
				return fmt.Errorf("failed to list reports: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res)
			}
			return writeReportTable(cmd.OutOrStdout(), res.GetReports())
		})
	},
}

var reportGetCmd = &cobra.Command{
	Use:         "get <id>",
	Short:       "Show a report with its results",
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		id, err := parseID(args[0], "report")
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewReportServiceClient(conn).GetReport(cmd.Context(), &pb.GetReportRequest{Id: id})
			if err != nil {
				return fmt.Errorf("failed to get the report: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res.GetReport())
			}
			names, err := testNames(cmd.Context(), conn)
			if err != nil {
				return err
			}
			return writeReportDetail(cmd.OutOrStdout(), res.GetReport(), names)
		})
	},
}

var updateReportFlags reportFlags

var reportUpdateCmd = &cobra.Command{
	Use:         "update <id>",
	Short:       "Change the fields of a report given as flags",
	Example:     `  blood-test report update 3 --notes "fasting"`,
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		id, err := parseID(args[0], "report")
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			client := pb.NewReportServiceClient(conn)
			current, err := client.GetReport(cmd.Context(), &pb.GetReportRequest{Id: id})
			if err != nil {
				return fmt.Errorf("failed to get the report: %w", err)
			}
			report := current.GetReport()
			if err := updateReportFlags.apply(cmd.Flags(), report); err != nil {
				return err
			}
			res, err := client.UpdateReport(cmd.Context(), &pb.UpdateReportRequest{Report: report})
			if err != nil {
				return fmt.Errorf("failed to update the report: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res.GetReport())
			}
			_, err = fmt.Fprintf(cmd.OutOrStdout(), "Updated report %d\n", id)
			return err
		})
	},
}

var reportDeleteCmd = &cobra.Command{
	Use:         "delete <id>",
	Short:       "Delete a report and its results",
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		id, err := parseID(args[0], "report")
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			if _, err := pb.NewReportServiceClient(conn).DeleteReport(cmd.Context(), &pb.DeleteReportRequest{Id: id}); err != nil {
				return fmt.Errorf("failed to delete the report: %w", err)
			}
			_, err := fmt.Fprintf(cmd.OutOrStdout(), "Deleted report %d\n", id)
			return err
		})
	},
}

func init() {
	rootCmd.AddCommand(reportCmd)
	reportCmd.AddCommand(reportCreateCmd, reportListCmd, reportGetCmd, reportUpdateCmd, reportDeleteCmd)

	createReportFlags.register(reportCreateCmd.Flags())
	for _, name := range []string{"lab", "lab-number", "collected"} {
		_ = reportCreateCmd.MarkFlagRequired(name)
	}
	updateReportFlags.register(reportUpdateCmd.Flags())

	reportListCmd.Flags().StringVar(&listReportsFrom, "from", "", "Only reports collected on or after this date")
	reportListCmd.Flags().StringVar(&listReportsTo, "to", "", "Only reports collected on or before this date")
}
