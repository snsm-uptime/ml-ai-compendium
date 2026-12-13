---
name: qna-ipynb
description: Answer any course question as a validated, formal Jupyter notebook (.ipynb) built only from the Concepts that the question needs, found by searching their frontmatter (aliases, tags, courses, dependencies, links, created and updated dates). Use this whenever the user asks to solve, resolver, explicar, demostrar, comprobar, verify, compare or prove a question from any course in the compendium, or asks for a práctica, examen resuelto, or a notebook with the procedure in math and Python. It works for every course, not one. The notebook shows the procedure in LaTeX, explains each symbol, runs step-by-step Python, and proves the answer with an independent check, saved under compendium/study/<course>/practicas/.
---

# Práctica notebook

Turn one question into a notebook a student can read top to bottom. It gives the correct answer, shows the method in formal math, explains every symbol, and proves the result with Python. The knowledge comes from the compendium's Concepts and Examples, but only the part the question needs: the notebook must not pull in whole chapters or unrelated Concepts. A notebook that cites twelve Concepts when three are relevant is worse than one that cites three, because the student has to read all twelve.

Write every markdown cell in Spanish, whatever the language of the question: titles, headings, explanations, tables, the Resumen and the final answer. The course's Concepts are in Spanish, and the notebook is a Spanish study document. Keep the formal register of the Concepts. Code stays as Step 4 describes (English identifiers, library names as they are).

Run every script from the repository root.

## Step 1: Retrieve the relevant Concepts

Run the retrieval script with the question as written:

```bash
python3 .agents/skills/qna-ipynb/scripts/select_context.py "<question>"
```

It scores each Concept in `compendium/concepts/` against the question, using the frontmatter:

- `aliases` and the title (a phrase match is the strongest signal, and an acronym inside parentheses such as `(PCA)` counts as an alias);
- `tags` (the topic the Concept belongs to);
- `courses` (a course named in the question boosts its Concepts);
- the content words of the summary line.

It labels each result `semilla` (a direct match), `dependencia` (a prerequisite of a seed) or `enlace` (a sibling of a seed), with the reason it was picked. It also lists the Examples that each Concept cites.

Narrow the search with filters when the question names them:

- a course: `--course calculo-optimizacion` (repeat for several, which are OR-ed);
- a tag: `--tag aprendizaje-supervisado`;
- a date: `--updated-since 2026-12-01` or `--created-since 2026-12-01`, for questions about recent material.

Use `--filter-only` with a filter and no question to list a pool, for example "what did I add to álgebra this week" (`--course algebra-lineal --updated-since 2026-12-01 --filter-only`). Use `--json` when you need to inspect the scores. Use `--top` and `--max-concepts` to widen the result.

If the output says `Sin coincidencias`, rephrase with the English term or the Concept's alias, then retry. Do not read the whole vault to compensate. If nothing matches after two rephrasings, say so and answer from general knowledge under `Fuera del compendio`.

Check the result before you read further. A seed that matches only on a generic word (the reason line shows only `resumen:` words such as "método" or "datos") is probably noise: drop it. Keep the Concepts whose reason is a name, an alias, a tag or a course, unless their content is needed for the question.

## Step 2: Read what was selected

1. Read each selected Concept in full, including `## Discrepancias` when it exists. A discrepancy is a known error or conflict in the sources, and it changes the answer when it touches the question.
2. Read a `dependencia` only for the part the answer uses. Read an `enlace` only for its summary line, unless the question turns on it.
3. Read the course glossary for the Concept's course, when it exists, so the notebook uses the course's canonical terms. Start from `GLOSSARY-MAP.md`, which lists the contexts and the path of each course glossary (`compendium/sources/<course>/GLOSSARY.md`). Never use a term listed under `_Avoid_` or `_Evitar_`.
4. When a claim depends on a behaviour, a number or a comparison, open the cited Example with `.agents/skills/ask-compendium/scripts/example-text.sh <notebook>`. The Example's stored outputs are the evidence.
5. Note every file you read. The notebook cites them in its knowledge map, and the report lists them.

Footnotes marked `⚠️ Fuente externa` come from outside the owner's sources. Say so in the notebook wherever such a claim is used.

## Step 3: Solve before writing

Work the problem out by hand first. Define the events or variables, check the data, choose the formula from the Concepts you read, and compute the answer. Check the result: probabilities lie in [0, 1], a posterior sums to 1, a gradient step lowers the loss, a matrix product has the right shape, and the value makes sense in context. If a check fails, fix the reasoning before writing the notebook. The notebook shows the checked solution, not a first draft.

