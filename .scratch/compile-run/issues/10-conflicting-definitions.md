# Conflicting definitions

Type: grilling
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 04, 06

## Question

When a Course and an Official Reference (or two Courses) define the same Concept differently, beyond notation, which the Notación table in [Concept template](04-concept-template.md) already settles, how does the Concept present both: one Definición with a note, one definition per source, or a dedicated section? How does a run detect the conflict, and does it show up in [Plan approval](06-plan-approval.md) as its own item for the owner to settle?

## Answer

- **What counts**: a **Discrepancy** is a difference in meaning, scope or assumptions. Notation-only differences go to Notación ([Concept template](04-concept-template.md)); wording-only differences are ignored.
- **Presentation**: the `> [!abstract] Definición` callout keeps one definition. A new `## Discrepancias` section, placed after `## Notación`, holds one entry per divergent source: the alternative definition, one line on how it differs, and a footnote citation. Historial records when an entry is added. A removed source's entry follows the existing removed-source rule (struck through, `#deleted`, `deleted-source`).
- **Default Definición**: the Course whose Course Glossary owns the term; failing that, the earliest-dated Source Material (same tiebreak as [Course Glossary format](05-course-glossary-format.md)). An Official Reference never takes the Definición by default.
- **External Sources** only fill gaps. They are never compared and never appear in Discrepancias.
- **Detection**: the per-Course merger ([Large Source Material](09-large-source-material.md)) loads the Definición and Discrepancias of each Concept it touches and flags candidates that differ. The main session also checks across Courses when it builds the plan, catching two Courses in the same run that define one Concept differently.
- **Plan approval**: a new **Discrepancias** round after Conceptos and before Ejemplos ([Plan approval](06-plan-approval.md)) with one single-select question per Discrepancy:
  - keep the current Definición and add the new one to Discrepancias (Recomendado)
  - make the new one the Definición and move the old one to Discrepancias
  - split into two Concepts (the new term goes through the glossary flow next run)
  - reject (recorded in `rejected.md` and skipped until that Source Material changes)
- **Glossary**: **Discrepancy** added to `docs/GLOSSARY.md` (Content).
