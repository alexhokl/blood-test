package cmd

import (
	"fmt"

	"github.com/spf13/cobra"
	"google.golang.org/grpc"

	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

var testCmd = &cobra.Command{
	Use:   "test",
	Short: "List and edit the test catalogue",
}

var testListCmd = &cobra.Command{
	Use:         "list",
	Short:       "List the test catalogue",
	Args:        cobra.NoArgs,
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, _ []string) error {
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewTestServiceClient(conn).ListTests(cmd.Context(), &pb.ListTestsRequest{})
			if err != nil {
				return fmt.Errorf("failed to list tests: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res)
			}
			return writeTestTable(cmd.OutOrStdout(), res.GetTests())
		})
	},
}

var upsertTest = struct {
	code, name, panel string
	aliases           []string
}{}

var testUpsertCmd = &cobra.Command{
	Use:   "upsert",
	Short: "Create a test, or replace the one with the same code",
	Example: `  blood-test test upsert --code ldl_cholesterol --name "LDL Cholesterol" \
    --panel "Lipid Profile" --alias LDL --alias "LDL-C"`,
	Args:        cobra.NoArgs,
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, _ []string) error {
		test := &pb.Test{Code: upsertTest.code, Name: upsertTest.name, Panel: upsertTest.panel, Aliases: upsertTest.aliases}
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewTestServiceClient(conn).UpsertTest(cmd.Context(), &pb.UpsertTestRequest{Test: test})
			if err != nil {
				return fmt.Errorf("failed to save the test: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res.GetTest())
			}
			_, err = fmt.Fprintf(cmd.OutOrStdout(), "Saved test %s\n", res.GetTest().GetCode())
			return err
		})
	},
}

var trendFrom, trendTo string

var trendCmd = &cobra.Command{
	Use:         "trend <test code>",
	Short:       "Show the results of one test over time",
	Example:     `  blood-test trend ldl_cholesterol --from 2024-01-01`,
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		from, err := parseOptionalTimestamp(trendFrom)
		if err != nil {
			return err
		}
		to, err := parseEndOfDay(trendTo)
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewTestServiceClient(conn).ListResultsByTest(cmd.Context(), &pb.ListResultsByTestRequest{Code: args[0], From: from, To: to})
			if err != nil {
				return fmt.Errorf("failed to list the results: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res)
			}
			return writeTrendTable(cmd.OutOrStdout(), res)
		})
	},
}

func init() {
	rootCmd.AddCommand(testCmd, trendCmd)
	testCmd.AddCommand(testListCmd, testUpsertCmd)

	flags := testUpsertCmd.Flags()
	flags.StringVar(&upsertTest.code, "code", "", "Canonical code, lower snake case (e.g. ldl_cholesterol)")
	flags.StringVar(&upsertTest.name, "name", "", "Display name")
	flags.StringVar(&upsertTest.panel, "panel", "", "Panel (e.g. Lipid Profile)")
	flags.StringArrayVar(&upsertTest.aliases, "alias", nil, "Other name a lab prints for this test (repeatable)")
	_ = testUpsertCmd.MarkFlagRequired("code")
	_ = testUpsertCmd.MarkFlagRequired("name")

	trendCmd.Flags().StringVar(&trendFrom, "from", "", "Only results collected on or after this date")
	trendCmd.Flags().StringVar(&trendTo, "to", "", "Only results collected on or before this date")
}
