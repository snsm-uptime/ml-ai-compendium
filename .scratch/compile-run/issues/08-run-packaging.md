# Run packaging

Type: grilling
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 02, 03

## Question

How is the compile run packaged: a project skill and slash command (name?), which steps are shell scripts (sources-changed.sh, index and history updates) and which are agent steps, and whether each changed Course runs in its own subagent?

## Answer

- **Skill**: project skill `.claude/skills/compile-sources/SKILL.md`, called as `/compile-sources [<course folder>]` and only by the owner (`disable-model-invocation: true`). The optional argument is the path to one Course folder inside `compendium/sources/`; any other path is rejected with an error. With no argument the skill runs on every changed Course. Glossary term: **Compile Sources** (_Avoid_: compile run).
- **Scripts** handle every predictable step, in `scripts/`:
  - `sources-changed.sh [course]`
  - `sources-diff.sh <course>`: prints added, updated, renamed and removed files in the Source History bullet format; writes nothing.
  - `sources-sync.sh <course> <run-time>`: writes `index.md` and the new Source History heading.
  - `extract.sh <file>`: runs the right tool for each format (per [Source Material extraction](02-source-material-extraction.md)) and writes text with page, slide or cell positions.
  - `example-run.sh <notebook>`: runs it with nbconvert, strips counts and metadata, and exits non-zero on failure.
  - `rejected-check.sh <course>`: lists items in `rejected.md` whose Source Material is in the diff, so they can be proposed again.
  - `compile-preflight.sh`: checks only the tools that the changed formats need, stops and prints install commands for anything missing. Python tools come through `uv`, never global installs.
  The agent never writes `index.md` or `history.md` by hand.
- **Order**: diff first, sync last. `sources-sync.sh` runs for a Course only after its approved Concepts and Examples are written, so a run that stops partway leaves the Course still marked as changed. A Course where the owner rejected everything is still synced.
- **Subagents**: one reader subagent per changed Course, in parallel with fresh contexts. Each extracts and reads only added or updated files (Graded Material only here) and writes a proposal file. The main session merges the proposals across Courses (owner ties, clashes, `rejected.md`) and runs every plan dialog. Then one writer subagent per Course writes the approved Concepts and Examples and runs the Examples. The main session updates glossaries through domain-modeling and runs the sync. Splitting a single large file is left to [Large Source Material](09-large-source-material.md).
- **Temporary files**: extracted text, proposals and approval answers go in `.cache/compile-sources/<run-time>/` at the repo root, gitignored and outside the vault. The folder is deleted when the run succeeds and kept when it fails.
- **Git**: the run makes no commits. It ends with a report per Course listing files changed, Examples that failed, and items rejected; the owner commits.