If the question is ambiguous, pick the reading the course's material most likely intends, state it in the notebook, and name the alternative in the knowledge map. Do not stop to ask unless the answer depends on a fact only the user has.

## Step 4: Build the notebook

**Where it goes.** Save it as `compendium/study/<course>/practicas/<slug>/<slug>.ipynb`. The course is the `courses` value shared by most of the seed Concepts, or the first seed's first course when none is shared. `<slug>` is a short lowercase kebab-case name for the question. Create the folder if it is missing: each notebook lives in a folder named like itself, so every related file stays together. Beside the notebook, Obsidian's jupymd plugin keeps a paired `<slug>.md` for the owner; never read, edit, create or delete it. A canvas drawn for this notebook goes in the same folder, as a sibling of the notebook; never in `compendium/canvas/`. This matches the existing `compendium/study/big-data-science/` and `compendium/study/probabilidad-estadistica/` folders. Write nowhere else under `compendium/`: only `/compile-sources` writes there, only `/ask-compendium` writes `compendium/qna/`, and only the study skills write `compendium/study/`.

**How to build it.** Write the cells as a JSON list in a scratch file outside the repository, then run the helper. Use the scratchpad directory when one is provided.

```bash
python3 .agents/shared/py/make_notebook.py <scratch>/cells.json compendium/study/<course>/practicas/<slug>/<slug>.ipynb
```

Each cell is `{"type": "markdown" | "code", "source": "..."}`. The helper writes valid nbformat 4 with a Python 3 kernel.

**Cell order.** Follow this order.

1. **Title and statement** (markdown): `# <Título>`, the question quoted in a blockquote, and the data given.
2. **Mapa de conocimientos** (markdown): every consulted Concept as a relative link, with one line on why it is needed. From `compendium/study/<course>/practicas/<slug>/`, a Concept is `../../../../concepts/<slug>.md`. Also list the Examples read, and any Concept that was considered and left out.
3. **Glosario de la pregunta** (markdown table): each term, its symbol, and its meaning, taken from the course glossary or the Concept titles.
4. **Teoría** (markdown): only the formulas this problem needs, in display math `$$ ... $$`, each named before it.
5. **Guía para leer las fórmulas** (markdown table): for each formula, a table with the columns `Símbolo | Lectura | Significado`. Read the formula aloud in words, and say what each symbol stands for in this problem. Explain each notation the first time it appears.
6. **Datos** (code): load the data into numpy arrays or a pandas `DataFrame` and print it.
7. **Procedimiento paso a paso** (alternating markdown and code): one step per pair. The markdown states the step in math with the numbers substituted. The code computes the step and checks it with `assert` or `np.isclose`. Print results with a label.
8. **Respuesta** (markdown): each question with its final answer in exact form and as a decimal or percentage, plus a one-line interpretation in context.
9. **Verificación independiente** (code and markdown): check the answer another way, such as a simulation with `np.random.default_rng(42)`, a library routine (`scipy.stats`, `sklearn.metrics`), an exact enumeration, or a numerical derivative for a gradient. Assert agreement with a tolerance that suits the method. If it fails, stop and fix the solution.
10. **Errores comunes** (markdown, optional): two or three typical mistakes, taken from the Concepts' `Discrepancias` and notes.

**Code rules.** Each code cell runs on its own after the cells above it, so the imports go in the first code cell. Keep each number in one place. Use the libraries the Concepts already use (`numpy`, `pandas`, `matplotlib`, `scipy.stats`, `sklearn`) unless the question needs another. Print the number behind every plot.

## Step 5: Prove the notebook runs

Execute it end to end with the project environment, which has `nbconvert` and the example libraries:

```bash
.venv/bin/python -m nbconvert --to notebook --execute --inplace compendium/study/<course>/practicas/<slug>/<slug>.ipynb
```

If `.venv` is missing, run `uv sync --group examples` first. Confirm that no cell failed and that every `assert` passed. Keep the outputs by default, because they are the proof. Clear them only when the user asks.

If a cell fails, fix the notebook and execute it again. Never report a notebook as correct when its execution failed.

## Step 6: Report

Tell the user:

- the full path of the notebook;
- the final answer, in one or two lines;
- the Concepts used, as paths, with any Discrepancy or external-only claim that bears on the answer;
- that the notebook executed with no errors and that the verification agreed, with the key numbers.

## Quality bar

- The math is correct. Check each formula against the Concept it came from.
- Every Concept in the knowledge map was actually read and is needed. Unused Concepts are removed from the map.
- No unexplained symbols, no cell without an assert or a printed result, and no claim the Concepts do not support without a `Fuera del compendio` note.
- The notebook works for any course: the folder, the terms and the links come from the retrieved Concepts, never from a hard-coded course name.
