---

description: "Task list for Compile Sources"
---

# Tasks: Compile Sources

**Input**: Design documents from `specs/001-compile-sources/`

**Prerequisites**: [plan.md](./plan.md), [spec.md](./spec.md), [research.md](./research.md), [data-model.md](./data-model.md), [contracts/](./contracts/), [quickstart.md](./quickstart.md)

**Context**: [Compendium](../../GLOSSARY-MAP.md) ([docs/GLOSSARY.md](../../docs/GLOSSARY.md)). Use canonical terms (Compile Sources, Course, Source Material, Graded Material, Source Index, Source History, Course Glossary, Concept, Example, Derived Example, Discrepancy, External Source, Official Reference); never "compile run", "manifest", "changelog" or other `_Avoid_` terms.

**Tests**: The plan requires every deterministic script to be tested by `tests/run.sh` (plan "Testing", research R13), so each script gets a test file written before it. Agent behaviour is checked with the [quickstart.md](./quickstart.md) scenarios.

**Organization**: Tasks are grouped by user story so each story can be implemented and checked as its own increment.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependency on an incomplete task)
- **[Story]**: The user story the task belongs to (US1…US6)

## Shared rules for every script task

Every script in `scripts/` follows [contracts/scripts.md](./contracts/scripts.md): Bash with `set -euo pipefail`, run from the repository root, sources `scripts/compile-common.sh`, accepts a Course as `<course>` or `compendium/sources/<course>`, honours `COMPENDIUM_DIR` (default `compendium/`), computes every time with `TZ=America/Costa_Rica`, prints results to stdout and errors to stderr, never commits, and uses the exit codes "`0` ok · `1` operation failed · `2` bad argument (path that is not a Course, unknown flag) · `3` missing tool (preflight only)". Python helpers run only through `uv run --group compile python scripts/py/<helper>.py`.

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Python environment, ignore rules, vault skeleton and the empty skill folder.

- [ ] T001 Create the root `uv` project: `pyproject.toml` with no package (`[tool.uv] package = false`), `requires-python = ">=3.12,<3.13"`, dependency group `compile` = `markitdown[pptx]`, `openpyxl`, `pypdf` and group `examples` = `jupyter`, `nbconvert`, `ipykernel`, `numpy`, `matplotlib`; write `.python-version` containing `3.12`; run `uv lock` to create the committed `uv.lock` (research R2)
- [ ] T002 [P] Check `.gitignore` ends with the vault block from contracts/vault-formats.md "Ignore rules" (starting `!compendium/**`, after every generic pattern) and holds none of the generic `.obsidian…` lines; keep the existing `.cache` line (it covers `.cache/compile-sources/`) (FR-031). Applied during /speckit-analyze remediation; verify only
- [ ] T003 [P] Create the vault skeleton: `compendium/concepts/.gitkeep`, `compendium/examples/.gitkeep`, `compendium/sources/.gitkeep`, `compendium/assets/data/README.md` (title `# Datos de Ejemplos` and the rule "one line `- <file>: <origin>` per file, ≤ 1 MB each"), and `compendium/.obsidian/app.json` with `{"newLinkFormat": "absolute", "useMarkdownLinks": false}` so links are absolute-in-vault without `.md` (US6-1, US6-2)
- [ ] T004 [P] Create `.claude/skills/compile-sources/SKILL.md` with front matter `name: compile-sources`, a one-line description, and `disable-model-invocation: true`, plus empty `## Update run`, `## Rebuild run` and `## Report` headings to fill in later phases (contracts/command.md, research R7)

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Test harness, shared script library and the run cache that every story's scripts and SKILL.md steps use.

**⚠️ CRITICAL**: No user story work can begin until this phase is complete.

