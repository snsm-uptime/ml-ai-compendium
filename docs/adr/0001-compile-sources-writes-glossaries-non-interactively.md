---
status: accepted
---

# Compile Sources writes Course Glossaries through domain-modeling without re-asking

Only domain-modeling may write glossaries and `GLOSSARY-MAP.md`, but its normal mode is interactive: it challenges terms and asks which context owns each one. In Compile Sources the owner has already decided every term, owner and clash in the Glosarios plan round, so the run passes those decisions to domain-modeling once and domain-modeling writes them in the Course Glossary format without asking again. It may only flag a conflict with an existing entry, and that flag goes to the run report instead of becoming a question.

## Considered Options

- **Let Compile Sources write the glossaries itself**: rejected, because it breaks the rule that domain-modeling is the single writer of glossaries and the map.
- **Run domain-modeling interactively during the run**: rejected, because it would ask the owner the same questions twice and would interrupt the rule that nothing is written before the last plan round is answered.

## Consequences

- Course Glossary entries extend the domain-modeling format with `(<English name>)` after the term, a final `Concepto:` line and Spanish area headings. Relationships keep the domain-modeling format, with one `owner of` clause per shared term.
