---
name: ask-compendium
description: Answer a question from the compendium's Concepts, Examples and saved QNAs (a direct question, a summary, or how Concepts relate), citing each one, and save the validated conclusion as a QNA.
disable-model-invocation: true
---

# Ask Compendium

```text
/ask-compendium <question>
```

Answer the owner's question grounded in the compendium: Concepts in `compendium/concepts/`, Examples in `compendium/examples/`, and earlier conclusions saved as **QNAs** in `compendium/qna/`. The answer goes in chat. The only vault writes are QNAs, and only after the owner approves one (step 6). Run every script from the repository root; they live in `.agents/skills/ask-compendium/scripts/`.

A question takes one of three **shapes**, which decide how far to read and how to lay out the answer:

- **direct**: a specific question ("¿por qué bagging reduce la varianza?", "what does AUC measure?");
- **summary**: one Concept or a whole area ("resume los métodos de ensamble");
- **relation**: how two or more Concepts connect ("how does covariance relate to PCA?").

## 1. Recall

Run `qna-index.sh`: one line per saved QNA with slug, question, aliases (other phrasings), concepts and validated time. A QNA matches when it asks the same thing in any wording or language; sharing Concepts alone is not a match.

On a match, read the QNA and run `qna-check.sh compendium/qna/<slug>.md`. For each `stale:` line, warn the owner that the Concept changed after the QNA was validated. Answer from the QNA, citing `[[qna/<slug>]]` beside its own citations, and carry on with step 2 only for the parts it leaves open. No match: go to step 2.

## 2. Find

Run `concept-index.sh`: one tab-separated line per Concept with slug, title, aliases (the English names), tags, courses, dependencies, links and summary. Match the question against titles, aliases and summaries in both Spanish and English. Done when you hold every Concept the question names or implies.

## 3. Expand

Walk the graph in the frontmatter: `dependencies` are what a Concept builds on, `links` are its siblings.

- **direct**: one hop, only where the answer needs a prerequisite.
- **summary**: for an area, every Concept with that tag or depending on the area's umbrella Concept.
- **relation**: walk until a path of `dependencies` and `links` joins each pair asked about, or the index shows there is none.

## 4. Read

Read each chosen Concept in full, including `## Discrepancias` when present. Its `## Ejemplos` lines name its Examples; `grep -l <slug> compendium/examples/*.ipynb` finds the rest. Open an Example with `example-text.sh <notebook>` when the question turns on behaviour, a number, a comparison or code: the stored outputs are the evidence, so quote them as they are.

Footnotes marked `⚠️ Fuente externa` come from outside the owner's Source Material; note which claims rest only on them.

## 5. Answer

Write in the language of the question, using each Concept's title as the term (add its English alias when answering in English). Cite every claim with the wikilink of the Concept or Example it comes from, `[[concepts/<slug>]]` or `[[examples/<name>]]`, so the owner can jump to it in Obsidian.

Layout by shape:

- **direct**: the answer in the first sentence or two, then the support.
- **summary**: definition, intuition, the key formula, use cases and Examples for one Concept; for an area, one short entry per Concept, ordered so prerequisites come first.
- **relation**: the path as an arrow chain (`[[concepts/covarianza]] → [[concepts/analisis-de-componentes-principales]]`), what each edge means, then where the Concepts agree and differ.

Mention a Discrepancy or an external-only claim where it bears on the answer.

**Gaps.** When part of the question is not covered, end with a section titled `Fuera del compendio` (`Outside the compendium` in English). Name what is missing, then answer that part from general knowledge, with every statement there clearly marked as not coming from the owner's sources. Done when every part of the question is either answered with a citation or listed in that section.

## 6. Save as QNA

The chat usually goes on after the answer: the owner clarifies, corrects or narrows the question, and you answer again with steps 2–5. The question reaches its **conclusion** when the owner says it is settled, asks to save, or turns to a different question. At each conclusion, offer once to save it as a QNA.

1. **Condense.** Distill the whole exchange into one QNA in the format of [qna-format.md](qna-format.md): the question as finally understood, the conclusion as it stood at the end, and the clarifications that changed it. When step 1 matched a QNA, update that file instead: add the new phrasing to `aliases` and record the change in `Historial`.
2. **Validate against the vault.** Re-read each cited Concept and Example and confirm every claim in `Respuesta` traces to one; move anything that does not into `Fuera del compendio`. Write the draft to a temporary file and run `qna-check.sh <draft>` until it prints no `error:` lines.
3. **Validate with the owner.** Show the draft in chat and ask whether to save it, edit it or skip it. Apply edits and re-run step 2.

Done when the owner approved the draft and `compendium/qna/<slug>.md` passes `qna-check.sh`, or the owner skipped it.