- [ ] T005 Create `tests/run.sh`: with no arguments run every `tests/test_*.sh`, otherwise the given files; source each file in a subshell, run every function named `test_*`, print `ok <file>:<fn>` or `FAIL <file>:<fn>` with captured stderr, and exit with 1 if any test fails (contracts/scripts.md "Tests", research R13)
- [ ] T006 Create `tests/helpers.sh`: `vault_new` (a `mktemp -d` vault exported as `COMPENDIUM_DIR`, removed on exit), `course_new <course>`, `mkfile <course> <rel> <size> <YYYY-MM-DD HH:MM:SS>` (uses `truncate -s` and `TZ=America/Costa_Rica touch -d` so size and last change are exact), and assertions `assert_eq`, `assert_exit <code> <cmd…>`, `assert_contains <file> <text>`, `assert_missing <file>`, `assert_same_hash <file> <hash>`
- [ ] T007 Create `scripts/compile-common.sh` (sourced, not executed): `VAULT=${COMPENDIUM_DIR:-compendium}`, `export TZ=America/Costa_Rica`; `resolve_course <arg>` that accepts `<course>` or `compendium/sources/<course>` and exits 2 with an error for any path outside `compendium/sources/` or not a directory directly under it; `list_courses`; `list_files <course>` printing `path<TAB>extension<TAB>size<TAB>last_change` sorted with `LC_ALL=C`, where extension is "lowercase, without the dot; empty when the file has none", last_change is "`YYYY-MM-DDTHH:MM:SS`, America/Costa_Rica, whole seconds", and excluded are "`GLOSSARY.md`, `history.md`, `index.md` and `rejected.md` at the Course root, any path segment starting with `.`, and file names matching `~$*`"; `read_index <course>` parsing the `index.md` table back into the same TSV, locating the Path, Size and Last change columns by header name, not by position, so an index in an earlier format still parses, and exiting 1 if any of the three is missing; `run_time_now` printing `YYYY-MM-DDTHH:MM-06:00` (data-model.md "Source Material file", research R4)
- [ ] T008 [P] Write `tests/test_common.sh`: `resolve_course` accepts both argument forms and exits 2 for `compendium/concepts`, a missing folder and a nested folder; `list_files` excludes the four meta files, dotfiles, files under dot folders and `~$book.xlsx`, keeps `graded/`, sorts byte-wise; `read_index` round-trips a written index
- [ ] T009 Write `tests/test_run_cache.sh` for `new`, `find` (newest kept folder with the same mode and the same set of Courses, nothing otherwise), `step`, `done`, and `fp` (stable across calls, independent of argument order, changes after `touch` or removal of any listed file) against a temporary `.cache` root
- [ ] T010 Create `scripts/run-cache.sh` with subcommands `new <mode> <run-time> <course>…` (creates `.cache/compile-sources/<YYYY-MM-DDTHHMM>/` and `state.json` with `mode` (`update` or `rebuild`), `run_time`, sorted `courses`, `step`, empty `fingerprints` and `diff`; prints the folder), `find <mode> <course>…`, `fp <course>/<path>…` (sha256 of the sorted `path<TAB>size<TAB>last_change` lines; a missing file counts as `path<TAB>-<TAB>-`), `step <dir> <step>` (step values `diff → preflight → extract → read → merge → plan → write → glossary → sync → done`, rebuild `check → plan → write → glossary → sync → done`) and `done <dir>` (deletes the folder) (contracts/run-cache.md "state.json", data-model.md "Run cache")

**Checkpoint**: `tests/run.sh` passes; user stories can start.

---

## Phase 3: User Story 1 - Source History and Source Index sync (Priority: P1) 🎯 MVP

**Goal**: Detect changed Courses, describe their Changes, check tools, and sync `history.md` and `index.md` as the last step of a Course.

**Independent Test**: Add, update, rename and remove files in a Course folder, run `/compile-sources <course>` with no Concepts approved, and check `history.md` and `index.md` against the file system (quickstart §1, §2).

### Tests for User Story 1

- [ ] T011 [P] [US1] Write `tests/test_sources_changed.sh`: a Course with no `index.md` and one file is changed; a Course whose files match its index is not printed; output is sorted, one name per line; empty output when nothing changed; an invalid path exits 2; nothing is written (hash the vault before and after)
- [ ] T012 [P] [US1] Write `tests/test_sources_diff.sh`: added, updated (size differs; time differs), removed; a rename for exactly one vanished and one new file with the same size and last change; a move into `graded/` and out of it is a rename; "Two vanished and two new files share size and change time: no rename is inferred; all four are recorded as removed and added"; output order "removed, renamed, updated, added", each sorted by path; bullet text exactly `` - renamed `old` → `new` ``; `--json` fields `kind`, `path`, `from` (renamed only), `extension`, `size`, `last_change`
- [ ] T013 [P] [US1] Write `tests/test_sources_sync.sh`: first sync writes `# Source History: <course>`, a blank line, `## <run-time>` and the bullets; a second sync appends a new heading only; an empty diff touches neither file (same hash and mtime); `index.md` matches the contract table exactly, sorted by path, with Graded Material rows; `--index-only` rewrites `index.md` (also on an unchanged Course) and leaves `history.md` untouched
- [ ] T014 [P] [US1] Write `tests/test_preflight.sh` using a `PATH` holding only stub tools: a new `.pdf` with no `pdftotext` exits 3 and prints `missing: pdftotext (needed for .pdf)` and `sudo apt install poppler-utils`; a new `.md` only exits 0; tools for extensions that did not change are not checked; a removed `.pdf` triggers no check; `--examples` checks the `examples` group

### Implementation for User Story 1

