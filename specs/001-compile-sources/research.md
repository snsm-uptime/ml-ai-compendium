# Research: Compile Sources

Phase 0 for [plan.md](./plan.md). The format and tool choices come from [docs/research/source-material-extraction.md](../../docs/research/source-material-extraction.md) and the resolved tickets in `.scratch/compile-run/issues/` (local). This note records only the decisions the plan adds on top of them.

## R1. Script language

- **Decision**: Every script is a Bash entry point in `scripts/` (`set -euo pipefail`) that uses coreutils, `find`, `awk` and `jq`. Logic that needs a library (xlsx cells, PDF outline, pptx math detection) lives in small Python helpers in `scripts/py/`, run with `uv run --group compile python scripts/py/<helper>.py`.
- **Rationale**: Ticket 08 names the scripts `*.sh`, and the repo already uses Bash scripts (`scripts/memory-*.sh`). `jq` is installed. The helpers stay small and are only called through their Bash entry point.
- **Alternatives considered**: All Python (one CLI with subcommands) would break the agreed script names and add a package. Pure Bash cannot read xlsx or the PDF outline.
- **Note**: `.gitignore` ignores `lib/`, so the helper folder is `scripts/py/`, not `scripts/lib/`.

## R2. Python environment and tool installs

- **Decision**: One root `uv` project with `pyproject.toml` (no package, `requires-python = ">=3.12,<3.13"`), `.python-version` set to `3.12`, and a committed `uv.lock`. It has two dependency groups:
  - `compile`: `markitdown[pptx]`, `openpyxl`, `pypdf`.
  - `examples`: `jupyter`, `nbconvert`, `ipykernel`, `numpy`, `matplotlib`. Examples add more with `uv add --group examples <lib>`.
- System tools come from apt: `poppler-utils` (pdftotext, pdftoppm, pdfinfo), `pandoc` (3.1.3 is enough because pandoc only reads docx here) and `libreoffice-impress` (only for `.ppt` files and for pptx slides with math).
- **Rationale**: FR-005 forbids global Python installs. Dependency groups lock the tools in `uv.lock`, so runs are repeatable. `uvx` would download tools outside the lock.
- **Alternatives considered**: `uvx --from markitdown` (not locked, not the project environment). The pandoc 3.14 GitHub binary (only needed for pptx and xlsx, which use markitdown and openpyxl here).

## R3. Preflight: which tools each format needs

| Changed extension | Checks | Install command printed when missing |
|---|---|---|
| `pdf` | `pdftotext`, `pdfinfo`, `pdftoppm`; `compile` group (pypdf) | `sudo apt install poppler-utils`; `uv sync --group compile` |
| `docx` | `pandoc` | `sudo apt install pandoc` |
| `xlsx` | `compile` group (openpyxl) | `uv sync --group compile` |
| `pptx` | `compile` group (markitdown); `soffice` only if a slide has math (decided by `extract.sh`, see R5) | `uv sync --group compile`; `sudo apt install libreoffice-impress` |
| `ppt` | `soffice`, plus the poppler tools | `sudo apt install libreoffice-impress poppler-utils` |
| `ipynb`, `py`, `md`, `txt`, `png`, `jpg`, `jpeg` | `jq` (ipynb only) | `sudo apt install jq` |
| any approved Example | `examples` group | `uv sync --group examples` |

A group counts as present when `uv run --no-sync --group <g> python -c 'import <module>'` succeeds. Preflight only checks, prints and exits with code 3. It never installs anything.

## R4. Last change time and rename matching

- **Decision**: Last change is the file's mtime in whole seconds, printed with `TZ=America/Costa_Rica` as `YYYY-MM-DDTHH:MM:SS` (`find -printf '%TY-%Tm-%TdT%TH:%TM:%.2TS'` cut to whole seconds, or `stat -c %Y` then `date -d @`). Run times use the same zone with minute precision and the `-06:00` offset.
- **Rationale**: The spec asks for local file time and Costa Rica is the owner's zone. Pinning `TZ` gives the same result on any machine. Whole seconds match `ls --time-style` and the index format.
- **Rename rule**: group vanished and new files by the key `(size, last change)`. A key with exactly one vanished file and exactly one new file is a rename. Every other file is removed or added. A path is never matched to itself, so a file that stays in place and changes size or time is "updated".

