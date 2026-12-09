# Feature Specification: Source Index as CSV

**Feature Branch**: `002-source-index-csv`

**Created**: 2026-12-09

**Status**: Draft

**Input**: User description: "all index.md files on the compendium must be csv files. this makes them easy to query by a command to improve the token count"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Query a Source Index without reading it whole (Priority: P1)

An agent working on the compendium (during Compile Sources, or while answering a question) needs one fact from a Course's Source Index, such as the last-change date of one file or every file of one extension. Today the Source Index is a Markdown table, so the agent reads the whole file, table decoration included, into its context. With the Source Index stored as CSV, the agent runs one standard command-line query and receives only the matching rows.

**Why this priority**: This is the reason for the feature: fewer tokens spent each time a Source Index is consulted.

**Independent Test**: For any Course, select the rows of one extension, and the row of one path, with a single standard command-line query, and check the result matches the Course's Source Material on disk.

**Acceptance Scenarios**:

1. **Given** a Course with a Source Index, **When** an agent asks for the rows whose extension is `pdf`, **Then** one standard command-line query returns exactly those rows and nothing else from the file.
2. **Given** a Course with a Source Index, **When** an agent asks for one path's size and last change, **Then** one query returns that single row.
3. **Given** a Source Material path that contains a comma, a quote or spaces, **When** the Source Index is read by a standard CSV reader, **Then** the path comes back exactly as on disk and the row still has four fields.

---

### User Story 2 - Compile Sources keeps the CSV Source Index current (Priority: P1)

The owner runs Compile Sources. Change detection compares each Course's Source Material with its Source Index, and the final sync step rewrites the Source Index. Both work with the CSV Source Index exactly as they did with the Markdown one: the same Courses are reported as changed, the same Source History entries are written.

**Why this priority**: Without it the vault breaks: every run would see every Course as changed, or fail to read its Source Index.

**Independent Test**: On a vault where every Course is up to date, change detection reports no changed Course; after adding one file to a Course, it reports only that Course, and after sync the file appears in that Course's CSV Source Index.

**Acceptance Scenarios**:

1. **Given** a vault whose Source Indexes are CSV and match the Source Material, **When** change detection runs, **Then** no Course is reported as changed.
2. **Given** a file added, updated, renamed or removed in one Course, **When** Compile Sources syncs that Course, **Then** its CSV Source Index lists the current Source Material and its Source History records the change, as before.
3. **Given** a Course folder, **When** its Source Material is listed, **Then** the Source Index file itself is never listed as Source Material.

---

### User Story 3 - Existing vaults move to the CSV Source Index (Priority: P2)

The owner's vault already holds three Markdown Source Indexes. After this feature, a Compile Sources `--rebuild` (or the first run that detects the old format) replaces each `index.md` with its CSV Source Index, with the same rows, without reading any Source Material and without writing a Source History entry.

**Why this priority**: Needed once per vault; the format itself (Stories 1 and 2) delivers the value.

**Independent Test**: Take the current vault, run the migration, and check that each Course has a CSV Source Index with the same rows its `index.md` had, no `index.md` remains, and Source History is unchanged.

**Acceptance Scenarios**:

1. **Given** a Course with a Markdown `index.md`, **When** the migration runs, **Then** the Course has a CSV Source Index with identical path, extension, size and last-change values, and `index.md` is gone.
2. **Given** a migrated Course, **When** the migration runs again, **Then** nothing changes.
3. **Given** the migration, **When** it finishes, **Then** no Course's Source History has a new entry.

---

### Edge Cases

