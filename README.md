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

## Agent configuration

`.agents/` is the single source of the project's agent configuration; other providers are synced to it.

| Path | Holds | Used by |
| --- | --- | --- |
| `.agents/skills/<name>/` | Project skills (`compile-sources`, `ask-compendium`, Spec Kit's `speckit-*`) | Antigravity directly; Claude Code through links |
| `.agents/hooks/` | Hook scripts (the git guard) | Both, registered per provider |
| `.agents/hooks.json` | Antigravity hook registration | Antigravity |
| `.claude/skills/<name>` | Relative symlinks to `.agents/skills/<name>`, never real folders | Claude Code |
| `.claude/settings.json` | Claude Code hook registration, pointing at `.agents/hooks/` | Claude Code |

Edit skills and hooks only under `.agents/`. Each provider's settings file stays in its own folder because the formats differ. Spec Kit runs the `agy` integration, so it writes `speckit-*` into `.agents/skills/`; do not install its `claude` integration, which would write through the links.

After adding, removing or renaming a skill:

```bash
scripts/sync-agents.sh            # link new skills into .claude/skills, drop dangling links
git add -A && git add -f .claude/skills   # -f: a global gitignore may ignore .claude/
scripts/sync-agents.sh --check    # exits 1 when out of sync (also run by tests/run.sh)
```