## R5. Extraction output and positions

- **Decision**: `extract.sh <file> <out-dir>` writes `<out-dir>/<rel-path>.txt` with position markers on their own lines, plus `<rel-path>.meta.json` (format, unit count, outline, pages or slides to view, token estimate):
  - pdf: `pdftotext -layout` once, split on `\f` → `<<page N>>`. Pages flagged `view` when the text layer is under 200 characters (scanned) or more than 3% of the characters are math glyphs (Greek letters, `∑∫∂√≤≥∈∀∃→`, `^_` sequences).
  - docx: `pandoc -f docx -t markdown --extract-media=<out-dir>/media` (OMML becomes `$…$`). Positions are the headings.
  - xlsx: `scripts/py/xlsx_cells.py` prints `<<sheet S>>` then `S!A1 = value` with `⟨formula⟩` when the cell has one.
  - pptx: markitdown keeps `<!-- Slide number: N -->`, which is rewritten to `<<slide N>>`. `scripts/py/pptx_math.py` lists slides whose XML holds `m:oMath`. Those slides are converted with `soffice` to PDF and flagged `view`.
  - ppt: `soffice --headless -env:UserInstallation=file://<cache>/lo-profile --convert-to pdf`, then handled as a PDF (page = slide).
  - ipynb: `jq` writes `<<cell N>>` (1-based) blocks with the source and text outputs. The model reads image outputs with `Read`.
  - py, md, txt: copied with `<<line N>>` markers every 50 lines. Files that are not UTF-8 are converted with `iconv -f latin1`.
  - images: no text. The image is listed as `view`.
- **Rationale**: A single marker syntax (`<<unit N>>`) gives readers one way to cite, and the citation formats in FR-021 map onto it (`#page=N`, slide, `Sheet!A1`, heading, cell). Pages marked `view` meet the spec's rule that math-heavy pages are read as pages.
- **Open point carried from research**: pptx equations. The `m:oMath` check sends those slides to page view, so no math is silently lost.

## R6. Reading batches (deterministic)

- **Decision**: `reading-batches.sh <course> <cache>` reads the `.meta.json` files and writes `batches.json`:
  - Token estimate = characters ÷ 4, plus 3,000 per `view` page or slide or image.
  - A file of at most 60k tokens is "small". Small files of a Course are packed in path order into batches of at most 60k.
  - A larger file is split by its outline: PDF bookmarks (pypdf `outline`, top level first, then deeper levels), docx and md headings (`#`, then `##`), pptx slide titles. A section that is still over 60k is split one level deeper, and then into fixed ranges of at most 20 pages or slides. A file with no outline gets fixed 20-unit ranges and `"no_outline": true`, which the report shows.
  - An updated large file is always split and read in full.
- **Rationale**: Batching is a predictable step, so it is a script (spec overview) that can be tested with fixture `.meta.json` files.

## R7. Agents and dispatch

- **Decision**: The skill is `.claude/skills/compile-sources/SKILL.md` with `disable-model-invocation: true`. The reader, merger and writer prompts are files in the same folder (`reader.md`, `merger.md`, `writer.md`, `rebuild-writer.md`). The main session sends each one to a general-purpose subagent that starts with a fresh context, and passes paths only. Subagents write only inside the run cache, except writers, which write only the approved `concepts/`, `examples/` and `assets/` files of their Course.
- **Rationale**: Keeping the prompts next to the skill keeps the feature in one folder and adds no global agent names. Passing paths keeps the main session's context small.
- **Alternatives considered**: `.claude/agents/*.md` definitions would allow tool lists, but the Write tool cannot be limited by path anyway.

## R8. Plan questions

- **Decision**: The main session builds `plan.json` (see [contracts/run-cache.md](./contracts/run-cache.md)). It turns each section into AskUserQuestion calls of up to 4 questions with up to 4 multiSelect options each. Headers look like `Nuevos 1/3`. Single-select questions are used for clashes, owner ties, Discrepancies, unsourced claims and the rebuild confirm. Each answer is written to `answers.json` as soon as it arrives, so a failed run can resume.
- An option not selected in a multiSelect question counts as a rejection. Rejections are written to `rejected.md` only after the last round, together with the other writes, so nothing is written before the last answer (FR-017).