- [ ] T015 [US1] Implement `scripts/sources-changed.sh [<course>]`: a Course is changed exactly when `list_files` differs from `read_index`; print changed Courses sorted, write nothing (FR-003, contracts/scripts.md)
- [ ] T016 [US1] Implement `scripts/sources-diff.sh <course> [--json]`: compare `list_files` with `read_index`; same path with different size or last change → updated; group vanished and new paths by `(size, last_change)` and, for a key with exactly one vanished and one new file, emit a rename, otherwise removed plus added; never match a path to itself; print bullets in the order removed, renamed, updated, added (data-model.md "Change", research R4)
- [ ] T017 [US1] Implement `scripts/sources-sync.sh <course> <run-time> [--index-only]`: validate `<run-time>` as `YYYY-MM-DDTHH:MM-06:00`; `--index-only` skips the empty-diff check, always rewrites `index.md` and never touches `history.md`; otherwise, on an empty diff touch nothing and exit 0; otherwise create `history.md` with `# Source History: <course>` if missing, append a blank line, `## <run-time>` and the `sources-diff.sh` bullets, then rewrite `index.md` as `# Source Index: <course>` plus the table `| Path | Extension | Size | Last change |` with backticked relative paths, size in bytes and `YYYY-MM-DDTHH:MM:SS`, sorted by path (FR-006, FR-007, contracts/vault-formats.md)
- [ ] T018 [US1] Implement `scripts/compile-preflight.sh <course>… | --examples`: gather extensions of added, updated and renamed files from `sources-diff.sh --json`, check only the tools of research R3 (pdf → `pdftotext`, `pdfinfo`, `pdftoppm` + `compile` group; docx → `pandoc`; xlsx → `compile`; pptx → `compile`; ppt → `soffice` + poppler; ipynb → `jq`; md, txt, py and images → nothing), test a group with `uv run --no-sync --group <g> python -c 'import <module>'`, print one `missing: <tool> (needed for .<ext>)` block with its install command per missing tool and exit 3; never install anything (FR-005)
- [ ] T019 [US1] Write the update path skeleton in `.claude/skills/compile-sources/SKILL.md` (contracts/command.md steps 1–4, 13, 14 with an empty plan): validate the argument with `resolve_course` and stop on exit 2 changing nothing; set the run time with `run_time_now`; run `sources-changed.sh`, and when nothing changed print "Sin cambios" and stop without creating a cache; then `run-cache.sh new update <run-time> <changed courses>`; show each Course's `sources-diff.sh` bullets without writing; run `compile-preflight.sh` and stop on exit 3 keeping the cache; then, for each Course as its last step, `sources-sync.sh <course> <run-time>`; print the per-Course report; never commit; never write `index.md` or `history.md` by hand (US6-6)
- [ ] T020 [US1] Run `tests/run.sh` and quickstart §1 steps 1–2, 5–6 and §2 by hand on a scratch Course `compendium/sources/demo/`, then delete the scratch Course

**Checkpoint**: Change detection and sync work end to end; MVP done.

---

## Phase 4: User Story 2 - Course Glossary refresh (Priority: P2)

**Goal**: Extract and read changed Source Material, draft Spanish Course Glossary entries, settle ownership and clashes, ask the Glosarios round, and write approved entries and `GLOSSARY-MAP.md` relationships through domain-modeling.

**Independent Test**: Add Source Material introducing one new term and one term owned by another Course; check the drafted entry, the `GLOSSARY-MAP.md` relationship, and that nothing is written before approval (quickstart §3 steps 1–3).

### Tests for User Story 2

- [ ] T021 [P] [US2] Write `tests/test_extract.sh`: md, txt and py get `<<line N>>` markers every 50 lines and a latin1 file is converted to UTF-8; ipynb gets 1-based `<<cell N>>` blocks with source and text outputs; an image produces no text and `view` lists it; a small generated PDF (skipped with a notice when `pdftotext` is missing) gets `<<page N>>` markers and a page under 200 characters is flagged `view`; every run writes a `.meta.json` with `path`, `format`, `units`, `unit_name`, `tokens`, `view`, `outline`; an unsupported extension exits 1
- [ ] T022 [P] [US2] Write `tests/test_reading_batches.sh` from fixture `.meta.json` files: small files packed in path order up to 60k tokens; a large file split by its outline, a still-large section split one level deeper, then into ranges of at most 20 units; a file with no outline gets 20-unit ranges with `"no_outline": true`; token estimate is characters ÷ 4 plus 3,000 per `view` unit; the script prints the batch count
- [ ] T023 [P] [US2] Write `tests/test_candidates_group.sh`: proposals from two batches with the same slug, and with different slugs but the same English name differing only in case and accents, are grouped into one entry each with every candidate kept, for both `terms` and `concepts`
- [ ] T024 [P] [US2] Write `tests/test_rejected.sh`: `rejected-append.sh` creates `rejected.md` with `# Rechazados: <course>` and the header `| Fecha | Elemento | Fuente | Última modificación |` once and appends rows; `rejected-check.sh` prints a key while every row for it names an existing file with the same last change, stops printing it after `touch` or removal of that file, keeps an `externa:` row with `—` suppressed, and `--json` prints `{ "<key>": [{ "source", "last_change" }] }`

### Implementation for User Story 2

