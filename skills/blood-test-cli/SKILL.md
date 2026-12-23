---
name: blood-test-cli
description: Use when the user asks to record, list, show, update, delete, trend, import or export blood test results with the `blood-test` CLI, or to turn a blood test report (PDF or image) into values in blood-test, parsing it with `lit`.
---

# blood-test-cli

`blood-test` records the values of blood test reports. The CLI talks gRPC to
a `blood-test serve` server. The server address comes from `--service`,
`BLOOD_TEST_SERVICE` or `service` in
`~/Library/Application Support/blood-test/config.yaml`.

## Rules

- Record what the lab printed. Keep values, units and reference ranges as
  shown; fix only OCR typos (`mmoI/L` → `mmol/L`). Do not convert units.
- Do not interpret results beyond the status the CLI prints (normal, LOW,
  HIGH against the printed range). No diagnosis or advice.
- Never store patient identifiers (name, ID number, date of birth, patient
  number, doctor), not even in `notes`.
- Never copy results into commits, issues, the `blood-test` repository or
  other tools. Import files stay next to the source documents.

## Commands

```sh
blood-test report list [--from YYYY-MM-DD] [--to YYYY-MM-DD]
blood-test report get <id>
blood-test report create --lab <lab> --lab-number <no> --collected "YYYY-MM-DD HH:MM" \
  [--reported <time>] [--specimen Blood] [--source-file <name>] [--notes <text>]
blood-test report update <id> [any create flag]
blood-test report delete <id>

blood-test result add --report <id> --test <code> --value <number|text> [--unit <u>] \
  [--low <n>] [--high <n>] [--range-text "<printed range>"] [--flag H] [--comment <c>]
blood-test result update <id> [any add flag] [--clear-low] [--clear-high]
blood-test result delete <id>

blood-test test list
blood-test test upsert --code <code> --name <name> [--panel <panel>] [--alias <a>]...
blood-test trend <code> [--from <date>] [--to <date>]

blood-test import <file.json|->
blood-test export > backup.json
```

Every command accepts `-o json`. Times without a zone are local time.
`--value` is stored as a number when it parses as one, otherwise as text.

## Turning a report into values

1. Parse each document: `lit parse <file.pdf>`. Read the whole output; check
   unclear numbers by rendering the page
   (`lit screenshot <file.pdf> -o <scratch dir> --target-pages <n>`) and
   looking at it.
2. Write one import file (format below). Put it next to the source documents,
   never in a repository.
3. Show the user a summary per report (lab, lab number, collection time,
   number of results, anything uncertain) and wait for approval.
4. `blood-test import <file>`, then `blood-test report list` to check.

### Import file

The JSON form of `bloodtest.v1.ImportReportsRequest`. Unknown keys are
rejected.

```json
{
  "tests": [
    {"code": "ldl_cholesterol", "name": "LDL Cholesterol", "panel": "Lipid Profile",
     "aliases": ["LDL Cholesterol"]}
  ],
  "reports": [
    {"lab": "Lab A", "lab_number": "1001", "specimen": "Blood",
     "collected_at": "2026-01-05T09:30:00+08:00",
     "reported_at": "2026-01-05T11:45:00+08:00",
     "source_file": "report.pdf",
     "results": [
       {"test_code": "ldl_cholesterol", "value_number": 2.9, "unit": "mmol/L",
        "reference": {"high": 3.3, "text": "<3.3"}, "lab_flag": "H"},
       {"test_code": "blood_group", "value_text": "A Positive"}
     ]}
  ]
}
```

- **Codes** are lower snake case and stable. Reuse existing ones
  (`blood-test test list`) and add the printed name as an alias when a lab
  spells it differently. A count and a percentage are separate tests
  (`neutrophils_count`, `neutrophils_percent`).
- **One report per lab number.** Some labs print earlier draws in extra date
  columns, each with its own lab number. Make each column its own report with
  its own collection time. Import merges repeats, so the same column in
  several documents is harmless.
- **Values**: `value_number` for numbers. For `<0.3`, `Negative` or `A
  Positive`, use `value_text` (keep the printed form).
- **Reference range**: `text` as printed. Set `low` and `high` when the range
  has numeric bounds (`40 - 129` → low 40, high 129; `<5.2` or `=<21.0` →
  high only; `>1.6` → low only). When a lab prints only interpretation bands
  (desirable, borderline, high), use the desirable, optimal or normal band.
- **Units**: write the same unit the same way across labs so a trend stays
  one series: `10^9/L` for `x10⁹/L`, `U/L` for `IU/L`. Different units (`%`
  and `L/L` for haematocrit) stay different.
- **Flags** the lab printed next to a value go in `lab_flag`: `↑` and `↓` for
  arrows, otherwise as printed (`H`, `L`, `*`).
- **Earlier draws** that have no document of their own get a `notes` line
  saying so, and no `source_file`.
- **Times** carry the zone offset of the lab (`+08:00` in Hong Kong).
- When OCR leaves a value or column assignment uncertain, check the page
  image. If it is still unclear, leave the result out and list it for the
  user rather than guessing.
