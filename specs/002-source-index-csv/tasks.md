---

description: "Task list for Source Index as CSV"
---

# Tasks: Source Index as CSV

**Input**: Design documents from `/specs/002-source-index-csv/`

**Prerequisites**: plan.md, spec.md, research.md, data-model.md, contracts/source-index-csv.md, quickstart.md

**Tests**: Requested by FR-012. Write each test before the implementation it covers. The tests are shell tests run by `tests/run.sh`, which provides the helpers in `tests/helpers.sh` (`vault_new`, `course_new`, `mkfile`, `assert_eq`, `assert_exit`, `assert_contains`, `assert_same_hash`).

**Organization**: Tasks are grouped by user story. The CSV reader and writer are shared by every story, so they sit in the Foundational phase.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3)

---

## Phase 1: Setup

**Purpose**: Start from a green baseline on the feature branch.

- [X] T001 Create branch `002-source-index-csv` from `main`, run `tests/run.sh`, and record that it passes before any change. Save `read_index` output for each Course to a `mktemp -d` folder (quickstart.md §3, first block), for the comparison in T021.

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: The CSV reader and writer that every story uses.

**⚠️ CRITICAL**: Do not run `/compile-sources` on the real vault from here until T021, except through the steps in T021.

### Tests

- [X] T002 [P] In `tests/test_common.sh`, replace `test_read_index_round_trips`, `test_read_index_finds_columns_by_name` and `test_read_index_fails_without_columns` with CSV cases. Each case writes `index.csv` by hand and calls `read_index demo`.
  - **Round-trip**: `read_index` output equals `list_files` for `a.pdf` and `graded/b.md`.
  - **Quoting**: a path that needs quoting (`"notes, week ""1"".md"`) reads back as `notes, week "1".md`, with fields per data-model.md `Source Index.path`.
  - **Empty extension**: a file with no extension gives an empty field 2 (data-model.md `Source Index.extension`).
  - **Header only**: an `index.csv` holding only the header gives empty output.
  - **Bad header**: `Path,Size,Last change` gives exit 1, with stderr naming the file.
  - **Bad row**: a row with 3 fields, or a non-numeric size (data-model.md `Source Index.size`), gives exit 1.
- [X] T003 In `tests/test_common.sh`, add the legacy-fallback cases.
  - With only the Markdown `index.md` of the current format, `read_index` returns its rows.
  - With both `index.md` and `index.csv`, `read_index` returns the `index.csv` rows.
  - In `test_list_files_*` (the exclusion loop near line 27), add `index.csv` to the top-level names that are excluded. Add `sub/index.csv` and `sub/index.md` as files that are still listed.
- [X] T004 [P] In `tests/test_sources_sync.sh`, change `test_first_sync_writes_history_and_index` to assert that `index.csv` is exactly `path,extension,size,last_change`, then `graded/hw1.pdf,pdf,182344,2026-09-14T21:03:11`, then `slides/01.pptx,pptx,5120332,2026-08-30T10:12:00`, and that no `index.md` exists. Change `test_empty_diff_touches_nothing` to touch `index.csv` instead of `index.md`.
  - Add `test_sync_quotes_paths`: Source Material `a,b.md` and `q"x.md` are written as `"a,b.md"` and `"q""x.md"` (data-model.md `Source Index.path`). The rows stay sorted by path in byte order. A second sync with no change leaves the vault hash unchanged.

### Implementation

- [X] T005 In `scripts/compile-common.sh`, rework `list_files` and `read_index`.
  - **`list_files`**: add `index.csv` to the top-level exclusion `case`. Keep `index.md` there as the legacy name.
  - **Markdown reader**: rename the current Markdown body of `read_index` to a private `_read_index_md <file>`, unchanged.
  - **New `read_index <course>`**: read `$SOURCES/$1/index.csv` with portable awk only, with no gawk `FPAT` (research.md R1).
    - Line 1 must equal `path,extension,size,last_change`. Otherwise print `index.csv has an unexpected header: <file>` to stderr and exit 1 (research.md R3).
    - For each later row, take `$(NF-2)`, `$(NF-1)` and `$NF` as data-model.md `Source Index.extension`, `Source Index.size` and `Source Index.last_change`. Rejoin `$1..$(NF-3)` with `,` as `Source Index.path`. If that path starts with `"`, strip the outer quotes and turn `""` into `"`.
    - Fail with exit 1, naming the file and line, when `NF < 4` or the size is not all digits.
    - Print `path<TAB>ext(path)<TAB>size<TAB>last_change`, sorted with `LC_ALL=C sort -t$'\t' -k1,1`, and propagate awk's exit status as the Markdown reader does.
  - **Fallback**: when `index.csv` is absent and `index.md` exists, call `_read_index_md` on it. When neither exists, print nothing.
  - Update the comments above both functions. This makes T002 and T003 pass.
