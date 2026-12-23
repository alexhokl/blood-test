package internal

import (
	"context"

	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
	"gorm.io/gorm"

	"github.com/alexhokl/blood-test/database"
	pb "github.com/alexhokl/blood-test/proto/bloodtest/v1"
)

// Server implements every service of bloodtest.v1 against one database.
type Server struct {
	pb.UnimplementedReportServiceServer
	pb.UnimplementedResultServiceServer
	pb.UnimplementedTestServiceServer
	pb.UnimplementedImportServiceServer

	db *gorm.DB
}

// NewServer returns a Server backed by db.
func NewServer(db *gorm.DB) *Server {
	return &Server{db: db}
}

func requireID(id uint64, what string) error {
	if id == 0 {
		return status.Errorf(codes.InvalidArgument, "%s id is required", what)
	}
	return nil
}

// --- ReportService ----------------------------------------------------------

func (s *Server) CreateReport(ctx context.Context, req *pb.CreateReportRequest) (*pb.CreateReportResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if req.GetReport() == nil {
		return nil, status.Error(codes.InvalidArgument, "report is required")
	}
	report, err := database.CreateReport(s.db, userID, fromProtoReport(req.GetReport()), fromProtoResults(req.GetReport().GetResults()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	recordResultsWritten(ctx, sourceManual, len(report.Results))
	return &pb.CreateReportResponse{Report: toProtoReport(report)}, nil
}

func (s *Server) GetReport(ctx context.Context, req *pb.GetReportRequest) (*pb.GetReportResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetId(), "report"); err != nil {
		return nil, err
	}
	report, err := database.GetReport(s.db, userID, uint(req.GetId()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.GetReportResponse{Report: toProtoReport(report)}, nil
}

func (s *Server) ListReports(ctx context.Context, req *pb.ListReportsRequest) (*pb.ListReportsResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	reports, err := database.ListReports(s.db, userID, filterFrom(req.GetFrom(), req.GetTo()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	out := make([]*pb.Report, 0, len(reports))
	for i := range reports {
		out = append(out, toProtoReport(&reports[i]))
	}
	return &pb.ListReportsResponse{Reports: out}, nil
}

func (s *Server) UpdateReport(ctx context.Context, req *pb.UpdateReportRequest) (*pb.UpdateReportResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetReport().GetId(), "report"); err != nil {
		return nil, err
	}
	report, err := database.UpdateReport(s.db, userID, fromProtoReport(req.GetReport()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.UpdateReportResponse{Report: toProtoReport(report)}, nil
}

func (s *Server) DeleteReport(ctx context.Context, req *pb.DeleteReportRequest) (*pb.DeleteReportResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetId(), "report"); err != nil {
		return nil, err
	}
	if err := database.DeleteReport(s.db, userID, uint(req.GetId())); err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.DeleteReportResponse{}, nil
}

// --- ResultService ----------------------------------------------------------

func (s *Server) AddResult(ctx context.Context, req *pb.AddResultRequest) (*pb.AddResultResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetReportId(), "report"); err != nil {
		return nil, err
	}
	if req.GetResult() == nil {
		return nil, status.Error(codes.InvalidArgument, "result is required")
	}
	result, err := database.AddResult(s.db, userID, uint(req.GetReportId()), fromProtoResult(req.GetResult()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	recordResultsWritten(ctx, sourceManual, 1)
	return &pb.AddResultResponse{Result: toProtoResult(result)}, nil
}

func (s *Server) GetResult(ctx context.Context, req *pb.GetResultRequest) (*pb.GetResultResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetId(), "result"); err != nil {
		return nil, err
	}
	result, err := database.GetResult(s.db, userID, uint(req.GetId()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.GetResultResponse{Result: toProtoResult(result)}, nil
}

func (s *Server) UpdateResult(ctx context.Context, req *pb.UpdateResultRequest) (*pb.UpdateResultResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetResult().GetId(), "result"); err != nil {
		return nil, err
	}
	result, err := database.UpdateResult(s.db, userID, uint(req.GetResult().GetId()), fromProtoResult(req.GetResult()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.UpdateResultResponse{Result: toProtoResult(result)}, nil
}

func (s *Server) DeleteResult(ctx context.Context, req *pb.DeleteResultRequest) (*pb.DeleteResultResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if err := requireID(req.GetId(), "result"); err != nil {
		return nil, err
	}
	if err := database.DeleteResult(s.db, userID, uint(req.GetId())); err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.DeleteResultResponse{}, nil
}

// --- TestService ------------------------------------------------------------

func (s *Server) ListTests(ctx context.Context, _ *pb.ListTestsRequest) (*pb.ListTestsResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	tests, err := database.ListTests(s.db, userID)
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	out := make([]*pb.Test, 0, len(tests))
	for i := range tests {
		out = append(out, toProtoTest(&tests[i]))
	}
	return &pb.ListTestsResponse{Tests: out}, nil
}

func (s *Server) UpsertTest(ctx context.Context, req *pb.UpsertTestRequest) (*pb.UpsertTestResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if req.GetTest() == nil {
		return nil, status.Error(codes.InvalidArgument, "test is required")
	}
	test, err := database.UpsertTest(s.db, userID, fromProtoTest(req.GetTest()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	return &pb.UpsertTestResponse{Test: toProtoTest(test)}, nil
}

func (s *Server) ListResultsByTest(ctx context.Context, req *pb.ListResultsByTestRequest) (*pb.ListResultsByTestResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	if req.GetCode() == "" {
		return nil, status.Error(codes.InvalidArgument, "test code is required")
	}
	test, points, err := database.ListResultsByTest(s.db, userID, req.GetCode(), filterFrom(req.GetFrom(), req.GetTo()))
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	out := make([]*pb.TrendPoint, 0, len(points))
	for i := range points {
		out = append(out, &pb.TrendPoint{
			CollectedAt: timestampOrNil(&points[i].CollectedAt),
			Lab:         points[i].Lab,
			Result:      toProtoResult(&points[i].Result),
		})
	}
	return &pb.ListResultsByTestResponse{Test: toProtoTest(test), Points: out}, nil
}

// --- ImportService ----------------------------------------------------------

func (s *Server) ImportReports(ctx context.Context, req *pb.ImportReportsRequest) (*pb.ImportReportsResponse, error) {
	userID, err := userIDFromContext(ctx)
	if err != nil {
		return nil, err
	}
	tests := make([]database.Test, 0, len(req.GetTests()))
	for _, t := range req.GetTests() {
		tests = append(tests, fromProtoTest(t))
	}
	reports := make([]database.ImportReport, 0, len(req.GetReports()))
	for _, r := range req.GetReports() {
		reports = append(reports, database.ImportReport{Report: fromProtoReport(r), Results: fromProtoResults(r.GetResults())})
	}
	summary, err := database.Import(s.db, userID, tests, reports)
	if err != nil {
		return nil, toStatus(ctx, err)
	}
	recordResultsWritten(ctx, sourceImport, summary.ResultsAdded)
	return &pb.ImportReportsResponse{
		TestsUpserted:  uint32(summary.TestsUpserted),  // #nosec G115 -- counts of one request
		ReportsCreated: uint32(summary.ReportsCreated), // #nosec G115
		ReportsMerged:  uint32(summary.ReportsMerged),  // #nosec G115
		ResultsAdded:   uint32(summary.ResultsAdded),   // #nosec G115
		ResultsSkipped: uint32(summary.ResultsSkipped), // #nosec G115
	}, nil
}

// Register adds every service to the gRPC server.
func (s *Server) Register(r grpc.ServiceRegistrar) {
	pb.RegisterReportServiceServer(r, s)
	pb.RegisterResultServiceServer(r, s)
	pb.RegisterTestServiceServer(r, s)
	pb.RegisterImportServiceServer(r, s)
}
