# Course Glossary format

Type: grilling
Status: resolved
Blocked by: 01

## Question

What does a Course Glossary entry look like: Spanish term with English name, one-line definition, link to its Concept? How does a run record a term owned by another Course in GLOSSARY-MAP.md, and when does it call domain-modeling versus just appending?

## Answer

- **Entry shape**: harness glossary format plus English name and Concept link:

  ```md
  **Descenso de gradiente** (Gradient descent):
  Método iterativo que minimiza una función moviéndose en la dirección opuesta al gradiente.
  _Avoid_: bajada de gradiente
  Concepto: [[concepts/gradient-descent]]
  ```

  One or two sentences; `_Avoid_` only when a real synonym exists; link absolute-in-vault without `.md`.
- **Language**: Spanish terms, definitions, header and context description; English name in parentheses.
- **Grouping**: `##` subheadings by area (the same area as the Concept's `tags`), terms alphabetical within each.
- **Term owned by another Course**: the later Course's glossary does not define it and carries no pointer section. The run adds or extends the `**Curso A → Curso B**` relationship (owner of the term) in `GLOSSARY-MAP.md`, adds the Course to the Concept's `courses`, and merges new content into the Concept.
- **When written**: glossary changes are drafted at the refresh step, shown in the plan as their own section, and written only after approval, together with their Concepts (keeps "each term has exactly one Concept"). All writes go through `domain-modeling`: clean new terms appear as proposed additions; clashes (term owned elsewhere with another meaning, overloaded term, `_Avoid_` hit) appear as questions.
- **Removed source**: the glossary entry stays unchanged; the Concept carries `deleted-source`.
- **Ownership tie in one run**: the plan proposes as owner the Course whose Source Material containing the term has the earliest last-change date in its Source Index; the owner can override it in the plan.
