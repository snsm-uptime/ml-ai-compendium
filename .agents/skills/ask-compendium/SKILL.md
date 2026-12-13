---
name: ask-compendium
description: Answer a question from the compendium's Concepts, Examples and saved QNAs (a direct question, a summary, how Concepts relate, or a comparison of data), citing each one; draw a JSON Canvas diagram for Obsidian when a picture explains it better; and save the validated conclusion as a QNA.
disable-model-invocation: true
---

# Ask Compendium

```text
/ask-compendium <question>
```

Answer the owner's question grounded in the compendium: Concepts in `compendium/concepts/`, Examples in `compendium/examples/`, and earlier conclusions saved as **QNAs** in `compendium/qna/`. The answer goes in chat. The vault writes are canvases in `compendium/qna/<slug>/` (step 5b, when a diagram helps) and QNAs in `compendium/qna/<slug>/`, which only follow the owner's approval (step 6). Run every script from the repository root. Skill-specific helpers live in `.agents/skills/ask-compendium/scripts/`; the checks shared with other skills (`qna-check.sh`, `canvas-check.sh`, `guide-check.sh`, `canvas-audit.sh`) live in `.agents/shared/sh/`, runnable by hand from the repository root.

A question takes one of three **shapes**, which decide how far to read and how to lay out the answer:

- **direct**: a specific question ("¿por qué bagging reduce la varianza?", "what does AUC measure?");
- **summary**: one Concept or a whole area ("resume los métodos de ensamble");
- **relation**: how two or more Concepts connect ("how does covariance relate to PCA?").

## 1. Recall

Run `qna-index.sh`: one line per saved QNA with slug, question, aliases (other phrasings), concepts and validated time. A QNA matches when it asks the same thing in any wording or language; sharing Concepts alone is not a match.

On a match, read the QNA and run `qna-check.sh compendium/qna/<slug>/<slug>.md`. For each `stale:` line, warn the owner that the Concept changed after the QNA was validated. Answer from the QNA, citing `[[qna/<slug>/<slug>]]` beside its own citations, and carry on with step 2 only for the parts it leaves open. No match: go to step 2.

## 2. Find

Run `concept-index.sh`: one tab-separated line per Concept with slug, title, aliases (the English names), tags, courses, dependencies, links and summary. Match the question against titles, aliases and summaries in both Spanish and English. Done when you hold every Concept the question names or implies.

## 3. Expand

Walk the graph in the frontmatter: `dependencies` are what a Concept builds on, `links` are its siblings.

- **direct**: one hop, only where the answer needs a prerequisite.
- **summary**: for an area, every Concept with that tag or depending on the area's umbrella Concept.
- **relation**: walk until a path of `dependencies` and `links` joins each pair asked about, or the index shows there is none.

## 4. Read

Read each chosen Concept in full, including `## Discrepancias` when present. Its `## Ejemplos` lines name its Examples; `grep -l <slug> compendium/examples/*/*.ipynb` finds the rest. Open an Example with `example-text.sh <notebook>` when the question turns on behaviour, a number, a comparison or code: the stored outputs are the evidence, so quote them as they are.

Footnotes marked `⚠️ Fuente externa` come from outside the owner's Source Material; note which claims rest only on them.

## 5. Answer

Write in the language of the question, using each Concept's title as the term (add its English alias when answering in English). Cite every claim with the wikilink of the Concept or Example it comes from, `[[concepts/<slug>]]` or `[[examples/<name>]]`, so the owner can jump to it in Obsidian.

Layout by shape:

- **direct**: the answer in the first sentence or two, then the support.
- **summary**: definition, intuition, the key formula, use cases and Examples for one Concept; for an area, one short entry per Concept, ordered so prerequisites come first.
- **relation**: the path as an arrow chain (`[[concepts/covarianza]] → [[concepts/analisis-de-componentes-principales]]`), what each edge means, then where the Concepts agree and differ.

Mention a Discrepancy or an external-only claim where it bears on the answer.

## 5b. Visualize

Every saved QNA gets a canvas (step 6), so the owner can see the answer's structure and the model can see which Concepts it rests on at a glance. Outside step 6, draw a canvas only when a diagram clearly beats the text: a chain of dependencies, the layout of an area, or a comparison across a table of results. The text answer in chat stays complete on its own.

- Read [canvas-format.md](canvas-format.md) before writing the file. It sets the shape, the node types, and the layout for each question shape.
- Save the file as `compendium/qna/<slug>/<slug>-<YYYYMMDDHHMM>.canvas`, a sibling of the QNA, where `<slug>` is the QNA's slug (the question's subject, even before it is saved) and the timestamp is the Costa Rica time it was drawn (`TZ=America/Costa_Rica date '+%Y%m%d%H%M'`). The timestamp is what staleness checks compare against, so never reuse a name: redraw under a new timestamp.
- Every Concept or Example in it is a `file` node that links to the vault, so the diagram stays a view on the compendium, never a second copy of it.
- Check it with `canvas-check.sh <file>` until it prints `ok:`. Any `stale:` line means a Concept it shows changed after the canvas was drawn: redraw it.
- Tell the owner the file path, and that Obsidian opens it from the Canvas plugin (`Ctrl/Cmd+P` → "Open canvas", or click the `.canvas` file in the file explorer).

**Gaps.** When part of the question is not covered, end with a section titled `Fuera del compendio` (`Outside the compendium` in English). Name what is missing, then answer that part from general knowledge, with every statement there clearly marked as not coming from the owner's sources. Done when every part of the question is either answered with a citation or listed in that section.

## 6. Save as QNA

The chat usually goes on after the answer: the owner clarifies, corrects or narrows the question, and you answer again with steps 2–5. The question reaches its **conclusion** when the owner says it is settled, asks to save, or turns to a different question. At each conclusion, offer once to save it as a QNA.

1. **Condense.** Distill the whole exchange into one QNA in the format of [qna-format.md](qna-format.md): the question as finally understood, the conclusion as it stood at the end, and the clarifications that changed it. When step 1 matched a QNA, update that file instead: add the new phrasing to `aliases` and record the change in `Historial`. Every saved QNA also gets its canvas (step 5b), named with the current timestamp. Link that exact file from the QNA's `## Visual` section as `[[qna/<slug>/<slug>-<YYYYMMDDHHMM>.canvas]]`. On update, draw a new canvas under the new timestamp and point `## Visual` at it; leave the older canvas in place, since it is the record of what the earlier QNA showed.
2. **Validate against the vault.** Re-read each cited Concept and Example and confirm every claim in `Respuesta` traces to one; move anything that does not into `Fuera del compendio`. Write the draft to a temporary file and run `qna-check.sh <draft>` until it prints no `error:` lines.
3. **Validate with the owner.** Show the draft in chat and ask whether to save it, edit it or skip it. Apply edits and re-run step 2.

Done when the owner approved the draft and `compendium/qna/<slug>/<slug>.md` passes `qna-check.sh`, or the owner skipped it.
