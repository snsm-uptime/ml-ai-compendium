# Harness agent rules

This repo is an agent toolkit layered over [GitHub Spec Kit](https://github.github.io/spec-kit/). Spec Kit owns delivery (specify, clarify, plan, tasks, implement); the skills here work before and around it. Design principles live in `.specify/memory/constitution.md`; this file holds agent behavior only. `AGENTS.md` is the source; `CLAUDE.md` is a symlink to it, so always edit `AGENTS.md`.

## 1. Layout

- `skills/<name>/`: skill sources, shipped by the `harness` plugin and invoked as `/harness:<name>`. Add a skill by adding its folder; no link is needed.
- `.claude-plugin/plugin.json`: the plugin manifest. Its `name` sets the prefix, so do not rename it casually.
- `presets/glossary-aware/`: source of the Spec Kit preset. `.specify/presets/glossary-aware/` is the installed copy only; never edit it.
- `pyproject.toml` and `uv.lock` stay at the root: the `uv` project (groups `compile` and `examples`) runs the Python helpers from there.
- `compendium/`: the Obsidian vault (Concepts, Examples, assets, and each Course's Source Material under `sources/<course>/`, saved QNAs under `qna/<slug>/`, and study notebooks under `study/<course>/`). Its content is written by `/compile-sources`, except `qna/`, which only `/ask-compendium` writes, and `study/`, which only `/create-guide` and `/qna-ipynb` write.
- **One folder per notebook.** Every notebook in the vault sits in a folder of its own name, so its related files stay together: Examples at `compendium/examples/<name>/<name>.ipynb`, guides at `compendium/study/<course>/<name>/<name>.ipynb` (with the guide's canvas, helpers and progress file), practices at `compendium/study/<course>/practicas/<slug>/<slug>.ipynb`. Link an Example as `[[examples/<name>/<name>]]`.
- **A canvas is a sibling of its source.** Every canvas lives in the folder named like its source, beside it: a guide's canvas in the guide's folder, a QNA's in `qna/<slug>/` (the QNA is `qna/<slug>/<slug>.md`). When that folder does not exist, create it, move the source into it, then write the canvas next to it. `compendium/canvas/` is never used; `canvas-check.sh` rejects a canvas saved in a folder named `canvas`.
- **Paired `.md` files are the owner's.** Obsidian's jupymd plugin keeps a `<name>.md` beside each `<name>.ipynb` and syncs it on its own. Agents never read, edit, create or delete those files and never cite them; the `.ipynb` is the only source. A change that appears in one came from the owner.
- `docs/memory/`, `docs/backlog/`, `docs/adr/`, `docs/research/`: memory, backlog items, ADRs, research notes.
- `docs/agents/issue-tracker.md`: the local tracker used by `wayfinder` (`.scratch/<effort>/`).
- `.agents/`: the single source of project agent configuration: project skills in `.agents/skills/<name>/`, hook scripts in `.agents/hooks/`, and Antigravity's `hooks.json`. Edit here, never under `.claude/`.
- `.agents/shared/`: every helper script the harness uses, centralized so the harness can move to its own repo as one folder. `sh/` holds the shell scripts (Compile Sources steps, memory, sync, and the canvas, QNA and guide checks such as `canvas-audit.sh`, which validates every QNA and guide); `py/` holds the Python helpers, run through the root `uv` project. Agents call them first, and you can run them by hand from the repo root to troubleshoot. Skill-only helpers stay in `.agents/skills/<name>/scripts/`. `.agents/shared/tests/` holds the shell tests for all of it, run with `.agents/shared/tests/run.sh` (or pass single test files to it).

Always use `.agents/shared/` paths for harness scripts and tests: `.agents/shared/sh/`, `.agents/shared/py/`, `.agents/shared/tests/`. The old `scripts/` and `tests/` folders no longer exist, so do not recreate them or write new references to them.
- `.claude/`: Claude Code's view only. `.claude/skills/<name>` are relative symlinks into `.agents/skills/`, made by `.agents/shared/sh/sync-agents.sh`; `.claude/settings.json` registers hooks from `.agents/hooks/`. After adding, removing or renaming a project skill, run `.agents/shared/sh/sync-agents.sh` and `git add -f .claude/skills` (a global gitignore may ignore `.claude/`); `.agents/shared/tests/run.sh` fails while they are out of sync.
- Never hand-edit `.agents/skills/speckit-*` or `.specify/templates/`. Change Spec Kit only through the preset.

The plugin picks up added, removed or renamed skills with no link step.

## 2. Skills and invocation

User-invoked only (the developer types the slash command; never call them yourself):

- `brainstorm`: talk an idea through; records agreed terms and hard decisions.
- `wayfinder`: chart a large effort into decision tickets and end at a backlog item.
- `handoff`: write a handoff note for another session.
- `claude-handoff`: hand off to a named background Claude session.
- `retro`: propose improvements to the agent environment.
- `compile-sources` (project skill at `.agents/skills/compile-sources/`, invoked as `/compile-sources`): bring the vault up to date with changed Source Material, or `--rebuild` it to current conventions.
- `ask-compendium` (project skill at `.agents/skills/ask-compendium/`, invoked as `/ask-compendium`): answer a question from the vault's Concepts, Examples and QNAs, with citations, and save the owner-validated conclusion as a QNA.

Model-invoked (call them when their description fits):

- `grilling`: one-question-at-a-time interview.
- `domain-modeling`: the only writer of `GLOSSARY.md`, `GLOSSARY-MAP.md` and ADRs.
- `research`: investigate primary sources; notes go to `docs/research/<slug>.md`.
- `prototype`: throwaway UI or logic prototype for a design question.
- `save-to-memory`: append to daily memory and roll up history.
- `writing-for-agents`: style guide for skills and this file.
- `git-guardrails-claude-code`: the git guard (already installed at project scope).

Every skill that dispatches a subagent starts it with a fresh context window.

## 3. Flow: idea to spec

1. `/harness:brainstorm` the idea. Resolved terms land in the glossary via `domain-modeling`. A brainstorm can happen at any design moment, so when it is over it asks whether to continue with `/harness:wayfinder`, go straight to `/speckit-specify`, or stop.
2. `/harness:wayfinder` a feature that is large or still foggy. It writes one backlog item `docs/backlog/NNNN-<slug>.md` with an empty `spec:` and stops.
3. `/speckit-specify docs/backlog/NNNN-<slug>.md` (or `/speckit-specify` with a description when skipping wayfinder). With a backlog item, the preset fills its `spec:`; a second run on a linked item reports the existing spec instead of creating one.
4. Continue with `/speckit-clarify`, `/speckit-plan`, `/speckit-tasks`, `/speckit-implement`.

A backlog item is input to a spec, never a spec. No skill writes under `specs/`; Spec Kit does.

## 4. Glossary

- Read `GLOSSARY-MAP.md` (if present) to find the context, then that context's `GLOSSARY.md`. Use canonical terms; never use a term listed under `_Avoid_`.
- Only `domain-modeling` edits glossaries and the map. Glossaries are created lazily, on the first resolved term.
- A term is canonical in exactly one context. When a topic spans contexts, ask which context owns each term.

## 5. Memory

- Save with the `save-to-memory` skill. It runs `.agents/shared/sh/memory-pending-rollup.sh`, rolls each listed earlier day into `docs/memory/history.md` (oldest first, one `## ddMMYY` section per day), then runs `.agents/shared/sh/memory-append.sh '<content>'`.
- Daily files are `docs/memory/ddMMYY.md` in Costa Rica time (`TZ=America/Costa_Rica`), one `HH:MM<TAB>content` line per fact. Both files are append-only and committed.
- Never write secrets into memory. The append script redacts known secret shapes as a second layer.

### ADR memory lookup

When `domain-modeling` writes an ADR:

1. If `docs/memory/history.md` is missing or empty, skip the lookup; the ADR has no `Origin:` line.
2. Score each `## ddMMYY` section with `skills/domain-modeling/MEMORY-PRIORITY-PROMPT.md`.
3. Keep scores of 0.50 or more, at most the top 3.
4. Run `"${CLAUDE_PLUGIN_ROOT}/skills/domain-modeling/scripts/memory-lines.sh" -k <keyword>... <ddMMYY>...` for those days (newest 20 daily files only). The script ships with the plugin, not the project.
5. Cite them in the ADR's `Origin:` line as `history.md#ddMMYY (docs/memory/ddMMYY.md:L1-L2)`.

## 6. Spec Kit preset

Spec Kit `v1.4.4` is pinned (see `README.md`). The `glossary-aware` preset wraps specify and clarify and appends to plan, tasks and implement. Spec Kit runs the `agy` integration: installing the preset copies composed commands into `.agents/skills/speckit-*` (Claude Code sees them through the `.claude/skills` links), so edits to `presets/glossary-aware/` do nothing until reinstalled:

```bash
specify preset update glossary-aware --dev ./presets/glossary-aware --priority 10
specify preset resolve speckit.specify   # chain must include glossary-aware
grep -L "GLOSSARY-MAP.md" .agents/skills/speckit-{specify,clarify,plan,tasks,implement}/SKILL.md   # must print nothing
git add -A && git commit
```

After any Spec Kit upgrade: commit first, run `specify integration upgrade agy --force` (the preset-composed skills count as modified, so it refuses without `--force`), then the four lines above, and check `git status --porcelain` is empty and `.agents/shared/sh/sync-agents.sh --check` passes. Never install Spec Kit's `claude` integration: it would write through the links into `.agents/skills`.

## 7. Git

- The guard hook (`.agents/hooks/block-dangerous-git.sh`, registered in `.claude/settings.json` and `.agents/hooks.json`) blocks pushes to `main`, `reset --hard`, `clean -f`, `branch -D`, `checkout .` and `restore .`. Do not try to work around it; ask the developer.
- Work on a feature branch. Never publish anything outside the repo (push, PR, issue, message) without the developer asking for it.

## 8. Credits

Most skills are adapted from [mattpocock/skills](https://github.com/mattpocock/skills) at `abeeaf9`, MIT. See `THIRD_PARTY_LICENSES.md` for the license text and per-skill provenance.
