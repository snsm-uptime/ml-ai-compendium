# Implementation Plan: Compile Sources

**Branch**: `001-compile-sources` | **Date**: 2026-12-08 | **Spec**: [spec.md](./spec.md)

**Input**: Feature specification from `specs/001-compile-sources/spec.md`

**Context**: [Compendium](../../GLOSSARY-MAP.md) ([docs/GLOSSARY.md](../../docs/GLOSSARY.md))

## Summary

Compile Sources is an owner-only project skill, `/compile-sources [--rebuild] [<course folder>]`. It brings each changed Course of the `compendium/` vault up to date: Source History, Source Index, Course Glossary, and the Concepts and Examples the owner approves. It can also restructure existing content to current conventions (rebuild).

The approach splits the work in two:

- **Deterministic Bash scripts** in `scripts/` handle every predictable step: change detection, diff, sync, preflight, extraction, batching, candidate grouping, rejection checks, Example execution, run-cache bookkeeping and the format checkers. Small Python helpers run through `uv`. Each script is tested by `tests/run.sh`.
- **Agent steps** run inside the skill. Parallel reader subagents per batch, one merger subagent per Course and one writer subagent per Course work from prompt files kept next to the skill. The main session merges across Courses, runs the AskUserQuestion rounds, and writes glossaries through domain-modeling.

Sync always runs last, and a run never commits. A failed run keeps `.cache/compile-sources/<run>/` and the next run resumes from it.

## Technical Context

**Language/Version**: Bash 5 (scripts, tests). Python 3.12 (helpers and Examples) through a root `uv` project.

**Primary Dependencies**:

- System: coreutils, findutils, `jq`, `uv`, `poppler-utils`, `pandoc` (apt 3.1.3, docx only), `libreoffice-impress` (`.ppt` files and pptx slides with math).
- `uv` group `compile`: `markitdown[pptx]`, `openpyxl`, `pypdf`.
- `uv` group `examples`: `jupyter`, `nbconvert`, `ipykernel`, `numpy`, `matplotlib`, plus libraries added per Example.
- Claude Code: `Read` (pages, images, notebooks), `Agent` (fresh-context subagents), `AskUserQuestion`, `WebSearch` (External Sources only), and the `harness:domain-modeling` skill.

**Storage**: Files only: the Markdown and ipynb files in `compendium/`, `GLOSSARY-MAP.md`, and JSON in the git-ignored `.cache/compile-sources/<run>/`.

**Testing**: `tests/run.sh`, plain Bash test functions on fixture vaults in `mktemp -d` (sizes and times set with `truncate`/`touch -d`). Agent behaviour is checked with the scenarios in [quickstart.md](./quickstart.md) and the checkers `concept-check.sh`, `rebuild-compare.sh` and `derived-check.sh`.