- [X] T006 In `scripts/sources-sync.sh`, rewrite `write_index`.
  - Write to a temp file in the Course folder: the header `path,extension,size,last_change`, then `list_files "$course"` rows converted by awk. Quote the path only when it contains `,`, `"` or leading or trailing whitespace, with inner `"` doubled (data-model.md `Source Index.path`, research.md R2). Leave `extension`, `size` and `last_change` as they are.
  - `mv` the temp file to `index.csv`, then `rm -f "$dir/index.md"`.
  - Update the header comment and usage lines to name `index.csv` and say that `--index-only` also removes a legacy `index.md`. This makes T004 pass.
- [X] T007 Run `tests/run.sh`. All tests pass, `test_sources_diff.sh` and `test_sources_changed.sh` included, because they only go through `read_index` and `sources-sync.sh`. Fix any fixture in those two files that still writes `index.md` by hand, keeping its intent.

**Checkpoint**: Scripts read and write the CSV Source Index; the real vault is still untouched.

---

## Phase 3: User Story 1 - Query a Source Index without reading it whole (Priority: P1) 🎯 MVP

**Goal**: Agents get single rows from a Source Index with one standard command.

**Independent Test**: In a test vault after a sync, `awk -F, 'NR>1 && $(NF-2)=="pdf"' index.csv` and `grep -F '<path>,' index.csv` return only the matching rows, including a quoted path.

- [X] T008 [P] [US1] Add `test_index_csv_queries` to `tests/test_sources_sync.sh`. Sync a Course with `a.pdf`, `b.md` and `c, d.pdf`, then assert:
  - the `awk -F, 'NR>1 && $(NF-2)=="pdf"'` query returns exactly the two pdf rows;
  - `awk -F, 'NR>1 && $NF > "<date>"'` returns only the newer rows;
  - Python `csv.DictReader`, run as `python3 -I -c …`, reads `c, d.pdf` back exactly.
- [X] T009 [US1] In `.agents/skills/ask-compendium/SKILL.md` and `.agents/skills/compile-sources/SKILL.md`, wherever an agent is told to look up a file's size, extension or last change in a Source Index, point it to the query one-liners in `specs/002-source-index-csv/contracts/source-index-csv.md#queries-for-agents`. Do not tell it to read the file. Add nothing if a skill has no such step; `rounds.md` is handled in T012.

**Checkpoint**: The query form is tested and documented.

---

## Phase 4: User Story 2 - Compile Sources keeps the CSV Source Index current (Priority: P1)

**Goal**: Update runs detect, report and sync changes through `index.csv` with the same results as before.

**Independent Test**: In a test vault, `sources-changed.sh` reports nothing after a sync and reports only the changed Course after a file is added. That file then appears in `index.csv` after the next sync.

- [X] T010 [P] [US2] In `tests/test_sources_changed.sh`, add `test_csv_index_is_not_listed_as_source_material`: after a sync, `sources-changed.sh` prints nothing, and `sources-diff.sh demo` prints nothing. This proves that `index.csv` is not seen as an added file (FR-008).
  - Add a test where a file named `sub/index.csv` is reported as `added`.
- [X] T011 [P] [US2] In `tests/test_hygiene.sh` `test_kept_paths`, replace `compendium/sources/x/index.md` with `compendium/sources/x/index.csv`.
- [X] T012 [US2] In `.agents/skills/compile-sources/SKILL.md` line 19, change the hard rule to "`index.csv` and `history.md` change only through `scripts/sources-sync.sh`". In `.agents/skills/compile-sources/rounds.md` line 13, change "(`index.md`, or the file system for a Course without one)" to "(`index.csv`, or the file system for a Course without one)".
- [X] T013 [P] [US2] In `specs/001-compile-sources/contracts/vault-formats.md`, replace the `## sources/<course>/index.md` section with a `## sources/<course>/index.csv` section. Give it the three-row example from `specs/002-source-index-csv/contracts/source-index-csv.md` and a link to that contract for field rules and queries. Update any other mention of `index.md` in that file (the vault tree, the excluded files).
- [X] T014 [P] [US2] In `specs/001-compile-sources/contracts/scripts.md`, in the `sources-sync.sh` section (lines 30–34), say that it rewrites `index.csv` and removes a legacy `index.md`. Under `sources-changed.sh` / `sources-diff.sh`, if present, note that they read `index.csv` and fall back to `index.md` while a Course is unconverted.
- [X] T015 [P] [US2] Update the comments in `scripts/sources-changed.sh` and `scripts/sources-diff.sh` only if they name `index.md`. They currently say "Source Index", so expect no change.

**Checkpoint**: The update-run path is fully CSV and documented.

