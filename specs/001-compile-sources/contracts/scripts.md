# Contract: deterministic scripts

All scripts live in `scripts/`, run from the repository root, and take Course arguments as a Course folder name or as a path to `compendium/sources/<course>`. Each script writes its result to stdout and its errors to stderr. None of them commits.

Exit codes for all scripts: `0` ok · `1` operation failed · `2` bad argument (path that is not a Course, unknown flag) · `3` missing tool (preflight only).

The vault root defaults to `compendium/` and can be overridden with `COMPENDIUM_DIR`, which the tests use. Every time is computed with `TZ=America/Costa_Rica`.

## `sources-changed.sh [<course>]`

- Prints the name of each changed Course, one per line, sorted. Prints nothing when no Course changed.
- With `<course>`, checks only that Course. An invalid path exits with code 2.
- Reads each Source Index from `index.csv`, or from the legacy `index.md` while a Course is unconverted.
- Writes nothing.

## `sources-diff.sh <course>`

- Reads the Source Index from `index.csv`, or from the legacy `index.md` while the Course is unconverted.

- Prints the Changes in Source History bullet format, in the order removed, renamed, updated, added:

  ```text
  - removed `old/notes.pdf`
  - renamed `hw1.pdf` → `graded/hw1.pdf`
  - updated `slides/02.pptx`
  - added `slides/03.pptx`
  ```

- `--json` prints `[{ "kind": "added|updated|renamed|removed", "path": "…", "from": "…" (renamed only), "extension": "…", "size": N, "last_change": "…" }]` instead.
- Writes nothing.

## `sources-sync.sh <course> <run-time>`

- `<run-time>` is `YYYY-MM-DDTHH:MM-06:00`.
- When the diff is empty, it touches nothing and exits with 0.
- Otherwise it creates `history.md` with `# Source History: <course>` if the file is missing, appends a blank line, `## <run-time>` and the diff bullets, then rewrites `index.csv` and removes a legacy `index.md`.
- `--index-only` always rewrites `index.csv` from the file system, even when the diff is empty, removes a legacy `index.md`, and never touches history. An `index.csv` whose content would not change is left as it is. A rebuild uses it when the Source Index format changed.

## `compile-preflight.sh <course>…` / `compile-preflight.sh --examples`

- Gathers the extensions of the added, updated and renamed files of the given Courses and checks only the tools that those extensions need (research R3). `--examples` checks the `examples` group.
- If anything is missing, it prints one block per missing tool (`missing: <tool> (needed for .<ext>)` followed by the install command) and exits with code 3.

## `extract.sh <file> <out-dir> [--course-root <dir>]`

- Writes `<out-dir>/<rel>.txt` with the position markers `<<page N>>`, `<<slide N>>`, `<<sheet S>>`, `<<cell N>>` or `<<line N>>`, and writes `<out-dir>/<rel>.meta.json` (see [run-cache.md](./run-cache.md#extract)).
- Pages or slides to view as images are rendered to `<out-dir>/<rel>.view/<N>.png` with `pdftoppm -r 150`.
- Exits with code 1 on an unsupported extension or a tool failure.

## `reading-batches.sh <course> <cache-dir>`

- Reads `<cache-dir>/extract/<course>/**/*.meta.json` and writes `<cache-dir>/batches/<course>.json` (see [run-cache.md](./run-cache.md#batches)) with the rules in research R6. Prints the number of batches.

## `candidates-group.sh <cache-dir> <course>`

- Groups the candidates from `<cache-dir>/proposals/<course>/*.json` by slug, then by English name (case-insensitive, accents removed). Writes `<cache-dir>/proposals/<course>.grouped.json` with one entry per group and every candidate kept. The merger subagent reads this file.

## `rejected-check.sh <course>`

- Prints, one per line, the item keys that are still suppressed (research R9). `--json` prints `{ "<key>": [{ "source": "…", "last_change": "…" }] }`.

## `rejected-append.sh <course> <run-time> <key> <label> <source> <last-change>`

- Creates `rejected.md` with its title and table header if the file is missing, then appends one row. Used only after the last plan round.

## `example-run.sh <notebook> [<target>]`

- Runs a copy of `<notebook>`, strips it, and on success moves it to `<target>` (by default `<notebook>`). See research R11.
- On failure it exits with code 1, prints the last 20 lines of the error to stderr, and leaves `<target>` untouched.

## `run-cache.sh`

- `run-cache.sh new <mode> <run-time> <course>…` creates the folder and `state.json`, and prints the folder path.
- `run-cache.sh find <mode> <course>…` prints the newest kept folder with the same mode and the same set of Courses, or nothing.
- `run-cache.sh step <dir> <step>` records the step reached.
- `run-cache.sh stale <dir>` prints the fingerprinted paths whose current path, size or last change differs.
- `run-cache.sh done <dir>` deletes the folder.
- `run-cache.sh fp <course>/<path>…` prints a sha256 of the sorted `path<TAB>size<TAB>last_change` lines of the given Source Material files (a missing file counts as `path<TAB>-<TAB>-`). It is used for `sources_fp` in `answers.json`.

## Checkers

- `concept-check.sh <concept.md>…` checks front matter keys, section order, time formats, and that every footnote links to an existing vault file or is marked `(eliminada)` or carries the External Source disclaimer. Prints one `file:line: problem` per finding and exits with 1 if there is any.
- `rebuild-compare.sh <before> <after>` checks that claims, footnote targets and Historial bullets are identical, apart from one new `Formato actualizado (…)` bullet. Works on Concepts, notebooks (markdown cells) and glossaries (entry text).
- `derived-check.sh <graded-extract.txt> <notebook>` applies the distance rules in research R12. Prints every overlap found.

## Tests

`tests/run.sh [<test-file>…]` runs every `tests/test_*.sh`. It prints `ok`/`FAIL` per test function and exits with 1 if any test fails.
