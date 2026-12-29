# AGENTS.md

Conventions for `blood-test`, which records blood test results. Read this
before changing anything.

## What this application is

`blood-test` keeps the values printed on blood test reports, so that each test
can be followed over time. A Go server (`blood-test serve`) holds the data in
SQLite and serves gRPC. The same binary is the CLI. A Flutter app in `mobile/`
reads and edits the same data.

The domain has three shapes:

- **Test**: a catalogue entry with a canonical `code` (e.g. `ldl_cholesterol`),
  a display name, a panel and the aliases labs print for it.
- **Report**: one blood draw, identified by lab and lab number.
- **Result**: one value in a report: a number or a text, a unit, the
  reference range as printed, the lab's flag and a comment.

## Rules that are not negotiable

1. **Record what the lab printed.** Store values, units and reference ranges
   as the report shows them. Fixing an OCR typo (`mmoI/L` → `mmol/L`) is fine.
   Converting units or "correcting" a value is not. The only judgement the
   application makes is the in-range, low or high status against the printed
   range (`database.Result.Status`). Do not add diagnoses, risk scores or
   advice.

2. **No results in telemetry or logs.** Spans, metrics and log records carry
   RPC names, status codes, counts and outcomes only. Never attach a lab, lab
   number, test code, value, unit, reference range, flag, comment or note.
   `internal/error_logging.go` logs method and code only; `toStatus` logs the
   cause of internal errors, and the database layer never puts a value into
   an error message. The GORM SQL logger stays silent because it prints bound
   values.

3. **No personal data in this repository.** It is public. Fixtures,
   `Example:` blocks and the README use invented values and labs ("Lab A").
   Real reports, the extracted import file and exports live outside the
   repository (the owner keeps them next to the PDFs). Patient identifiers
   (name, ID number, date of birth, patient number, doctor) are never stored,
   not even in `notes`.

## Storage and privacy

The SQLite database is not encrypted at rest. Reach is restricted to a
tailnet: with `--hostname` the server joins it through tsnet
(`github.com/alexhokl/privateserver`), and every caller is resolved to a user
by Tailscale WhoIs. Without `--hostname` a fixed local user owns everything.

## Layout

```
main.go                 # cmd.Execute()
cmd/                    # cobra commands: serve, CLI, output
database/               # GORM models and operations; every invariant lives here
internal/               # gRPC handlers, interceptors, OTel
proto/bloodtest/v1/     # .proto files and generated Go (buf)
mobile/                 # Flutter client; generated Dart in mobile/lib/proto
skills/blood-test-cli/  # Agent Skill describing the CLI and the import flow
```

## Database

- GORM + SQLite with `AutoMigrate` only. Adding a table or a nullable column
  is safe; anything else needs a fresh database or a hand-written step.
- Every query is scoped by `user_id`. Another user's row reads as
  `ErrNotFound`.
- There is no soft delete (`database.Model` replaces `gorm.Model`), so a
  deleted report can be imported again without colliding with a hidden row.
- Unique keys: test `(user_id, code)`, report `(user_id, lab, lab_number)`,
  result `(report_id, test_id)`. A count and a percentage of the same cell
  type are two tests (`neutrophils_count`, `neutrophils_percent`).
- `Import` runs in one transaction. An existing report gains only the results
  for tests it lacks, so importing a file twice changes nothing. Some
  labs repeat earlier draws in extra columns; each column is its own report,
  keyed by its lab number.

## gRPC layer

- Protos are managed by buf (`buf.yaml`, `buf.gen.yaml`); run `task proto`
  after editing a `.proto` file. It lints, generates Go and Dart and formats.
  `task proto-breaking` checks against `main`.
- One `internal.Server` implements the four services. Handlers resolve the
  caller, convert, call `database` and convert back.
- Map database errors through `toStatus` only.

## CLI

- Noun first: `report`, `result`, `test`, plus `trend`, `import`, `export`,
  `serve` and `version`. Every command takes `--output table|json`.
- Update commands fetch the current row and change only the flags the user
  typed (`flags.Changed`).
- The import file is the protojson form of `ImportReportsRequest`. Unknown
  fields are rejected. `export` writes the same form without ids and
  statuses.
- Config: `os.UserConfigDir()/blood-test/config.yaml` and `BLOOD_TEST_*`
  environment variables. The database defaults to `$HOME/.blood-test.db`.

## Agent Skill

`skills/blood-test-cli/SKILL.md` describes the CLI and how to turn a new PDF
report into an import file. Update it when a command, flag or the file format
changes. `task install-skill` symlinks it into `~/.agents/skills` and
`~/.claude/skills`.

## Flutter

- Depends on `flutter_helper` (pinned by tag) for the gRPC channel, the
  backend URL setting, the theme setting and common widgets. Material widgets come from
  `package:material_ui/material_ui.dart`.
- The server address is entered in Settings, not compiled in. The app sends
  no credentials; being on the tailnet is the credential.

## Testing and commands

```sh
task test        # Go tests (proto excluded)
task lint        # golangci-lint, flutter analyze, dart fix --dry-run
task sec         # gosec
task vuln        # govulncheck
task proto       # regenerate Go and Dart from the protos
task serve       # local server on :18080 against /tmp/blood-test-dev.db
task flutter-test
```

Releases are tags `0.1.x`, created with `task tag`. Cloud Build
(`cloudbuild.yaml`) runs the Go tests, then builds and pushes the image and a
signed APK.
