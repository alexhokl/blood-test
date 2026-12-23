package cmd

import (
	"fmt"
	"strconv"
	"strings"

	"github.com/spf13/cobra"
	"github.com/spf13/pflag"
	"google.golang.org/grpc"
	"google.golang.org/protobuf/proto"

	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

var resultCmd = &cobra.Command{
	Use:   "result",
	Short: "Add, update and delete results of a report",
}

type resultFlags struct {
	test, value, unit, rangeText, flag, comment string
	low, high                                   float64
}

func (f *resultFlags) register(flags *pflag.FlagSet) {
	flags.StringVar(&f.test, "test", "", "Test code (see test list)")
	flags.StringVar(&f.value, "value", "", "Value; a number is stored as numeric, anything else as text (e.g. \"A Positive\")")
	flags.StringVar(&f.unit, "unit", "", "Unit as reported (e.g. mmol/L)")
	flags.Float64Var(&f.low, "low", 0, "Lower bound of the reference range")
	flags.Float64Var(&f.high, "high", 0, "Upper bound of the reference range")
	flags.StringVar(&f.rangeText, "range-text", "", "Reference range as printed (e.g. \"<5.2\")")
	flags.StringVar(&f.flag, "flag", "", "Flag printed by the lab (e.g. H)")
	flags.StringVar(&f.comment, "comment", "", "Comment")
}

// setValue stores value as a number when it reads as one, else as text.
func setValue(r *pb.Result, value string) {
	value = strings.TrimSpace(value)
	if n, err := strconv.ParseFloat(value, 64); err == nil {
		r.ValueNumber = proto.Float64(n)
		r.ValueText = ""
		return
	}
	r.ValueNumber = nil
	r.ValueText = value
}

// apply copies the flags that were set onto result.
func (f *resultFlags) apply(flags *pflag.FlagSet, r *pb.Result) {
	if r.Reference == nil {
		r.Reference = &pb.ReferenceRange{}
	}
	if flags.Changed("test") {
		r.TestCode = f.test
	}
	if flags.Changed("value") {
		setValue(r, f.value)
	}
	if flags.Changed("unit") {
		r.Unit = f.unit
	}
	if flags.Changed("low") {
		r.Reference.Low = proto.Float64(f.low)
	}
	if flags.Changed("high") {
		r.Reference.High = proto.Float64(f.high)
	}
	if flags.Changed("range-text") {
		r.Reference.Text = f.rangeText
	}
	if flags.Changed("flag") {
		r.LabFlag = f.flag
	}
	if flags.Changed("comment") {
		r.Comment = f.comment
	}
}

var (
	addResultFlags    resultFlags
	addResultReportID uint64
)

var resultAddCmd = &cobra.Command{
	Use:   "add",
	Short: "Add a result to a report",
	Example: `  blood-test result add --report 3 --test ldl_cholesterol --value 2.9 \
    --unit mmol/L --high 3.3 --range-text "<3.3"`,
	Args:        cobra.NoArgs,
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, _ []string) error {
		result := &pb.Result{}
		addResultFlags.apply(cmd.Flags(), result)
		return withConn(func(conn *grpc.ClientConn) error {
			res, err := pb.NewResultServiceClient(conn).AddResult(cmd.Context(), &pb.AddResultRequest{ReportId: addResultReportID, Result: result})
			if err != nil {
				return fmt.Errorf("failed to add the result: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res.GetResult())
			}
			_, err = fmt.Fprintf(cmd.OutOrStdout(), "Added result %d (%s)\n", res.GetResult().GetId(), formatStatus(res.GetResult().GetStatus()))
			return err
		})
	},
}

var (
	updateResultFlags resultFlags
	clearLow          bool
	clearHigh         bool
)

var resultUpdateCmd = &cobra.Command{
	Use:         "update <id>",
	Short:       "Change the fields of a result given as flags",
	Example:     `  blood-test result update 12 --value 3.1`,
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		id, err := parseID(args[0], "result")
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			client := pb.NewResultServiceClient(conn)
			current, err := client.GetResult(cmd.Context(), &pb.GetResultRequest{Id: id})
			if err != nil {
				return fmt.Errorf("failed to get the result: %w", err)
			}
			result := current.GetResult()
			updateResultFlags.apply(cmd.Flags(), result)
			if clearLow {
				result.Reference.Low = nil
			}
			if clearHigh {
				result.Reference.High = nil
			}
			res, err := client.UpdateResult(cmd.Context(), &pb.UpdateResultRequest{Result: result})
			if err != nil {
				return fmt.Errorf("failed to update the result: %w", err)
			}
			if wantJSON() {
				return writeJSON(cmd.OutOrStdout(), res.GetResult())
			}
			_, err = fmt.Fprintf(cmd.OutOrStdout(), "Updated result %d (%s)\n", id, formatStatus(res.GetResult().GetStatus()))
			return err
		})
	},
}

var resultDeleteCmd = &cobra.Command{
	Use:         "delete <id>",
	Short:       "Delete a result",
	Args:        cobra.ExactArgs(1),
	Annotations: requiresServiceAnnotation,
	RunE: func(cmd *cobra.Command, args []string) error {
		id, err := parseID(args[0], "result")
		if err != nil {
			return err
		}
		return withConn(func(conn *grpc.ClientConn) error {
			if _, err := pb.NewResultServiceClient(conn).DeleteResult(cmd.Context(), &pb.DeleteResultRequest{Id: id}); err != nil {
				return fmt.Errorf("failed to delete the result: %w", err)
			}
			_, err := fmt.Fprintf(cmd.OutOrStdout(), "Deleted result %d\n", id)
			return err
		})
	},
}

func init() {
	rootCmd.AddCommand(resultCmd)
	resultCmd.AddCommand(resultAddCmd, resultUpdateCmd, resultDeleteCmd)

	addResultFlags.register(resultAddCmd.Flags())
	resultAddCmd.Flags().Uint64Var(&addResultReportID, "report", 0, "Report id")
	for _, name := range []string{"report", "test", "value"} {
		_ = resultAddCmd.MarkFlagRequired(name)
	}

	updateResultFlags.register(resultUpdateCmd.Flags())
	resultUpdateCmd.Flags().BoolVar(&clearLow, "clear-low", false, "Remove the lower bound of the reference range")
	resultUpdateCmd.Flags().BoolVar(&clearHigh, "clear-high", false, "Remove the upper bound of the reference range")
}
