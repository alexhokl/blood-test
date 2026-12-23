package internal

import (
	"context"
	"errors"
	"net"
	"path/filepath"
	"testing"
	"time"

	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/status"
	"google.golang.org/grpc/test/bufconn"
	"google.golang.org/protobuf/proto"
	"google.golang.org/protobuf/types/known/timestamppb"

	"github.com/alexhokl/blood-test/database"
	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

// The values below are made up. Real results never go into this repository.

type clients struct {
	reports pb.ReportServiceClient
	results pb.ResultServiceClient
	tests   pb.TestServiceClient
	imports pb.ImportServiceClient
}

func startServer(t *testing.T) clients {
	t.Helper()
	db, err := database.Open(filepath.Join(t.TempDir(), "test.db"))
	if err != nil {
		t.Fatal(err)
	}
	if _, err := database.EnsureUser(db, database.LocalUsername); err != nil {
		t.Fatal(err)
	}

	listener := bufconn.Listen(1 << 20)
	server := grpc.NewServer(grpc.ChainUnaryInterceptor(DummyAuthenticationInterceptor, ErrorLoggingInterceptor))
	NewServer(db).Register(server)
	go func() { _ = server.Serve(listener) }()
	t.Cleanup(server.Stop)

	conn, err := grpc.NewClient("passthrough:///bufnet",
		grpc.WithContextDialer(func(context.Context, string) (net.Conn, error) { return listener.Dial() }),
		grpc.WithTransportCredentials(insecure.NewCredentials()),
	)
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = conn.Close() })
	return clients{
		reports: pb.NewReportServiceClient(conn),
		results: pb.NewResultServiceClient(conn),
		tests:   pb.NewTestServiceClient(conn),
		imports: pb.NewImportServiceClient(conn),
	}
}

func sampleImport() *pb.ImportReportsRequest {
	at := timestamppb.New(time.Date(2024, 3, 4, 1, 0, 0, 0, time.UTC))
	return &pb.ImportReportsRequest{
		Tests: []*pb.Test{
			{Code: "ldl_cholesterol", Name: "LDL Cholesterol", Panel: "Lipid Profile"},
			{Code: "blood_group", Name: "Blood Group", Panel: "Serology"},
		},
		Reports: []*pb.Report{{
			Lab: "Lab A", LabNumber: "100", CollectedAt: at,
			Results: []*pb.Result{
				{TestCode: "ldl_cholesterol", ValueNumber: proto.Float64(3.6), Unit: "mmol/L", Reference: &pb.ReferenceRange{High: proto.Float64(3.3), Text: "<3.3"}, LabFlag: "H"},
				{TestCode: "blood_group", ValueText: "O Positive"},
			},
		}},
	}
}

func TestImportAndRead(t *testing.T) {
	c := startServer(t)
	ctx := context.Background()

	res, err := c.imports.ImportReports(ctx, sampleImport())
	if err != nil {
		t.Fatal(err)
	}
	if res.GetReportsCreated() != 1 || res.GetResultsAdded() != 2 {
		t.Errorf("unexpected summary %v", res)
	}
	again, err := c.imports.ImportReports(ctx, sampleImport())
	if err != nil || again.GetResultsAdded() != 0 || again.GetResultsSkipped() != 2 {
		t.Errorf("second import: %v %v", err, again)
	}

	list, err := c.reports.ListReports(ctx, &pb.ListReportsRequest{})
	if err != nil || len(list.GetReports()) != 1 {
		t.Fatalf("ListReports: %v %v", err, list)
	}
	report := list.GetReports()[0]
	var ldl *pb.Result
	for _, r := range report.GetResults() {
		if r.GetTestCode() == "ldl_cholesterol" {
			ldl = r
		}
	}
	if ldl == nil || ldl.GetStatus() != pb.ResultStatus_RESULT_STATUS_HIGH || ldl.GetReference().GetText() != "<3.3" {
		t.Errorf("unexpected LDL result %v", ldl)
	}

	trend, err := c.tests.ListResultsByTest(ctx, &pb.ListResultsByTestRequest{Code: "ldl_cholesterol"})
	if err != nil || len(trend.GetPoints()) != 1 || trend.GetPoints()[0].GetResult().GetValueNumber() != 3.6 {
		t.Errorf("trend: %v %v", err, trend)
	}
}

