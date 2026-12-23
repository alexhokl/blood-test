# blood-test

Records the values of blood test reports and shows how each test changes over
time. A Go server keeps the data in SQLite and serves gRPC. The same binary is
the command line client, and a Flutter app (Android and macOS) reads and edits
the same data.

## Usage

```sh
# local server, no authentication
blood-test serve --database ~/.blood-test.db

# point the CLI at it (or set "service" in the config file)
export BLOOD_TEST_SERVICE=localhost:8080

blood-test test upsert --code ldl_cholesterol --name "LDL Cholesterol" --panel "Lipid Profile"
blood-test report create --lab "Lab A" --lab-number 1001 --collected "2026-01-05 09:30"
blood-test result add --report 1 --test ldl_cholesterol --value 2.9 --unit mmol/L \
  --high 3.3 --range-text "<3.3"

blood-test report list
blood-test report get 1
blood-test trend ldl_cholesterol
blood-test export > backup.json
blood-test import backup.json
```

Every command accepts `--output json`.

## Import file

`import` reads the JSON form of `bloodtest.v1.ImportReportsRequest`
(`proto/bloodtest/v1/import_service.proto`):

```json
{
  "tests": [
    {"code": "ldl_cholesterol", "name": "LDL Cholesterol", "panel": "Lipid Profile",
     "aliases": ["LDL", "LDL-C"]}
  ],
  "reports": [
    {"lab": "Lab A", "lab_number": "1001", "specimen": "Blood",
     "collected_at": "2026-01-05T09:30:00+08:00",
     "source_file": "report.pdf",
     "results": [
       {"test_code": "ldl_cholesterol", "value_number": 2.9, "unit": "mmol/L",
        "reference": {"high": 3.3, "text": "<3.3"}}
     ]}
  ]
}
```

Tests are upserted by code. A report is merged into the one with the same lab
and lab number, and an existing report gains only the results for tests it
does not hold yet. Importing the same file twice changes nothing. `export`
writes the same format.

Reports in PDF form are turned into this file outside the application: an
agent following `skills/blood-test-cli/SKILL.md` parses each PDF with
[`lit`](https://github.com/run-llama/liteparse), writes the JSON, and the owner
reviews it before importing.

## Configuration

| Setting | Flag | Environment variable |
|---|---|---|
| Server address (CLI) | `--service` | `BLOOD_TEST_SERVICE` |
| Skip TLS (CLI) | `--insecure` | `BLOOD_TEST_INSECURE` |
| Port | `--port` | `BLOOD_TEST_PORT` |
| Database file | `--database` | `BLOOD_TEST_DATABASE` |
| Tailscale hostname | `--hostname` | `BLOOD_TEST_HOSTNAME` |
| Tailscale auth key | `--ts-auth-key` | `BLOOD_TEST_TS_AUTH_KEY` |
| Tailscale state directory | `--ts-state-dir` | `BLOOD_TEST_TS_STATE_DIR` |

The config file is `<user config dir>/blood-test/config.yaml`
(`~/Library/Application Support/blood-test/config.yaml` on macOS). Loopback
addresses are dialled without TLS.

With `--hostname` the server joins a tailnet through tsnet, serves TLS with a
Tailscale certificate, and resolves each caller to a user by Tailscale
identity. Without it a single local user owns everything.

## Privacy

The database is not encrypted at rest. Telemetry and logs carry RPC names,
status codes and counts, never a value, unit, range, lab or test. The
database stores no patient identifiers. This repository contains no real
results; test fixtures are invented.

## Mobile app

The Flutter app is in `mobile/`. Enter the server address in Settings. It lists
reports, shows each report against its reference ranges, plots the trend of a
test, and adds or edits reports and results.

```sh
task run-flutter   # macOS
task run-android   # first connected Android device
task apk           # release APK
```

## Agent skill

`skills/blood-test-cli/SKILL.md` teaches an AI agent the CLI and the PDF
import flow. Install it with `task install-skill`.

## Building

```sh
task build
task test
task lint
task proto   # after editing proto/bloodtest/v1/*.proto
```

Releases are tags. Cloud Build tests, builds the image
`asia-east1-docker.pkg.dev/craffy/public/blood-test:<tag>` and a signed APK.

## Licence

MIT
