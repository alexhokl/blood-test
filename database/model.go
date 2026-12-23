// Package database defines database models and operations
package database

import (
	"time"
)

// Model holds the columns every table shares. gorm.Model is not used because
// its soft delete would keep deleted rows inside the unique indexes, so a
// report deleted by mistake could never be imported again.
type Model struct {
	ID        uint `gorm:"primaryKey"`
	CreatedAt time.Time
	UpdatedAt time.Time
}

// User is an authenticated Tailscale user. It is created on first sight by
// the Tailscale authentication interceptor and owns every test and report.
type User struct {
	Model
	Username string `gorm:"not null;unique"`
}

// TailscaleAddress caches the mapping from a Tailscale peer IP address to a
// User, so the authentication interceptor can resolve subsequent requests from
// the same address without calling WhoIs again.
type TailscaleAddress struct {
	Address string `gorm:"primaryKey;not null;unique"`
	UserID  uint   `gorm:"not null"`
	User    User   `gorm:"foreignKey:UserID"`
}

// Test is an entry of a user's test catalogue. Code is the canonical name a
// result refers to, so the same measurement lines up across labs.
type Test struct {
	Model
	UserID  uint     `gorm:"not null;uniqueIndex:idx_test_user_code,priority:1"`
	User    User     `gorm:"foreignKey:UserID"`
	Code    string   `gorm:"not null;uniqueIndex:idx_test_user_code,priority:2"`
	Name    string   `gorm:"not null"`
	Panel   string   `gorm:"not null;default:''"`
	Aliases []string `gorm:"serializer:json"`
}

// Report is one blood draw. A lab and its lab number identify it, which is
// what lets an import merge the same draw printed in several documents.
type Report struct {
	Model
	UserID      uint       `gorm:"not null;uniqueIndex:idx_report_user_lab,priority:1;index"`
	User        User       `gorm:"foreignKey:UserID"`
	Lab         string     `gorm:"not null;uniqueIndex:idx_report_user_lab,priority:2"`
	LabNumber   string     `gorm:"not null;uniqueIndex:idx_report_user_lab,priority:3"`
	Specimen    string     `gorm:"not null;default:''"`
	CollectedAt time.Time  `gorm:"not null;index"`
	ReportedAt  *time.Time ``
	SourceFile  string     `gorm:"not null;default:''"`
	Notes       string     `gorm:"not null;default:''"`
	Results     []Result   `gorm:"foreignKey:ReportID;constraint:OnDelete:CASCADE"`
}

// Result is one value measured in a report. A report holds at most one result
// per test; a count and a percentage of the same cell type are two tests.
type Result struct {
	Model
	ReportID    uint     `gorm:"not null;uniqueIndex:idx_result_report_test,priority:1"`
	Report      Report   `gorm:"foreignKey:ReportID"`
	TestID      uint     `gorm:"not null;uniqueIndex:idx_result_report_test,priority:2;index"`
	Test        Test     `gorm:"foreignKey:TestID"`
	ValueNumber *float64 ``
	ValueText   string   `gorm:"not null;default:''"`
	Unit        string   `gorm:"not null;default:''"`
	RefLow      *float64 ``
	RefHigh     *float64 ``
	RefText     string   `gorm:"not null;default:''"`
	LabFlag     string   `gorm:"not null;default:''"`
	Comment     string   `gorm:"not null;default:''"`
}

// Status compares a result's numeric value with its reference range.
type Status int

// Status values. StatusUnknown means there is no numeric value or no bound.
const (
	StatusUnknown Status = iota
	StatusNormal
	StatusLow
	StatusHigh
)

// Status reports where the value sits against the reference range. Bounds
// are inclusive: labs print both "=<21.0" and "<5.2", and the printed text is
// kept in RefText for the cases where the difference matters.
func (r *Result) Status() Status {
	if r.ValueNumber == nil || (r.RefLow == nil && r.RefHigh == nil) {
		return StatusUnknown
	}
	v := *r.ValueNumber
	if r.RefLow != nil && v < *r.RefLow {
		return StatusLow
	}
	if r.RefHigh != nil && v > *r.RefHigh {
		return StatusHigh
	}
	return StatusNormal
}