func TestManualEditing(t *testing.T) {
	c := startServer(t)
	ctx := context.Background()
	if _, err := c.tests.UpsertTest(ctx, &pb.UpsertTestRequest{Test: &pb.Test{Code: "hba1c", Name: "HbA1c"}}); err != nil {
		t.Fatal(err)
	}

	created, err := c.reports.CreateReport(ctx, &pb.CreateReportRequest{Report: &pb.Report{
		Lab: "Lab B", LabNumber: "7", CollectedAt: timestamppb.Now(),
	}})
	if err != nil {
		t.Fatal(err)
	}
	id := created.GetReport().GetId()

	added, err := c.results.AddResult(ctx, &pb.AddResultRequest{ReportId: id, Result: &pb.Result{TestCode: "hba1c", ValueNumber: proto.Float64(5.2)}})
	if err != nil {
		t.Fatal(err)
	}
	if got, err := c.results.GetResult(ctx, &pb.GetResultRequest{Id: added.GetResult().GetId()}); err != nil || got.GetResult().GetValueNumber() != 5.2 {
		t.Errorf("GetResult: %v %v", err, got)
	}
	updated, err := c.results.UpdateResult(ctx, &pb.UpdateResultRequest{Result: &pb.Result{
		Id: added.GetResult().GetId(), TestCode: "hba1c", ValueNumber: proto.Float64(5.4), Reference: &pb.ReferenceRange{Low: proto.Float64(4), High: proto.Float64(5.6)},
	}})
	if err != nil || updated.GetResult().GetStatus() != pb.ResultStatus_RESULT_STATUS_NORMAL {
		t.Errorf("UpdateResult: %v %v", err, updated)
	}

	report := created.GetReport()
	report.Notes = "after fasting"
	if got, err := c.reports.UpdateReport(ctx, &pb.UpdateReportRequest{Report: report}); err != nil || got.GetReport().GetNotes() != "after fasting" {
		t.Errorf("UpdateReport: %v %v", err, got)
	}

	if _, err := c.results.DeleteResult(ctx, &pb.DeleteResultRequest{Id: added.GetResult().GetId()}); err != nil {
		t.Error(err)
	}
	if _, err := c.reports.DeleteReport(ctx, &pb.DeleteReportRequest{Id: id}); err != nil {
		t.Error(err)
	}
	if _, err := c.reports.GetReport(ctx, &pb.GetReportRequest{Id: id}); status.Code(err) != codes.NotFound {
		t.Errorf("GetReport after delete: %v", err)
	}
}

func TestStatusCodes(t *testing.T) {
	c := startServer(t)
	ctx := context.Background()
	cases := []struct {
		name string
		call func() error
		want codes.Code
	}{
		{"missing id", func() error { _, err := c.reports.GetReport(ctx, &pb.GetReportRequest{}); return err }, codes.InvalidArgument},
		{"missing report", func() error { _, err := c.reports.CreateReport(ctx, &pb.CreateReportRequest{}); return err }, codes.InvalidArgument},
		{"missing collection time", func() error {
			_, err := c.reports.CreateReport(ctx, &pb.CreateReportRequest{Report: &pb.Report{Lab: "A", LabNumber: "1"}})
			return err
		}, codes.InvalidArgument},
		{"unknown test", func() error {
			_, err := c.tests.ListResultsByTest(ctx, &pb.ListResultsByTestRequest{Code: "nope"})
			return err
		}, codes.NotFound},
		{"duplicate report", func() error {
			r := &pb.Report{Lab: "A", LabNumber: "1", CollectedAt: timestamppb.Now()}
			if _, err := c.reports.CreateReport(ctx, &pb.CreateReportRequest{Report: r}); err != nil {
				return err
			}
			_, err := c.reports.CreateReport(ctx, &pb.CreateReportRequest{Report: r})
			return err
		}, codes.AlreadyExists},
	}
	for _, tc := range cases {
		if got := status.Code(tc.call()); got != tc.want {
			t.Errorf("%s: got %v, want %v", tc.name, got, tc.want)
		}
	}
}

func TestToStatusHidesInternalCause(t *testing.T) {
	err := toStatus(context.Background(), errors.New("disk I/O error"))
	if status.Code(err) != codes.Internal || status.Convert(err).Message() != "internal error" {
		t.Errorf("got %v", err)
	}
	if toStatus(context.Background(), nil) != nil {
		t.Error("nil error mapped to a status")
	}
}

func TestUnauthenticatedWithoutUser(t *testing.T) {
	if _, err := userIDFromContext(context.Background()); status.Code(err) != codes.Unauthenticated {
		t.Errorf("got %v", err)
	}
}
