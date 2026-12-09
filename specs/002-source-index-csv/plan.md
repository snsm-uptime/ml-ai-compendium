# Implementation Plan: Source Index as CSV

**Branch**: `002-source-index-csv` | **Date**: 2026-12-09 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `/specs/002-source-index-csv/spec.md`

## Summary

Each Course's Source Index moves from `compendium/sources/<course>/index.md`, a titled Markdown table, to `index.csv`: a header `path,extension,size,last_change`, then one row per Source Material file, sorted by path. Only the path is ever quoted. Extension, size and last change can never contain a comma, so they are always the last three comma-separated fields, and a plain `awk -F,` query by extension or last change is exact (research R2). `sources-sync.sh` writes the CSV and removes any `index.md`. `read_index` reads the CSV, and falls back to the legacy `index.md` while a Course is unconverted, so change detection stays correct (research R4). The rebuild run's format check turns any `index.md` into `index.csv` through the existing `--index-only` path. Tests, the skill and the live format contracts change with it.

## Technical Context

**Language/Version**: Bash 5 + POSIX awk (the existing Compile Sources script stack); no Python is added.

**Primary Dependencies**: none new. `awk`, `sort` and `find` are already used by `scripts/compile-common.sh`.

**Storage**: plain files in the vault, `compendium/sources/<course>/index.csv` (UTF-8, LF line endings).

**Testing**: shell tests under `tests/`, run with `tests/run.sh` (`test_common.sh`, `test_sources_sync.sh`, `test_sources_changed.sh`, `test_sources_diff.sh`, `test_hygiene.sh`).

**Target Platform**: Linux (WSL) and macOS, with GNU or BSD userland. The CSV code must not need gawk-only features such as `FPAT`.

**Project Type**: a CLI script toolkit plus an Obsidian vault.

**Performance Goals**: no change. The largest Source Index has 15 rows.

**Constraints**: the Source Index is written only by `scripts/sources-sync.sh`. Runs never commit. Paths containing a newline are out of scope; `list_files` is line-based already.

**Scale/Scope**: 3 Courses and 3 Source Index files; 4 scripts, 1 skill, 2 contract documents and 4 test files change.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

`.specify/memory/constitution.md` is still the unfilled Spec Kit template, so it defines no gates. In its place the plan checks the binding rules in `AGENTS.md` and the Compile Sources skill:

| Rule | Status |
|---|---|
| Source Index and Source History change only through `scripts/sources-sync.sh` | Pass: the writer stays in `sources-sync.sh`, and no agent writes `index.csv` by hand. |
| A run writes to the vault only after the owner's last plan answer | Pass: no new early write. Conversion happens at sync, or in the rebuild's confirmed write step. |
| Scripts never commit | Pass: no git calls are added (`test_no_script_commits` still holds). |
| Shell tests are in `tests/` and run through `tests/run.sh` | Pass: the tests are updated and extended there. |
| Glossary is edited only by `domain-modeling` | Pass: the definition of "Source Index" does not depend on the file format, so the glossary does not change. |
| Spec Kit internals are never hand-edited | Pass: nothing under `.specify/templates/` or `.agents/skills/speckit-*` is touched. |

Re-check after Phase 1: all rows still pass.

## Project Structure

### Documentation (this feature)

```text
specs/002-source-index-csv/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   └── source-index-csv.md
└── tasks.md             # /speckit-tasks
```

### Source Code (repository root)

```text
scripts/
├── compile-common.sh     # list_files excludes index.csv (and legacy index.md); read_index reads CSV, falls back to index.md
├── sources-sync.sh       # write_index emits CSV, removes index.md; --index-only unchanged in meaning
├── sources-changed.sh    # comment only (no logic change)
└── sources-diff.sh       # comment only (no logic change)

.agents/skills/compile-sources/
├── SKILL.md              # hard rule names index.csv; rebuild format check covers index.md or a bad CSV header
└── rounds.md             # owner-tiebreak text names index.csv

specs/001-compile-sources/contracts/
├── vault-formats.md      # Source Index section becomes the CSV format (links to this feature's contract)
└── scripts.md            # sources-sync.sh writes index.csv

tests/
├── test_common.sh        # CSV read round-trip, quoting, bad header, legacy fallback, exclusion
├── test_sources_sync.sh  # CSV output, index.md removed, --index-only conversion
├── test_sources_changed.sh  # unconverted Course not reported as changed
└── test_hygiene.sh       # index.csv is kept by .gitignore

compendium/sources/<course>/index.csv   # 3 files, produced by running the rebuild conversion (not hand-written)
```

**Structure Decision**: the existing script layout stays. The CSV writer goes inside `sources-sync.sh`, and the CSV reader replaces the Markdown reader in `compile-common.sh`, which keeps the Markdown reader as a private legacy fallback. No new script is added.

## Complexity Tracking

No violations.
