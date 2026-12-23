package database

import (
	"fmt"
	"log/slog"
	"os"
	"path/filepath"

	"gorm.io/driver/sqlite"
	"gorm.io/gorm"
	"gorm.io/gorm/logger"
)

// Open opens (creating it if required) the SQLite database at the given path
// and applies the schema. The parent directory is created if it does not
// already exist. Foreign keys are switched on so deleting a report removes
// its results.
//
// The database is not encrypted at rest; the deployment model restricts reach
// to a tailnet. See AGENTS.md.
func Open(path string) (*gorm.DB, error) {
	if path == "" {
		return nil, fmt.Errorf("database file path cannot be empty")
	}

	dir := filepath.Dir(path)
	if err := os.MkdirAll(dir, 0o750); err != nil {
		slog.Warn(
			"failed to create directory",
			slog.String("path", dir),
			slog.String("error", err.Error()),
		)
	}

	db, err := gorm.Open(
		sqlite.Open(path+"?_foreign_keys=on"),
		&gorm.Config{
			// The SQL logger stays silent: it prints statements with their
			// bound values, which are results. Errors still reach the caller
			// as return values. See AGENTS.md.
			Logger:         logger.Default.LogMode(logger.Silent),
			TranslateError: true,
		},
	)
	if err != nil {
		return nil, fmt.Errorf("failed to open database: %w", err)
	}

	if err := AutoMigrate(db); err != nil {
		return nil, fmt.Errorf("failed to migrate database schema: %w", err)
	}

	return db, nil
}

// AutoMigrate creates or updates the tables. It is idempotent.
func AutoMigrate(db *gorm.DB) error {
	return db.AutoMigrate(
		&User{},
		&TailscaleAddress{},
		&Test{},
		&Report{},
		&Result{},
	)
}
