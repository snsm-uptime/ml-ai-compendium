# Plan and question rounds (update steps 9–10)

The plan is `<cache>/plan.json` (shape in `specs/001-compile-sources/contracts/run-cache.md`). Item keys are ASCII: `glosario:<course>:<slug>`, `clash:<course>:<slug>`, `dueno:<slug>`, `concepto:<slug>`, `discrepancia:<slug>:<n>`, `ejemplo:<name>`, `referencia:<slug>:<n>`, `afirmacion:<slug>:<n>`, `externa:<slug>:<hash>` (first 4 hex of the sha256 of the claim text). Each item has `section`, `course`, `label` (short Spanish), `description`, `mode` (`multi` or `single`), `sources` (`<course>/<path>` with size and last change), `depends_on`, and for single-select `options` and `recommended`.

## Build the plan (step 9)

Read `GLOSSARY-MAP.md`, every Course Glossary (`compendium/sources/*/GLOSSARY.md`) and each Course's `proposals/<course>.merged.json`.

**Glosarios**

- A term no Course owns → `glosario:<course>:<slug>`, multi-select.
- A term another Course owns with the same meaning → no entry: a relationship item `glosario:<course>:<slug>` whose label reads `<Término> (relación <Owner Course> → <course>)`. Approving it adds or extends `**<Owner Course> → <course>**` in `GLOSSARY-MAP.md` and adds the Course to the Concept's `courses`; the content merges into the existing Concept.
- Two Courses introducing the same new term in this run → `dueno:<slug>`, single-select over the Courses. `recommended` is the Course whose Source Material containing the term has the earliest last change in its Source Index (`index.csv`, or the file system for a Course without one). Query `index.csv` for the rows you need with the one-liners in `specs/002-source-index-csv/contracts/source-index-csv.md#queries-for-agents`; do not read it whole.
- A clash (the term is owned elsewhere with another meaning, is overloaded, or is listed under `_Avoid_`) → `clash:<course>:<slug>`, single-select over candidate names plus `Rechazar el término`.

**Conceptos**: one `concepto:<slug>` per merged Concept across Courses that has at least one claim, `depends_on` its `glosario:` item when it has one. The description opens with `Nuevo` or `N afirmaciones nuevas` and the first claim. A merged Concept with no claims gets no item; count those in `summary.counts` as `Sin cambios`. Assign each Concept to exactly one writer Course: the owner Course of its term, else the first Course alphabetically that proposed it. Removed-source claims of existing Concepts (Concepts citing a file the diff lists as removed) become `afirmacion:<slug>:<n>` items. For a gap the Source Material leaves (`gaps`), search the web with `WebSearch`, the query built only from the Concept's Spanish or English name, and propose one `externa:<slug>:<hash>` item per claim found, with its URL.

**Discrepancias**: one `discrepancia:<slug>:<n>` per Discrepancy, within a Course and across Courses. The default Definición comes from the owner Course of the term, then the earliest Source Material; an Official Reference never takes it by default. External Sources never form a Discrepancy. Options: `Mantener la Definición actual y agregar la nueva a Discrepancias (Recomendado)`, `Intercambiarlas`, `Separar en dos Concepts`, `Rechazar`.

**Ejemplos**: one `ejemplo:<name>` per Example, `depends_on` its `concepto:` items. The label shows the name, its Concepts, `nuevo` or `modificar`, any new library, and `derivado de graded/<file>` for a Derived Example. An updated graded file proposes a `modificar` re-check of its Derived Example. A removed graded file keeps its Derived Example; its Concept's Historial records the removal.

**Referencias oficiales**: one `referencia:<slug>:<n>` per candidate.

**Afirmaciones sin fuente**: the `afirmacion:` items, single-select: `Mantener con la fuente tachada (Recomendado)`, `Respaldar con una Referencia oficial`, `Eliminar la afirmación`.

**Filter**: run `.agents/shared/sh/rejected-check.sh <course>` per Course; drop every item whose key it prints and count them in `summary.suppressed`.

## Ask (step 10)

1. Print the summary: Courses changed, item counts per section, Concepts left unchanged, and rejected items skipped.
2. Ask the sections in order: Glosarios → Conceptos → Discrepancias → Ejemplos → Referencias oficiales → Afirmaciones sin fuente. Skip an empty section.
3. Multi-select items: AskUserQuestion with `multiSelect: true`, 4 options per question and 4 questions per call. Each option label is `**<Spanish term>** (<English name>)` (or the item's label) and its description is the item's description. Headers page the section: `Nuevos 1/3`, `Conceptos 2/5`. Each item is asked on its own; there is no approve-all option.
4. Single-select items (clashes, owner ties, Discrepancies, unsourced claims): one question each with the item's `options`, the recommended one first and marked `(Recomendado)`.
5. As each answer arrives, write it to `<cache>/answers.json`: `{ "<key>": { "approved": true|false, "sources_fp": "…" } }` or `{ "<key>": { "choice": "<option>", "sources_fp": "…" } }`, with `sources_fp` from `.agents/shared/sh/run-cache.sh fp <sources…>`. An option left unselected in a multi-select question is a rejection.
6. Before each later section, drop items whose `depends_on` holds a rejected key (a rejected term drops its Concept; a rejected Concept drops its Examples).

Done when every item of `plan.json` that was not dropped has an answer in `answers.json`.
