---
name: create-guide
description: Use knowledge from a compendium topic or theme to create a python notebook (ipynb) to explain and quiz the user.
disable-model-invocation: false
---

# Create Course Guide Skill

## Glossary (before)

1. If `GLOSSARY-MAP.md` exists at the repo root, read it and pick the bounded context this feature belongs to. If the context is unclear, ask the user before continuing. Then read that context's `GLOSSARY.md`. Without a map, read the root `GLOSSARY.md` if it exists. If neither exists, continue without creating one.
2. Use the glossary's canonical terms in questions and in spec edits; never use a term listed under `_Avoid_`. Treat a spec term that conflicts with the glossary as an ambiguity worth asking about.

## User Input

```text
$COURSE-NAME
```

You **MUST** consider the user input before proceeding (if not empty).

## Pre-Execution Checks
1. validate the course selected has content
    - to get the pool of Concepts for the course run:
```sh
python3 .agents/skills/qna-ipynb/scripts/select_context.py --course $COURSE-NAME --filter-only --top 500 --max-concepts 500 --json
```
    - the output gives each Concept's `slug`, `title` and `file`. It does not include dependencies. If it is empty, stop and tell the user the course has no Concepts.
2. Based on dependencies between concepts, consider the most introductory path to the course.
    - the pool is sorted by update date, not by learning order. For each Concept, read its `dependencies:` frontmatter line:
```sh
rg -N -o '^dependencies:\s*\[(.*)\]' -r '$1' compendium/concepts/<slug>.md
```
    - order the pool yourself: a Concept comes after every Concept in its `dependencies` list that is also in the pool. Dependencies outside the pool are background; mention them in the guide, do not teach them.
3. Based on that order, draft a plan on how to teach the course content in a digestible way (the user is aware of concepts before the topic mentions them, so it's easy to follow)
4. Read each Concept in the pool in full, in the order from step 2, including `## Discrepancias` when it exists. Read the course glossary (`compendium/sources/$COURSE-NAME/GLOSSARY.md`) when it exists, and use its canonical terms; never use a term listed under `_Avoid_`.

## Build the notebook

Every guide lives in a folder named like its notebook: the notebook, its canvas and any helper files stay together. Beside the notebook, Obsidian's jupymd plugin keeps a paired `<name>.md` for the owner. Never read, edit, create or delete that `.md`; a change in it came from the owner.

1. Write the notebook cells as a JSON list in the scratchpad directory, not in the repository. Each cell is `{"type": "markdown" | "code", "source": "..."}`:
   - a markdown title and a short course map linking each Concept with a relative link (from `compendium/study/$COURSE-NAME/guide-$COURSE-NAME/`, a Concept is `../../../concepts/<slug>.md`);
   - for each Concept, in order: an explanation in markdown, the formulas in display math, and a code cell that runs a small demonstration with `assert` or a printed result;
   - an interactive check after each topic: a code cell with a question and an `assert` on the student's answer, written so it reports the result instead of stopping the notebook;
   - a final summary and quiz.
   - Write every markdown cell in Spanish: headings, explanations, the course map, questions, feedback and the summary. Concept titles and glossary terms stay in their Spanish form, with the English name in parentheses only where the glossary gives one. Code cells keep English identifiers and comments.
2. Build the file with the shared helper:

```bash
python3 .agents/shared/py/make_notebook.py <scratch>/cells.json compendium/study/$COURSE-NAME/guide-$COURSE-NAME/guide-$COURSE-NAME.ipynb
```

3. Execute it with the project environment, so every cell runs end to end:

```bash
.venv/bin/python -m nbconvert --to notebook --execute --inplace compendium/study/$COURSE-NAME/guide-$COURSE-NAME/guide-$COURSE-NAME.ipynb
```

If `.venv` is missing, run `uv sync --group examples` first. If a cell fails, fix the cells and rebuild. Never report a guide as working when its execution failed.

4. Draw the guide's canvas, required for every guide. Save it in the guide's own folder, a sibling of the notebook (create the folder and move the notebook into it first if it is missing; never use `compendium/canvas/`), as `compendium/study/$COURSE-NAME/guide-$COURSE-NAME/guide-$COURSE-NAME-<YYYYMMDDHHMM>.canvas`, with the Costa Rica time it was drawn (`TZ=America/Costa_Rica date '+%Y%m%d%H%M'`); never overwrite an earlier one. Follow [canvas-format.md](../ask-compendium/canvas-format.md) for the JSON Canvas rules:
   - a `file` node for every Concept in the course pool from step 2 (`concepts/<slug>.md`), in the learning order, with an edge from each Concept to those that depend on it;
   - a `text` node at the top with the course title and the number of Concepts;
   - a `group` node per course area when the pool spans several areas.

5. Check the canvas and the guide together:

```bash
.agents/shared/sh/guide-check.sh $COURSE-NAME
```

It fails when the canvas is missing, does not draw every Concept of the pool, or is stale because a Concept changed after it was drawn. Fix the canvas and rerun it until it prints `ok:`.

6. Report the full path of the notebook, the canvas, the Concepts covered in order, and any Discrepancy that bears on what the guide teaches.

## Instructions

Create a python notebook guide through learning all topics from the course $COURSE-NAME. Make it interactive, and robust enough to validate the student's knowledge after each topic has been explained.