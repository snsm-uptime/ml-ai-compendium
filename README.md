# ML & AI Compendium

An Obsidian vault (`compendium/`) of ML and AI Concepts and Examples, compiled from the Source Material of a master's degree, plus the agent toolkit that maintains it (see `AGENTS.md`).

## Compile Sources

`/compile-sources` brings the vault up to date with the Source Material that changed in a Course. It runs in a Claude Code session in this repository; the owner approves every glossary term, Concept and Example before anything is written, and the run never commits.

Prerequisites:

```bash
sudo apt install poppler-utils pandoc libreoffice-impress jq
uv sync --group compile --group examples
tests/run.sh                      # all script tests pass
```

Usage:

```text
/compile-sources [<course folder>]            # update changed Courses (all, or one)
/compile-sources --rebuild [<course folder>]  # restructure content to current conventions
```

`<course folder>` is `<course>` or `compendium/sources/<course>`. Put each Course's files in `compendium/sources/<course>/`, with evaluated work under `graded/` (git-ignored). The design is in `specs/001-compile-sources/`.