---

## Phase 5: User Story 3 - Existing vaults move to the CSV Source Index (Priority: P2)

**Goal**: A rebuild turns each `index.md` into `index.csv` with the same rows and no Source History entry; a second rebuild changes nothing.

**Independent Test**: The quickstart.md §3 commands report identical rows, no `index.md`, and an empty `history.md` diff.

- [X] T016 [P] [US3] In `tests/test_sources_sync.sh`, rewrite `test_index_only`.
  - Seed a legacy `index.md` in the old 3-column Markdown form, run `--index-only`, then assert:
    - `index.csv` holds `a.md,md,1,2026-01-01T00:00:00`;
    - `index.md` no longer exists;
    - `history.md` keeps the same hash.
  - Running `--index-only` again leaves the vault hash unchanged.
  - Adding `b.md` and running `--index-only` adds its row, and `history.md` still keeps the same hash.
- [X] T017 [US3] In `tests/test_sources_changed.sh`, add `test_unconverted_course_is_not_changed`: sync a Course, hand-write the equivalent legacy `index.md`, and delete `index.csv`. `sources-changed.sh` must print nothing (SC-004).
- [X] T018 [US3] In the `.agents/skills/compile-sources/SKILL.md` Rebuild run, change the nonconforming check from step 2 (line 76) to "a Course with `index.md`, or an `index.csv` whose first line is not `path,extension,size,last_change`". Make step 4 (line 79) read "When a Source Index is nonconforming: `scripts/sources-sync.sh <course> <run-time> --index-only`" (research.md R4).
- [X] T019 [US3] Run `tests/run.sh`. All tests pass.
- [X] T020 [US3] Check that `scripts/sources-changed.sh` on the real vault prints nothing while the three `index.md` files are still in place (quickstart.md §2).
- [X] T021 [US3] Convert the real vault: run `/compile-sources --rebuild`, or with no other nonconforming content, run `scripts/sources-sync.sh <course> "$(TZ=America/Costa_Rica date '+%Y-%m-%dT%H:%M%:z')" --index-only` for each of `big-data-science`, `machine-learning` and `probabilidad-estadistica`. Then run the checks in quickstart.md §3:
  - `read_index` output for each Course matches what T001 saved;
  - no `index.md` remains;
  - `git diff -- 'compendium/sources/*/history.md'` is empty;
  - `sources-changed.sh` prints nothing.

**Checkpoint**: The vault holds only `index.csv` Source Indexes.

---

## Phase 6: Polish & Cross-Cutting Concerns

- [X] T022 [P] Measure SC-002 per quickstart.md §5. The total size of `compendium/sources/*/index.csv` must be at least 20% below 2,067 bytes. Run the §4 queries on `compendium/sources/machine-learning/index.csv`.
- [X] T023 [P] Run `grep -rnI 'index\.md' .agents scripts tests specs/001-compile-sources/contracts README.md AGENTS.md`. Every remaining hit must be an intended legacy mention: the exclusion in `list_files`, `_read_index_md`, the legacy wording in the contracts and the rebuild check, or the legacy tests.
- [X] T024 Run `shellcheck scripts/compile-common.sh scripts/sources-sync.sh` if shellcheck is installed, then `tests/run.sh` one last time.
- [X] T025 Save to memory with `harness:save-to-memory` that the Source Index is now `index.csv`, with right-anchored fields, and that `index.md` is read only as a legacy fallback.

---

## Dependencies & Execution Order

- **Setup (T001)** → **Foundational (T002–T007)** → user stories.
- **US1 (T008–T009)** and **US2 (T010–T015)** each depend only on Foundational and can run in parallel.
- **US3 (T016–T021)** depends on Foundational. T018 edits `SKILL.md` after T009 and T012 so that the three edits to that file don't conflict. T021 is the only step that changes the real vault, and it runs after T019 and T020.
- **Polish (T022–T025)** runs after T021.

Within a phase, write the tests first (T002–T004, T008, T010, T016, T017) and see them fail before the implementation that makes them pass.

## Parallel Example

```text
Foundational tests:  T002 → T003 (same file) ∥ T004
After T007:                    T008 ∥ T010 ∥ T011 ∥ T013 ∥ T014 ∥ T016 ∥ T017
```

`[P]` marks tasks with no dependency on an unfinished task. Tasks in different phases that touch the same test file (T004/T008/T016, T010/T017) are done one after the other.

## Implementation Strategy

1. **MVP**: Phases 1–3, then T012 and T021. This gives a CSV vault that agents can query. US1 is only useful once the real vault holds `index.csv`.
2. **Full**: add the rest of US2 (documentation and contracts), US3's tests and rebuild check, then Polish.
3. Each phase ends with `tests/run.sh` passing, and the real vault changes only in T021.