- A Course with no Source Material yet: its Source Index holds only the header row.
- A Course with no Source Index at all (first run): change detection treats every file as added, as today.
- A Source Material file whose path contains commas, double quotes, spaces or non-ASCII characters (for example accented Spanish names) must round-trip unchanged.
- A Source Material file named `index.csv` (or `index.md`) inside a subfolder of the Course is Source Material; only the file at the Course folder's top level is the Source Index.
- A Source Index whose header row is missing or wrong is reported as an error naming the file, never read as data.
- Both `index.md` and the CSV Source Index present in one Course (interrupted migration): the CSV one is authoritative and `index.md` is removed by the migration.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: Each Course's Source Index MUST be stored as a CSV file named `index.csv` at the top of the Course folder (`compendium/sources/<course>/index.csv`), and the vault MUST contain no `index.md` Source Index once migrated.
- **FR-002**: The Source Index MUST have exactly one header row naming four columns, path, extension, size and last change, followed by one row per Source Material file, sorted by path.
- **FR-003**: The Source Index MUST hold only data: no title, blank lines, comments or table decoration.
- **FR-004**: Fields MUST follow standard CSV quoting, so that any path, including one with commas, double quotes or spaces, is read back exactly by any standard CSV reader.
- **FR-005**: Each row's values MUST be the same as the Markdown Source Index held: relative path, extension, size in bytes, and last-change date in the same date format.
- **FR-006**: The Source Index MUST be queryable by path and by extension with a single standard command-line command, without loading the rest of the file into the agent's context.
- **FR-007**: Change detection, change listing and sync in Compile Sources MUST read and write the CSV Source Index and produce the same results they produced from the equivalent Markdown Source Index.
- **FR-008**: The Source Index file MUST never be listed as Source Material of its Course.
- **FR-009**: A Compile Sources `--rebuild` MUST convert a Course's Markdown `index.md` to `index.csv` with the same rows, remove `index.md`, and leave Source History untouched; running it again MUST change nothing. Any sync of a Course that still has `index.md` MUST also leave only `index.csv`. Until a Course is converted, change detection MUST keep reading its `index.md`, so an unconverted Course is not reported as changed.
- **FR-010**: A Source Index with a missing or unexpected header row MUST stop the run with an error naming the file.
- **FR-011**: The documentation that describes the vault's formats and the Compile Sources skill MUST describe the CSV Source Index and no longer describe `index.md`.
- **FR-012**: The repository's tests MUST cover reading, writing, quoting round-trip and migration of the CSV Source Index.

### Key Entities

- **Source Index**: The current listing of one Course's Source Material; one row per file with its path, extension, size and last-change date. Now stored as CSV.
- **Source Material**: The files the Source Index lists; unchanged by this feature.
- **Source History**: The dated log of changes to a Course's Source Material; its format is unchanged, and it is not rewritten by the migration.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Answering "which files of extension X does Course Y have" or "when did file Z last change" sends at most the matching rows plus the header into the agent's context, instead of the whole Source Index.
- **SC-002**: For the current vault, the Source Index files are at least 20% smaller in total than their Markdown versions (measured on the current vault: 2,067 → about 1,620 bytes).
- **SC-003**: After migration, 100% of the rows of each former `index.md` are present, with identical values, in the Course's `index.csv`.
- **SC-004**: On an up-to-date vault, Compile Sources reports zero changed Courses both before and after migration.
- **SC-005**: All existing repository tests, updated for the new file, pass.

## Assumptions

- "All index.md files on the compendium" means the Source Indexes under `compendium/sources/<course>/`, the only `index.md` files in the vault. Source History (`history.md`), Course Glossaries, Concepts and QNAs stay Markdown.
- Queries use standard command-line tools already available to agents; no new query command is required by this feature.
- The owner does not need the Source Index rendered as a table inside Obsidian; Obsidian may show the CSV as plain text or not at all.
- The column order and value formats of the Markdown Source Index are kept, so only the container changes.
- The existing format-change check in Compile Sources `--rebuild` is the migration path; no separate migration tool is needed.
- The Compile Sources skill names `specs/001-compile-sources/contracts/` as the live format reference, so its `vault-formats.md` and `scripts.md` are updated; the rest of `specs/001-compile-sources/` (spec, plan, tasks) is history and is not edited.
