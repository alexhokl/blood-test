package internal

import (
	"context"
	"errors"
	"log/slog"

	otelcodes "go.opentelemetry.io/otel/codes"
	"go.opentelemetry.io/otel/trace"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"

	"github.com/alexhokl/blood-test/database"
)

// ErrorLoggingInterceptor logs any error returned by a handler and marks the
// active span as failed.
//
// Only the method and the status code are recorded. A status message can name
// a lab number or a test code, so it goes back to the caller and nowhere
// else. See AGENTS.md.
func ErrorLoggingInterceptor(
	ctx context.Context,
	req any,
	info *grpc.UnaryServerInfo,
	handler grpc.UnaryHandler,
) (any, error) {
	resp, err := handler(ctx, req)
	if err == nil {
		return resp, nil
	}

	code := status.Code(err)
	trace.SpanFromContext(ctx).SetStatus(otelcodes.Error, code.String())
	level := slog.LevelWarn
	if code == codes.Internal || code == codes.Unknown {
		level = slog.LevelError
	}
	slog.Log(ctx, level, "gRPC error",
		slog.String("method", info.FullMethod),
		slog.String("code", code.String()),
	)
	return resp, err
}

// toStatus maps an error of the database layer to a gRPC status. Messages of
// the database sentinel errors go back to the caller as they are. Anything
// else is a failure of the server: its cause is logged, since the database
// layer never puts a value into an error message, and the caller gets a
// generic message.
func toStatus(ctx context.Context, err error) error {
	switch {
	case err == nil:
		return nil
	case errors.Is(err, database.ErrNotFound):
		return status.Error(codes.NotFound, err.Error())
	case errors.Is(err, database.ErrInvalid):
		return status.Error(codes.InvalidArgument, err.Error())
	case errors.Is(err, database.ErrConflict):
		return status.Error(codes.AlreadyExists, err.Error())
	default:
		slog.ErrorContext(ctx, "internal error", slog.String("error", err.Error()))
		return status.Error(codes.Internal, "internal error")
	}
}