**Target Platform**: Ubuntu 24.04 on WSL2 (owner's machine), run from a Claude Code session in this repository.

**Project Type**: An agent skill plus a CLI script toolkit inside a content repository (Obsidian vault).

**Performance Goals**: Reading batches of about 60k tokens run in parallel. A PDF page is read as an image only when it is flagged (scanned or math-heavy). An unchanged run finishes in seconds, after `sources-changed.sh` alone.

**Constraints**:

- The owner must be present. Nothing is written before the last plan answer.
- No commits and no global Python installs.
- Graded Material text never leaves its reader batch, and web queries use Concept names only.
- Times are in `America/Costa_Rica`.

**Scale/Scope**: About 10–20 Courses over the master's degree, each with tens of files (PDF books of 200+ pages included). The vault will grow to hundreds of Concepts and tens of Examples.

All Technical Context items are resolved. See [research.md](./research.md) (R1–R14).

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

`.specify/memory/constitution.md` is still the unfilled template and has no ratified principles (research R14). The gates below come from `AGENTS.md` and the spec's hard constraints.

| Gate | Source | Pre-design | Post-design |
|---|---|---|---|
| Spec Kit files are changed only through the preset; nothing under `.claude/skills/speckit-*` or `.specify/templates/` is edited | AGENTS.md §1, §6 | Pass | Pass: the new skill is `.claude/skills/compile-sources/`, which is not Spec Kit's |
| Glossaries and `GLOSSARY-MAP.md` are written only through domain-modeling | AGENTS.md §4, FR-011 | Pass | Pass: step 12 in [contracts/command.md](./contracts/command.md) |
| Canonical terms are used and `_Avoid_` terms are not (e.g. "Compile Sources", never "compile run") | AGENTS.md §4 | Pass | Pass |
| Subagents start with a fresh context | AGENTS.md §2 | Pass | Pass: research R7 |
| No publishing, push or commit by the run | AGENTS.md §7, FR-030 | Pass | Pass |
| Every predictable step is a deterministic, separately testable script | Spec overview | Pass | Pass: [contracts/scripts.md](./contracts/scripts.md) |
| Python tools stay in the project environment | FR-005 | Pass | Pass: research R2 |

No violations, so Complexity Tracking is empty.

## Project Structure

### Documentation (this feature)

```text
specs/001-compile-sources/
├── plan.md              # This file
├── research.md          # Phase 0
├── data-model.md        # Phase 1
├── quickstart.md        # Phase 1
├── contracts/
│   ├── command.md       # /compile-sources steps, subagent I/O, report
│   ├── scripts.md       # every script's CLI, output and exit codes
│   ├── vault-formats.md # index, history, rejected, glossary, Concept, Example, ignore rules
│   └── run-cache.md     # state, extract, batches, proposals, plan, answers, written
├── checklists/
└── tasks.md             # Phase 2 (/speckit-tasks)
```

### Source Code (repository root)

```text
.claude/skills/compile-sources/
├── SKILL.md             # disable-model-invocation: true; orchestrates update and rebuild
├── reader.md            # reader subagent prompt (one batch → proposal JSON)
├── merger.md            # per-Course merger prompt (near-duplicates, Discrepancies)
├── writer.md            # per-Course writer prompt (Concepts, assets, Examples)
└── rebuild-writer.md    # per-Course rebuild prompt (structure only)

scripts/
├── sources-changed.sh
├── sources-diff.sh
├── sources-sync.sh
├── compile-preflight.sh
├── extract.sh
├── reading-batches.sh
├── candidates-group.sh
├── rejected-check.sh
├── rejected-append.sh
├── example-run.sh
├── run-cache.sh
├── concept-check.sh
├── rebuild-compare.sh
├── derived-check.sh
├── compile-common.sh    # shared: course validation, TZ, file listing, exclusions
└── py/
    ├── xlsx_cells.py
    ├── pdf_outline.py
    └── pptx_math.py

tests/
├── run.sh
├── helpers.sh           # fixture vault builder, assertions
└── test_<script>.sh     # one file per script

pyproject.toml, uv.lock, .python-version     # root uv project (groups: compile, examples)
.gitignore                                   # + graded/, .obsidian workspace and cache

compendium/                                  # Obsidian vault (content, written by runs)
├── .obsidian/
├── concepts/
├── examples/
├── assets/ (data/README.md)
└── sources/<course>/{GLOSSARY,history,index,rejected}.md, graded/
```

**Structure Decision**: This is a single project with no application package. The scripts sit in the existing `scripts/` folder next to `memory-*.sh`. The skill and its subagent prompts sit together in the project skill folder. The tests follow the `tests/run.sh` convention from AGENTS.md. The Python helpers go in `scripts/py/` because `.gitignore` ignores `lib/`.

## Phase order for tasks

1. **Foundation**: the `uv` project, `.gitignore` additions, `compile-common.sh`, and the `tests/run.sh` harness.
2. **P1**: `sources-changed`, `sources-diff`, `sources-sync`, `compile-preflight` and their tests, plus a SKILL.md skeleton that handles validation, the diff, preflight and sync with an empty plan. This alone delivers US1.
3. **P2/P3**: `extract`, `reading-batches`, `candidates-group`, `rejected-check`/`append`, `run-cache`, `concept-check`, the reader and merger prompts, the plan rounds and the writer prompt for Concepts.
4. **P4**: `example-run`, `derived-check`, and the Example part of the writer prompt.
5. **P5**: `rebuild-compare` and `rebuild-writer.md`, plus the rebuild path in SKILL.md.
6. **P6**: resume, end-to-end hygiene checks, and the quickstart run.

## Complexity Tracking

No Constitution Check violations.
