# Plan approval

Type: prototype
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 04, 05

## Question

What does the plan a run shows before writing look like (Concepts to create, Concepts to merge into, glossary changes (proposed additions, clashes as questions, owner ties with a proposed owner, per [Course Glossary format](05-course-glossary-format.md)), suggested Official References, claims left without a source), and can the owner approve or reject items one by one?

## Answer

Prototype: [chosen.md](../prototypes/plan-approval/chosen.md) (local `.scratch`, not committed). Variants A (numbered list in chat) and B (checkbox file in Obsidian) were rejected.

- **Shape**: a short summary in chat (Courses changed, counts per section, rejected items skipped), then AskUserQuestion rounds in section order: Glosarios → Conceptos → Referencias oficiales → Afirmaciones sin fuente. Nothing is written until the last round is answered.
- **Item by item, always**: every item appears in a multiSelect question, 4 per question and 4 questions per round, paged ("Nuevos 1/3") across as many rounds as needed. No bulk "approve all".
- **Ties and clashes**: single-select questions with the proposed answer first, marked (Recomendado). Owner ties propose the earliest-changed Source Material per [Course Glossary format](05-course-glossary-format.md). Clashes offer candidate names plus "Rechazar el término", and "Other" covers a typed answer.
- **Cascade**: rejecting a term also drops its Concept; the Conceptos round lists only Concepts whose terms were approved.
- **Claims left without a source**: options are keep with the source struck through (Recomendado), back it with an Official Reference, or remove the claim.
- **Ejemplos round**: added after Conceptos by [Example conventions](07-example-conventions.md).
- **Rejections are remembered**: in a committed `compendium/sources/<course>/rejected.md`, one line per item (run time, item, Source Material, that file's last-change time). The next run skips the item unless that Source Material changes. A suggested reference is recorded under the Course whose run suggested it. `rejected.md` is a course meta file, so the Source Index and Source History ignore it.
