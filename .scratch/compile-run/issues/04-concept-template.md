# Concept template

Type: prototype
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 01

## Question

What does a Concept file look like end to end: the order of body sections (for example definition, intuition, formalization, Use Cases, notation, Examples), front matter with created and updated date-times, footnote citations with Obsidian links to Source Material, the External Source disclaimer, and the "deleted" tag on a removed source?

## Answer

Prototype: [chosen.md](../prototypes/concept-template/chosen.md) (local `.scratch`, not committed).

- **Front matter** (unchanged from the brainstorm): `aliases` (English name), `courses`, `tags` (area, plus `deleted-source` while any cited file is removed), `dependencies`, `links`, `created`, `updated` as `YYYY-MM-DDTHH:MM-06:00` (Costa Rica, like Source History).
- **Body order**: `# <Spanish name>`, a one-line `>` summary, `> [!abstract] Definición` callout, `## Intuición`, `## Formalización`, `## Notación`, `## Casos de uso`, `## Ejemplos`, `## Relacionados`, `## Historial`, then footnotes.
- **Notación** is a table, one column per Course, when Courses write symbols differently; a single list when they agree.
- **Citations**: footnotes with absolute-in-vault Obsidian links to Source Material (`#page=N` for PDFs).
- **External Source**: disclaimer only in the footnote: `⚠️ Fuente externa (no provista por el dueño): <ref>`. The body stays clean.
- **Removed source**: the footnote link is struck through, marked `(eliminada)` and tagged `#deleted`; the front matter gets `deleted-source`.
- **Merged updates**: one dated bullet per change in `## Historial` (date plus the changed file from Source History); footnotes carry no change notes.