## R9. Rejection records

- **Decision**: `compendium/sources/<course>/rejected.md` starts with `# Rechazados: <course>` and holds one table with the columns `Fecha | Elemento | Fuente | Última modificación`. An item key is `<kind>:<id>`, where kind is `glosario`, `clash`, `dueno` (owner tie; never rejected, kept only in `answers.json`), `concepto`, `externa`, `discrepancia`, `ejemplo`, `referencia` or `afirmacion`. Keys are ASCII: `<kind>:<course>:<slug>` for `glosario` and `clash`; `dueno:<slug>`; `<kind>:<slug>[:<n|hash>]` otherwise. An item proposed from several files gets one row per file.
- `rejected-check.sh <course>` prints the keys still suppressed: those whose every row names a file that still exists with the same last change as in its row. If any file changed or was removed, the item may be proposed again.
- An External Source claim has no Source Material, so its row records the URL and `—`, and it stays suppressed until the owner deletes the row.
- **Rationale**: The check compares with the file system, not with the diff, so it gives the same answer before and after sync and during a resume.

## R10. Run cache and resume

- **Decision**: `.cache/compile-sources/<YYYY-MM-DDTHHMM>/` (already ignored by the `.cache` rule) holds `state.json`, `extract/`, `batches.json`, `proposals/`, `plan.json`, `answers.json`, `written.json` and `report.md`. `state.json` records the mode, the Courses, the step reached (`diff`, `preflight`, `extract`, `read`, `merge`, `plan`, `write`, `glossary`, `sync`, `done`) and a fingerprint (path, size, last change) for each Source Material file used.
- On start, `run-cache.sh find <mode> <courses…>` returns the newest kept folder with the same mode and the same set of Courses. The run then reuses:
  - extractions and proposals whose fingerprints still match (files that changed are extracted and read again);
  - answers whose item key is still in the new plan and whose source fingerprints match;
  - entries in `written.json`, which are skipped.
- On success the folder is deleted. Any failure leaves it in place.
- **Rationale**: FR-030a and SC-008. Fingerprints use the Source Index fields, so this check and change detection agree.

## R11. Example execution

- **Decision**: `example-run.sh <notebook> [<target>]` copies the notebook to the cache and runs `uv run --group examples jupyter nbconvert --to notebook --execute --inplace --ExecutePreprocessor.timeout=600 --ExecutePreprocessor.kernel_name=python3` on the copy. It then strips the copy with `jq`: every `execution_count` becomes `null`, and `metadata.kernelspec`, `metadata.language_info.version` and `metadata.widgets` are deleted. Only on success does it move the copy to `<target>` (by default the original path). On failure it exits with code 1 and leaves the target untouched.
- **Rationale**: This covers FR-024 and US5-6 (a rebuild keeps the original when the run fails) with one rule.

## R12. Deterministic checkers

These checks are not required by the spec. They turn SC-002, SC-005 and SC-006 into tests:

- `concept-check.sh <concept.md>`: checks the front matter keys, the section order, that each footnote links to an existing vault file or is marked `(eliminada)` or External Source, and the time formats.
- `rebuild-compare.sh <before> <after>`: extracts claims (body sentences that carry a footnote reference), footnote targets and Historial bullets from both versions and fails on any difference other than the new `Formato actualizado` bullet.
- `derived-check.sh <graded-extract.txt> <notebook>`: fails if the notebook shares an identifier of 4 or more characters, a number with 3 or more significant digits, or a run of 8 or more consecutive words with the graded text.

## R13. Shell tests

- **Decision**: `tests/run.sh` runs each `tests/test_*.sh` file. A test file defines `test_*` functions, which run on fixture Courses built in a `mktemp -d` vault (files are created with `truncate` and `touch -d`, so sizes and times are exact). There are no dependencies beyond Bash, coreutils and jq. Agent behaviour (drafting, merging, questions) is checked with the scenarios in [quickstart.md](./quickstart.md).
- **Rationale**: AGENTS.md names `tests/run.sh` as the test convention. bats is not installed.

## R14. Constitution

`.specify/memory/constitution.md` is still the unfilled template, so it has no principles to check against. The plan uses the rules in AGENTS.md and the spec's own hard constraints as its gates (see plan.md). Running `/speckit-constitution` later would make this gate real.
