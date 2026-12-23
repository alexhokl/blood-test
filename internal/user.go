package internal

import (
	"context"

	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
)

// contextKeyUser is the context key under which the authentication
// interceptors place the authenticated user identifier. It is an unexported
// struct type so no other package can collide with it or read it by accident.
type contextKeyUser struct{}

// userIDFromContext returns the user the authentication interceptor resolved.
func userIDFromContext(ctx context.Context) (uint, error) {
	userID, ok := ctx.Value(contextKeyUser{}).(uint)
	if !ok || userID == 0 {
		return 0, status.Error(codes.Unauthenticated, "unauthenticated")
	}
	return userID, nil
}