- [ ] T025 [P] [US2] Create `scripts/py/xlsx_cells.py`: with openpyxl (`data_only=False` and a second `data_only=True` load), print `<<sheet S>>` per sheet and one `S!A1 = value` line per non-empty cell, appending `⟨formula⟩` when the cell has one (research R5)
- [ ] T026 [P] [US2] Create `scripts/py/pdf_outline.py`: with pypdf, print the bookmark outline as JSON `[{ "title", "level", "start", "end" }]` (1-based pages, `end` = next same-or-higher entry's start − 1 or the last page); print `[]` when there is none
- [ ] T027 [P] [US2] Create `scripts/py/pptx_math.py`: print, one per line, the 1-based numbers of slides whose XML contains `m:oMath`
- [ ] T028 [US2] Implement `scripts/extract.sh <file> <out-dir> [--course-root <dir>]` per research R5: pdf via `pdftotext -layout` split on `\f` into `<<page N>>`, flag `view` pages with under 200 characters or more than 3% math glyphs, render them with `pdftoppm -r 150` to `<rel>.view/<N>.png`, outline from `pdf_outline.py`; docx via `pandoc -f docx -t markdown --extract-media=<out-dir>/media` with heading outline; xlsx via `xlsx_cells.py`; pptx via markitdown with `<!-- Slide number: N -->` rewritten to `<<slide N>>`, slide-title outline, and `m:oMath` slides converted with `soffice` and flagged `view`; ppt via `soffice --headless -env:UserInstallation=file://<cache>/lo-profile --convert-to pdf` then the pdf path (page = slide); ipynb via `jq`; md, txt, py with `<<line N>>` and `iconv -f latin1` for non-UTF-8; images as `view` with no text; write `<rel>.meta.json` (contracts/run-cache.md "extract"); exit 1 on an unsupported extension or tool failure
- [ ] T029 [US2] Implement `scripts/reading-batches.sh <course> <cache-dir>` per research R6, reading `<cache-dir>/extract/<course>/**/*.meta.json` and writing `<cache-dir>/batches/<course>.json` with `small` entries (`id`, `files`, `tokens`) and `section` entries (`id`, `file`, `start`, `end`, `title`, `no_outline`)
- [ ] T030 [US2] Implement `scripts/candidates-group.sh <cache-dir> <course>`: group `<cache-dir>/proposals/<course>/*.json` candidates by slug, then by English name (case-insensitive, accents removed), and write `<cache-dir>/proposals/<course>.grouped.json` in the proposals shape with one entry per group and every candidate kept
- [ ] T031 [P] [US2] Implement `scripts/rejected-append.sh <course> <run-time> <key> <label> <source> <last-change>` writing rows as `` | <run-time> | `<key>` <label> | `<source>` | <last-change> | `` (a URL source is written unquoted and its last change is `—`) (contracts/vault-formats.md "rejected.md")
- [ ] T032 [P] [US2] Implement `scripts/rejected-check.sh <course> [--json]` per research R9: a key is suppressed while every row for it names a file that still exists with the same last change; `externa:` rows stay suppressed until deleted
- [ ] T033 [US2] Write `.claude/skills/compile-sources/reader.md`: the reader subagent gets paths to its batch entry, extracted text, `.view/` images (read with `Read`), the Course Glossary, the Concept slug list (`ls compendium/concepts`), the file outline and `docs/GLOSSARY.md`; it writes only `proposals/<course>/<batch>.json` in the contracts/run-cache.md "proposals" shape; terms are ML or AI terms with a Spanish term, English name, a one- or two-sentence Spanish definition, `avoid` only for a real synonym, area and slug (ASCII kebab-case from the Spanish name); every claim and term carries `{ path, pos }` from the `<<unit N>>` markers; Graded Material text is never quoted, and a Derived Example candidate records only the tested Concept and `derived_from: "graded/<file>"`
- [ ] T034 [US2] Add update steps 5–8 to `.claude/skills/compile-sources/SKILL.md`: record fingerprints in `state.json`; `extract.sh` each added or updated file into `<cache>/extract/<course>/` (never removed or renamed files); `reading-batches.sh` per Course; dispatch one general-purpose reader subagent per batch in parallel with a fresh context, passing paths only; `candidates-group.sh` per Course; `run-cache.sh step` after each step; list files with `no_outline` for the report under "Sin esquema (rangos fijos)"
- [ ] T035 [US2] Add the glossary part of step 9 to `.claude/skills/compile-sources/SKILL.md`: read `GLOSSARY-MAP.md` and every Course Glossary; a term owned by another Course becomes a relationship item (`**<Owner Course> → <Course>**` added or extended, Course added to the Concept's `courses`, content merged into the existing Concept), never a second entry (FR-012); two Courses introducing the same new term in one run → a single-select owner question whose default "(Recomendado)" is the Course whose Source Material containing the term has the earliest last change in its Source Index (FR-013); a clash (owned elsewhere with another meaning, overloaded, or listed under `_Avoid_`) → a single-select `clash:` item with candidate names plus "Rechazar el término"; drop keys printed by `rejected-check.sh` and count them as `suppressed`; write `plan.json` items with keys `glosario:<course>:<slug>`, `clash:<course>:<slug>` and `dueno:<slug>` for owner ties (contracts/run-cache.md "plan.json")
- [ ] T036 [US2] Add step 10's summary and Glosarios round to `.claude/skills/compile-sources/SKILL.md`: print Courses changed, counts per section and rejected items skipped; ask entries `**<Spanish term>** (<English name>):` as AskUserQuestion multiSelect options, 4 per question, 4 questions per round, headers paged like `Nuevos 1/3`, no bulk approve; single-select for clashes and owner ties; write each answer with its `sources_fp` (from `run-cache.sh fp`) to `answers.json` as it arrives; an option not selected is a rejection; a rejected term drops its Concept from later rounds (US3-5); nothing is written before the last round (FR-017, research R8)
- [ ] T037 [US2] Add step 12 to `.claude/skills/compile-sources/SKILL.md`: after the last round, invoke `harness:domain-modeling` once per run, passing the approved entries, their owning Course and the relationships as **already decided by the owner in the Glosarios round**, and telling it to write them in the contract format without re-asking ownership or challenging terms (it may only flag a conflict with an existing entry, which goes to the report; see `docs/adr/0001-compile-sources-writes-glossaries-non-interactively.md`); it writes approved entries to `compendium/sources/<course>/GLOSSARY.md` in the contract format (title, one-sentence scope, `## <Área>` headings sorted alphabetically, entries sorted alphabetically, `_Avoid_` only when a real synonym exists, `Concepto: [[concepts/<slug>]]`) and to add each new Course to `GLOSSARY-MAP.md` as `- [<Course>](./compendium/sources/<course>/GLOSSARY.md): <scope>` and each relationship under `## Relationships` in the domain-modeling format (`**<Owner Course> → <Course>** (upstream: <Owner Course>; owner of `<Término>`: <Owner Course>; …)`, one `owner of` clause added per newly shared term); a clash answered "Rechazar el término" is recorded with its `clash:` key; then call `rejected-append.sh` once per rejected item and source file (FR-011, FR-018); a removed Source Material file leaves its glossary entry unchanged (US2-6)
- [ ] T038 [US2] Run `tests/run.sh` and quickstart §3 steps 1–3 for the glossary parts on the scratch Course

**Checkpoint**: Glossary entries are drafted, approved and written through domain-modeling; rejections are recorded.

---

## Phase 5: User Story 3 - Plan approval and Concepts (Priority: P3)

**Goal**: Merge candidate Concepts, run the remaining plan rounds, and write approved Concepts in the vault format with every claim cited.

**Independent Test**: Add one PDF and one notebook to a Course, approve some proposals and reject others, and check the written Concept files, citations and `rejected.md` (quickstart §3 step 4).

### Tests for User Story 3

- [ ] T039 [P] [US3] Write `tests/test_concept_check.sh` with fixture Concepts in a test vault: a valid Concept passes; it reports `file:line: problem` and exits 1 for a missing front matter key, a section out of order, a `created` not in `YYYY-MM-DDTHH:MM-06:00`, a footnote linking to a missing vault file, and a claim with no footnote; it accepts a struck-through `(eliminada) #deleted` footnote and a `⚠️ Fuente externa (no provista por el dueño):` footnote; `## Discrepancias` is optional

### Implementation for User Story 3

- [ ] T040 [US3] Implement `scripts/concept-check.sh <concept.md>…`: check front matter keys `aliases`, `courses`, `tags`, `dependencies`, `links`, `created`, `updated`; `created`/`updated` as `YYYY-MM-DDTHH:MM-06:00`; body order `# <name>`, `>` summary, `> [!abstract] Definición`, `## Intuición`, `## Formalización`, `## Notación`, optional `## Discrepancias`, `## Casos de uso`, `## Ejemplos`, `## Relacionados`, `## Historial`, then footnotes; every claim in the Definición and sections carries a footnote; every footnote `[[sources/<course>/<file>…]]` resolves to an existing vault file (position suffixes `#page=N`, `, diapositiva N`, `, hoja S!A1`, `#<heading>`, `, celda N`, `, línea N` stripped) or is marked `(eliminada)` or carries the External Source disclaimer; a `deleted-source` tag is present when any footnote is `(eliminada)` (FR-020, FR-021, research R12)
- [ ] T041 [P] [US3] Write `.claude/skills/compile-sources/merger.md`: the per-Course merger subagent reads `proposals/<course>.grouped.json` and the Definición of each touched existing Concept, settles near-duplicates into one slug, combines citations, and flags candidate Discrepancies only for differences in meaning, scope or assumptions ("never notation or wording"); writes only `proposals/<course>.merged.json` in the proposals shape
- [ ] T042 [US3] Add the merger dispatch to step 8 of `.claude/skills/compile-sources/SKILL.md`: one fresh-context merger subagent per Course with more than one batch; a single-batch Course uses its grouped file as merged
- [ ] T043 [US3] Add the Concept part of step 9 to `.claude/skills/compile-sources/SKILL.md`: merge across Courses; build `concepto:<slug>` items with `depends_on` their `glosario:` item; Discrepancies between Courses and against existing Definiciones as `discrepancia:<slug>:<n>` single-select items whose default Definición comes from the owner Course of the term, then the earliest Source Material, and never from an Official Reference by default; External Sources never count as Discrepancies (FR-019); removed-source claims from Concepts citing removed files as `afirmacion:<slug>:<n>` items; Official Reference candidates as `referencia:<slug>:<n>` items; for gaps the Source Material leaves, `WebSearch` with a query built only from the Concept's Spanish or English name — never Source Material or Graded Material text — and one `externa:<slug>:<hash>` Conceptos item per claim (FR-021a); then filter with `rejected-check.sh`
- [ ] T044 [US3] Add the remaining rounds of step 10 to `.claude/skills/compile-sources/SKILL.md`, in order Conceptos → Discrepancias → Referencias oficiales → Afirmaciones sin fuente (Ejemplos is added in US4), same paging rules as Glosarios; Discrepancias options: keep the current Definición and add the new one to Discrepancias "(Recomendado)", swap them, split into two Concepts, reject; Afirmaciones sin fuente options: keep it with the source struck through "(Recomendado)", back it with an Official Reference, remove the claim; drop items whose `depends_on` was rejected
- [ ] T045 [US3] Write the Concept part of `.claude/skills/compile-sources/writer.md`: the per-Course writer subagent gets `plan.json` filtered to the Course's approved items, `answers.json`, existing Concept files and `specs/001-compile-sources/contracts/vault-formats.md`; it writes `compendium/concepts/<slug>.md` with front matter `aliases` (English name), `courses`, `tags` (area, plus `deleted-source` while any cited file is removed), `dependencies`, `links`, `created`, `updated` as `YYYY-MM-DDTHH:MM-06:00`, and the Spanish body in the exact order of US3-9; every claim gets a footnote with an absolute-in-vault link without `.md` (`[[sources/<course>/<file>#page=N]]` for PDFs, the position formats of the contract otherwise); External Source content carries `⚠️ Fuente externa (no provista por el dueño): <ref>` in its footnote only; a removed source is `~~[[…]]~~ (eliminada) #deleted`; a merge into an existing Concept grows `courses`, sets `updated`, and adds exactly one dated `## Historial` bullet naming the changed file from Source History, with no change notes in footnotes (FR-022); Concept-owned images go in `compendium/assets/<concept-file-name>-<what>.png`; append `{ "key", "path" }` to `written.json` after each file
- [ ] T046 [US3] Add step 11 for Concepts to `.claude/skills/compile-sources/SKILL.md`: one fresh-context writer subagent per Course after the last round; run `concept-check.sh` on every written Concept and report any finding; extend step 12 so rejections of every section go through `rejected-append.sh` (one row per source file; `externa:` rows use the URL and `—`)
- [ ] T047 [US3] Run `tests/run.sh` and quickstart §3 step 4 (rejected Concept is skipped and counted, then proposed again after `touch`) on the scratch Course

**Checkpoint**: Approved Concepts are written, cited and checked; rejections suppress re-proposals.

---

## Phase 6: User Story 4 - Examples and Derived Examples (Priority: P4)

**Goal**: Propose, write and execute Examples, and build Derived Examples from Graded Material without reproducing it.

**Independent Test**: Approve one Concept with a new Example and one with a Derived Example from a graded file; check notebook structure, execution outputs, and that the Derived Example shares no names, values or results with the graded file (quickstart §4).

### Tests for User Story 4

- [ ] T048 [P] [US4] Write `tests/test_example_run.sh` (skipped with a notice when `uv run --no-sync --group examples python -c 'import nbconvert'` fails): a one-cell `print(1)` notebook is executed, keeps its output, has every `execution_count` `null` and no `metadata.kernelspec`, `metadata.language_info.version` or `metadata.widgets`; a notebook with `import no_such_module` exits 1, prints the error tail to stderr and leaves the target untouched (same hash)
- [ ] T049 [P] [US4] Write `tests/test_derived_check.sh`: it reports a shared identifier of 4 or more characters, a number with 3 or more significant digits, and a run of 8 or more consecutive words between a graded extract and a notebook's cells; it prints nothing and exits 0 for a clean pair

### Implementation for User Story 4

- [ ] T050 [P] [US4] Implement `scripts/example-run.sh <notebook> [<target>]` per research R11: copy into a temporary folder, run `uv run --group examples jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=600 --ExecutePreprocessor.kernel_name=python3`, strip with `jq` (every `execution_count` → `null`; delete `metadata.kernelspec`, `metadata.language_info.version`, `metadata.widgets`), move to `<target>` (default `<notebook>`) only on success; on failure exit 1 and print the last 20 lines of the error to stderr (FR-024)
- [ ] T051 [P] [US4] Implement `scripts/derived-check.sh <graded-extract.txt> <notebook>` per research R12, comparing against markdown and code cells; print every overlap and exit 1 if any
- [ ] T052 [US4] Add the Ejemplos plan items to step 9 and the Ejemplos round to step 10 of `.claude/skills/compile-sources/SKILL.md` (between Discrepancias and Referencias oficiales): each `ejemplo:<name>` item shows its notebook name, its Concepts, `nuevo` or `modificar`, any new library, and `derivado de graded/<file>` for a Derived Example; `depends_on` its Concepts so a rejected Concept drops its Examples; an updated graded file proposes a `modificar` re-check of its Derived Example; new material with a different setting, model or dataset gets a new Example, and an existing Example is modified only for a fix or a short variation and never split or renamed (US4-7, US4-8)
- [ ] T053 [US4] Write the Example part of `.claude/skills/compile-sources/writer.md`: notebook `compendium/examples/<name>.ipynb` with cells in order — a Spanish title cell with **Conceptos** (`<Nombre> (<slug>)` per line) and **Fuentes** (vault paths with page or slide), plus `Ejemplo derivado` for a Derived Example; one code cell with every import and `rng = np.random.default_rng(<seed>)` (and other library seeds); one section per idea with Spanish markdown (LaTeX allowed) and short English code; a closing **Resumen** cell with one point per Concept; data in order of preference: generated with the seed, library datasets, then small committed files "(≤ 1 MB)" in `compendium/assets/data/` with a `- <file>: <origin>` line in `README.md`; Source Material data referenced by path, never copied; non-graded Course notebooks rewritten, not copied, and listed under Fuentes; for a Derived Example keep only the tested Concept and replace every name, variable, story context, value and dataset, never reuse or paraphrase line by line a sentence of the question or solution, make final results differ, never use Graded Material data, and name the graded file only in the Concept's Historial as `Ejemplo derivado de graded/<file>`; write the draft to the cache and run `example-run.sh <draft> compendium/examples/<name>.ipynb`; add `- [[examples/<name>]]: <qué muestra>` to each Concept's `## Ejemplos`; record `{ "key", "path", "failed" }` in `written.json` (FR-023, FR-025, FR-026)
- [ ] T054 [US4] Extend step 11 of `.claude/skills/compile-sources/SKILL.md` for Examples: before the writers, `uv add --group examples <lib>` for each approved new library, then `compile-preflight.sh --examples`; after the writers, run `derived-check.sh <cache extract of the graded file> <notebook>` for each Derived Example and treat any overlap as a failure (remove the notebook, report it); list failed Examples under "Ejemplos fallidos: <name>: <last error line>"; a removed graded file keeps its Derived Example and the Concept's Historial records the removal
- [ ] T055 [US4] Run `tests/run.sh` and quickstart §4 on the scratch Course

**Checkpoint**: Approved Examples are executed and stored stripped; Derived Examples pass the distance rules.

---

## Phase 7: User Story 5 - Rebuild after a format change (Priority: P5)

**Goal**: `/compile-sources --rebuild [<course folder>]` restructures Concepts, Examples, Course Glossaries and Source Indexes to current conventions without reading Source Material or changing content.

**Independent Test**: Change a heading in the Concept template, run a rebuild on one Course, and check with `git diff` that only structure changed and every claim, citation and Historial bullet is preserved (quickstart §6).

### Tests for User Story 5

- [ ] T056 [P] [US5] Write `tests/test_rebuild_compare.sh`: a Concept with a renamed heading and reordered sections plus one new `Formato actualizado (…)` Historial bullet passes; a reworded claim, a changed footnote target, a removed Historial bullet, or a second new bullet fails; the same checks for notebook markdown cells and glossary entry text

### Implementation for User Story 5

- [ ] T057 [US5] Implement `scripts/rebuild-compare.sh <before> <after>` per research R12: extract claims (body sentences that carry a footnote reference), footnote targets and Historial bullets (Concepts), markdown cell text (notebooks) or entry text (glossaries) from both files and fail on any difference other than the one new `Formato actualizado (<convención>)` bullet; print each difference
- [ ] T058 [P] [US5] Write `.claude/skills/compile-sources/rebuild-writer.md`: the per-Course rebuild subagent gets the files to rebuild, `specs/001-compile-sources/contracts/vault-formats.md` and the convention that changed; it changes only structure (section order, heading names, formats, front matter keys) and never rewords, adds or removes a claim, citation or Historial bullet; content that fits no section stays under the closest one and is flagged; a section only Source Material could fill (for example `## Discrepancias`) is left out and listed; it sets `updated` and adds one dated `Formato actualizado (<convención>)` Historial bullet per Concept; it writes rebuilt files and `rebuild-flags.json` in the cache
- [ ] T059 [US5] Write the `## Rebuild run` path in `.claude/skills/compile-sources/SKILL.md` (contracts/command.md "Rebuild run"): `run-cache.sh new rebuild`; a named Course reported by `sources-changed.sh` → refuse with "Ejecute `/compile-sources <course>` primero"; with no Course named, skip such Courses and list them in the report; find nonconforming files with `concept-check.sh` (Concepts), a `jq` check of the contract cell structure (Examples), the contract glossary format (Course Glossaries) and the `index.md` header; show the convention that changed and file counts per Course; ask one single-select question `Reconstruir N archivos` "(Recomendado)" / `Cancelar`, and on Cancelar write nothing; dispatch one rebuild writer per Course into the cache; for each file run `rebuild-compare.sh`, keeping the original and flagging the file on failure; run rebuilt Examples through `example-run.sh` so a failure leaves the original untouched; write rebuilt glossaries through `harness:domain-modeling` without changing entry wording; run `sources-sync.sh <course> <run-time> --index-only` when the Source Index format changed, before the other rebuild writes and only after the `sources-changed.sh` check; never touch `history.md` or `rejected.md` (FR-027, FR-028, FR-029)
- [ ] T060 [US5] Run `tests/run.sh` and quickstart §6 on the scratch Course

**Checkpoint**: A rebuild preserves every claim, citation and Historial bullet.

---

## Phase 8: User Story 6 - Vault layout and run hygiene (Priority: P6)

**Goal**: Resume from a failed run, keep the vault layout and ignore rules right, and end every run with a report and no commit.

**Independent Test**: Run Compile Sources once successfully and once with a forced failure; check git status, the ignore rules, the report and the run's temporary folder (quickstart §5, §7).

### Tests for User Story 6

- [ ] T061 [P] [US6] Extend `tests/test_run_cache.sh` with `stale`: it prints fingerprinted paths whose current path, size or last change differs from `state.json`, and nothing when all match
- [ ] T062 [P] [US6] Write `tests/test_hygiene.sh` (runs in the real repository, read-only): `git check-ignore -q` matches `compendium/sources/x/graded/a.pdf`, `compendium/.obsidian/workspace.json`, `compendium/.obsidian/workspace-mobile.json`, `compendium/.obsidian/cache` and `.cache/compile-sources/x/state.json`; it does not match `compendium/.obsidian/app.json`, `compendium/sources/x/index.md`, `compendium/sources/x/lib/a.pdf`, `compendium/sources/x/env/a.md` or `compendium/sources/x/notas.log`; it matches `compendium/sources/x/graded/lib/z.pdf`; no script in `scripts/` contains `git commit`

### Implementation for User Story 6

- [ ] T063 [US6] Add `stale <dir>` to `scripts/run-cache.sh`, comparing `state.json.fingerprints` with `list_files`
- [ ] T064 [US6] Add resume to step 2 of `.claude/skills/compile-sources/SKILL.md` (FR-030a, research R10): `run-cache.sh find <mode> <changed courses…>` (after `sources-changed.sh`); when a folder is found, reuse it, run `run-cache.sh stale`, re-extract and re-read only stale files (delete their `extract/` and `proposals/` entries), reuse `answers.json` entries whose key is still in the new plan and whose `sources_fp` (recomputed with `run-cache.sh fp`) matches, ask again those that do not, skip items listed in `written.json`, and continue from `state.json.step`; on success delete the folder with `run-cache.sh done`
- [ ] T065 [US6] Complete the `## Report` section of `.claude/skills/compile-sources/SKILL.md`: build `report.md` in the cache as the run goes, in the contracts/command.md format (`## <course>`, `- Archivos modificados: N` with `concepts/<slug>.md (nuevo|actualizado|reconstruido)` and `examples/<name>.ipynb` lines, `- Ejemplos fallidos: <name>: <last error line>`, `- Rechazados: N (<keys>)`, `- Sin esquema (rangos fijos): <file>`, plus rebuild flags and skipped Courses); on any failure from step 4 on, print a partial report naming the failing step, keep the cache, and never run `sources-sync.sh` for an unfinished Course; state explicitly that the run never commits (FR-030, SC-007)
- [ ] T066 [US6] Run `tests/run.sh` and quickstart §5 and §7 on the scratch Course

**Checkpoint**: All stories work; failed runs resume; hygiene holds.

---

## Phase 9: Polish & Cross-Cutting Concerns

- [ ] T067 [P] Update `AGENTS.md` (never `CLAUDE.md`, which is a symlink): list `/compile-sources` in §2 as a user-invoked project skill at `.claude/skills/compile-sources/`, add `compendium/` (the Obsidian vault), `scripts/py/` and `pyproject.toml` to §1, and note that `tests/run.sh` now exists
- [ ] T068 [P] Add a "Compile Sources" section to `README.md` with the prerequisites from quickstart.md (`sudo apt install poppler-utils pandoc libreoffice-impress jq`, `uv sync --group compile --group examples`, `tests/run.sh`) and the two invocations
- [ ] T069 [P] Run `shellcheck scripts/*.sh tests/*.sh` when shellcheck is installed and fix every finding
- [ ] T070 Run the whole of quickstart.md once more on a fresh scratch Course `compendium/sources/demo/`, then delete the scratch Course and every `compendium/concepts/` and `compendium/examples/` file it produced; confirm `git log` shows no commit made by a run

---

## Dependencies & Execution Order

### Phase dependencies

- **Setup (Phase 1)**: none.
- **Foundational (Phase 2)**: after Setup; blocks every story.
- **US1 (Phase 3)**: after Foundational. This is the MVP.
- **US2 (Phase 4)**: after US1 (it extends the SKILL.md update path and uses `sources-diff.sh --json`).
- **US3 (Phase 5)**: after US2 (Concepts depend on the reading pipeline, the plan and the Glosarios round).
- **US4 (Phase 6)**: after US3 (Examples depend on approved Concepts and `writer.md`).
- **US5 (Phase 7)**: after US1 (`sources-changed.sh`, `sources-sync.sh --index-only`) and US3 (`concept-check.sh`); its Example handling needs US4's `example-run.sh`. `rebuild-compare.sh` (T056, T057) can start any time after Foundational.
- **US6 (Phase 8)**: T061–T063 can start after Foundational; T064–T065 after US3 (they rely on `answers.json` and `written.json`).
- **Polish (Phase 9)**: after the stories you intend to ship.

### Story completion order

```text
Setup → Foundational → US1 → US2 → US3 → US4
                         │            ├────→ US5
                         └────────────┴────→ US6
```

### Within each story

Tests before the scripts they test; Python helpers before `extract.sh`; scripts before the SKILL.md steps that call them; SKILL.md steps in step order, because they all edit the same file.

## Parallel Execution Examples

### Setup

```text
T002 .gitignore   |   T003 vault skeleton   |   T004 SKILL.md stub
```

### User Story 1

```text
T011 test_sources_changed.sh | T012 test_sources_diff.sh | T013 test_sources_sync.sh | T014 test_preflight.sh
```

### User Story 2

```text
T021 test_extract.sh | T022 test_reading_batches.sh | T023 test_candidates_group.sh | T024 test_rejected.sh
T025 xlsx_cells.py   | T026 pdf_outline.py          | T027 pptx_math.py
T031 rejected-append.sh | T032 rejected-check.sh
```

### User Story 3

```text
T039 test_concept_check.sh | T041 merger.md
```

### User Story 4

```text
T048 test_example_run.sh | T049 test_derived_check.sh
T050 example-run.sh      | T051 derived-check.sh
```

### User Story 5 and 6 (from different people or sessions)

```text
T056 test_rebuild_compare.sh | T058 rebuild-writer.md | T061 run-cache stale test | T062 test_hygiene.sh
```

## Implementation Strategy

### MVP first (User Story 1 only)

1. Phase 1 Setup, then Phase 2 Foundational.
2. Phase 3 US1: four scripts with tests and a SKILL.md that validates, diffs, preflights and syncs with an empty plan.
3. **Stop and validate**: quickstart §1 and §2. The vault now has a trustworthy Source History and Source Index for every Course.

### Incremental delivery

1. US1 → change records.
2. US2 → Course Glossaries (adds extraction, reading and the first plan round).
3. US3 → Concepts (the main content).
4. US4 → Examples.
5. US5 → rebuild, needed only once conventions change.
6. US6 → resume and hygiene hardening.

Each step leaves `tests/run.sh` green and the matching quickstart section passing.
