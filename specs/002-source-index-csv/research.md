# Research: Source Index as CSV

## R1. Implementation language for reading and writing CSV

- **Decision**: portable awk inside the existing Bash scripts.
- **Rationale**: every Compile Sources script is Bash + awk, and `read_index` runs once per Course on every run. A Python helper through `uv run` would add start-up cost and a dependency to a path that has none today. The format (R2) is narrow enough that a correct awk reader takes a few lines.
- **Alternatives considered**: Python `csv` through the `py` helper, which is robust but slower and pulls `uv` into change detection; gawk `FPAT`, which is not available in BSD awk on macOS; `mlr`, `csvkit` or `qsv`, which are not installed and would be new dependencies.

## R2. CSV dialect and query shape

- **Decision**: RFC 4180 fields with LF line endings. Header `path,extension,size,last_change`. Only the `path` field is ever quoted: it is wrapped in `"` with inner `"` doubled when it contains a comma, a double quote, or leading or trailing whitespace. Rows are sorted by path in byte order (`LC_ALL=C`), as `list_files` already does.
- **Rationale**: extension (a lowercase run without a dot), size (digits) and last change (`YYYY-MM-DDTHH:MM:SS`) can never hold a comma. They are therefore always fields `NF-2`, `NF-1` and `NF` under `awk -F,`, whatever the path holds, and an agent's query by extension or date is exact with a plain one-liner. Only a lookup by path must handle quoting, and it is rare: none of the current 23 paths would be quoted. Python's `csv`, pandas and spreadsheet tools all read LF files.
- **Alternatives considered**: TSV, which needs no quoting but is not what the owner asked for and is less common for tools; quoting every field, which is noisier, costs more tokens and breaks `$(NF-2)` comparisons; CRLF line endings, which add a byte per line and show `\r` in shell output.

## R3. Header validation

- **Decision**: the first line must equal `path,extension,size,last_change` exactly. Otherwise `read_index` prints `index.csv has an unexpected header: <file>` to stderr and exits 1. A data row with fewer than 4 fields, or a non-numeric size, also exits 1 and names the file and line.
- **Rationale**: FR-010. The writer is the only producer, so a strict header costs nothing and catches hand edits.
- **Alternatives considered**: finding columns by name as the Markdown reader did. It was only needed because Markdown tables were edited by hand during early runs, and it would make the right-anchored rule from R2 depend on column order anyway.

## R4. Migrating vaults that have `index.md`

- **Decision**:
  1. `read_index` reads `index.csv` when it exists. Otherwise it reads `index.md` with the current Markdown reader (renamed `_read_index_md`). If neither exists, it prints nothing.
  2. `write_index` in `sources-sync.sh` writes `index.csv` and then removes `index.md` if present. Both normal syncs and `--index-only` go through it.
  3. The rebuild run's nonconforming check flags a Course that has `index.md`, or an `index.csv` whose first line is not the CSV header. Its write step then calls `sources-sync.sh <course> <run-time> --index-only`, as it does today. A rebuild only processes Courses with no changed Source Material, so rewriting from the file system gives exactly the rows `index.md` held (SC-003). No Source History heading is written.
  4. `list_files` excludes both `index.csv` and `index.md` at the Course's top level, so a leftover `index.md` is never seen as Source Material.
- **Rationale**: an update run on an unconverted vault still reports only truly changed Courses (SC-004), because the fallback reads the old table. No new write happens before the owner's last plan answer. The migration reuses a path that exists and is already tested. Running it twice is a no-op: the second rebuild finds nothing nonconforming.
- **Alternatives considered**: a `--migrate` flag that converts the rows of `index.md` directly. It would duplicate `--index-only` for the one case where they differ (Source Material changed since the last sync), and that case is already refused by the rebuild and handled by a normal sync. Converting at the start of every update run was also rejected, because it would write to the vault before the plan is confirmed.

## R5. Querying from agents

- **Decision**: no new query script. The contract documents three standard one-liners: by extension (`awk -F, 'NR>1 && $(NF-2)=="pdf"'`), by path (`grep` with a fixed string, or `awk` on unquoted paths), and the full parse with Python's `csv` module for quoted paths. `--json` output of `sources-diff.sh` stays the structured interface for change data.
- **Rationale**: this follows the spec assumption. The token saving comes from returning only matching rows, which these commands already do.
- **Alternatives considered**: a `sources-index.sh <course> --ext X --path Y` helper. It is easy to add later if agents keep writing the same queries, but the spec does not require it.
