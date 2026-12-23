package internal

import (
	"context"

	"go.opentelemetry.io/otel/attribute"
	"go.opentelemetry.io/otel/metric"
)

const meterName = "blood-test"

// appMetrics is populated by SetupOTel once the global MeterProvider has been
// installed. It stays nil when telemetry is disabled; every recording helper
// checks for that, so a missing meter never panics the request path.
var appMetrics *Metrics

// Metrics holds the application-level instruments. They carry counts and
// outcomes only: no lab, test code or value is ever a label. See AGENTS.md.
type Metrics struct {
	// AuthAttempts counts authentication attempts by mode (tailscale or
	// dummy) and outcome (success or failure).
	AuthAttempts metric.Int64Counter
	// ResultsWritten counts results written, by source (manual or import).
	ResultsWritten metric.Int64Counter
}

const (
	attrAuthMode     = attribute.Key("auth.mode")
	attrAuthResult   = attribute.Key("auth.result")
	attrResultSource = attribute.Key("result.source")
)

const (
	sourceManual = "manual"
	sourceImport = "import"
)

// NewMetrics registers the application instruments on the given meter.
func NewMetrics(meter metric.Meter) (*Metrics, error) {
	authAttempts, err := meter.Int64Counter(
		"blood_test.auth.attempts",
		metric.WithDescription("Number of authentication attempts observed by the auth interceptors"),
	)
	if err != nil {
		return nil, err
	}
	resultsWritten, err := meter.Int64Counter(
		"blood_test.results.written",
		metric.WithDescription("Number of results written, by source"),
	)
	if err != nil {
		return nil, err
	}
	return &Metrics{AuthAttempts: authAttempts, ResultsWritten: resultsWritten}, nil
}

func recordAuthAttempt(ctx context.Context, mode, result string) {
	if appMetrics == nil {
		return
	}
	appMetrics.AuthAttempts.Add(ctx, 1, metric.WithAttributes(attrAuthMode.String(mode), attrAuthResult.String(result)))
}

func recordResultsWritten(ctx context.Context, source string, n int) {
	if appMetrics == nil || n <= 0 {
		return
	}
	appMetrics.ResultsWritten.Add(ctx, int64(n), metric.WithAttributes(attrResultSource.String(source)))
}
