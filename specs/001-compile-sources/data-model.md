# Data Model: Compile Sources

All data lives in files. The exact formats are in [contracts/vault-formats.md](./contracts/vault-formats.md) (vault files) and [contracts/run-cache.md](./contracts/run-cache.md) (temporary files). Canonical terms come from [docs/GLOSSARY.md](../../docs/GLOSSARY.md).

## Course

- **Identity**: the folder name `<course>` directly under `compendium/sources/`.
- **Holds**: Source Material (any layout, plus `graded/`), `GLOSSARY.md`, `history.md`, `index.md` and `rejected.md`.
- **Rules**: A path argument must resolve to such a folder (FR-002). A Course is *changed* when its Source Material differs from its Source Index (FR-003). A folder with no `index.md` and at least one file is changed, because every file counts as added.

## Source Material file

- **Fields**: `path` (relative to the Course folder), `extension` (lowercase, without the dot; empty when the file has none), `size` (bytes), `last_change` (`YYYY-MM-DDTHH:MM:SS`, America/Costa_Rica, whole seconds), `graded` (true when the path starts with `graded/`).
- **Excluded**: `GLOSSARY.md`, `history.md`, `index.md` and `rejected.md` at the Course root, any path segment starting with `.`, and file names matching `~$*` (FR-008).
- **Fingerprint**: `(path, size, last_change)`, used for change detection, rejection checks and resume.

## Source Index (`index.md`)

- One row per Source Material file, sorted by path (byte order, `LC_ALL=C`).
- Written only by `sources-sync.sh` (US6-6).

## Change (output of the diff)

- **Kinds**: `added p`, `updated p` (same path, different size or last change), `renamed old → new`, `removed p`.
- **Rename rule**: one-to-one match on `(size, last_change)` between vanished and new paths (research R4). Moving a file into or out of `graded/` follows the same rule.
- **Order**: removed, renamed, updated, added. Within each kind, sorted by path.

## Source History (`history.md`)

- Append-only. The title `# Source History: <course>` is written once. Each changing run adds one heading `## YYYY-MM-DDTHH:MM-06:00` with one bullet per Change.
- **State**: a heading exists only for runs that synced the Course (sync is the last step, FR-009). A rebuild never writes a heading.

## Course Glossary entry

- **Fields**: Spanish term, English name, definition (1–2 Spanish sentences), optional `_Avoid_` list, Concept slug, area (`##` heading).
- **Owner**: exactly one Course per term (GLOSSARY-MAP notes). A term owned elsewhere becomes a relationship in `GLOSSARY-MAP.md`, never an entry.
- **Written by**: domain-modeling only, after approval (FR-011).

## Glossary relationship (in `GLOSSARY-MAP.md`)

- `**<Owner Course> → <Course>** (upstream: …; owner of `<Term>`: …)` in the domain-modeling format, with one `owner of` clause per shared term. It is added or extended when a later Course uses a term that another Course owns.

## Concept (`compendium/concepts/<slug>.md`)

- **Identity**: `slug`, in ASCII kebab-case, derived from the Spanish name. The English name goes in `aliases`.
- **Front matter**: `aliases`, `courses`, `tags` (area, plus `deleted-source` while any cited file is removed), `dependencies` (slugs), `links` (slugs), `created`, `updated`.
- **Body**: the fixed section order (FR-020). `## Discrepancias` appears only when there is a Discrepancy.
- **Claims**: each sentence or bullet carries at least one footnote. A footnote is a vault link to Source Material, an Official Reference, or an External Source with its disclaimer.
- **State transitions**:
  - new → written (approved in Conceptos).
  - written → updated (merged content: `courses` grows, `updated` is set, one Historial bullet per changed file, FR-022).
  - cited file removed → `deleted-source` tag, citation struck through with `(eliminada)` and `#deleted`. Claims left with no source go to the Afirmaciones sin fuente round.
  - rebuilt → structure only, `updated` is set, plus the bullet `Formato actualizado (<convención>)`.

## Discrepancy

- **Fields**: Concept slug, competing definition, source citation, kind (meaning, scope or assumptions).
- **Never from**: an External Source. A difference in notation or wording is not a Discrepancy.
- **Resolutions**: keep (default), swap, split (creates a second Concept), reject.

## Example (`compendium/examples/<name>.ipynb`)

- **Fields**: name (snake_case, English or Spanish, never renamed), Concepts (slugs), Fuentes (vault paths with page or slide), new libraries, `derived_from` (Graded Material path; this appears only in the plan and in Historial).
- **Cell structure**: title cell, imports-and-seed cell, idea sections, Resumen (FR-023).
- **State transitions**: proposed → approved → executed. If execution fails, the Example is not written and the failure is reported (FR-024). A "modificar" item changes an existing notebook in place.

## Derived Example

- An Example with `derived_from` set and `Ejemplo derivado` in its opening cell. It must pass the distance rules (FR-025, checked by `derived-check.sh`). When its graded file is removed, it stays and the Concept's Historial records the removal. When its graded file is updated, a "modificar" re-check item is proposed.

## Plan item

- **Key**: `<kind>:<id>` (research R9), unique in a run.
- **Fields**: section (Glosarios, Conceptos, Discrepancias, Ejemplos, Referencias oficiales, Afirmaciones sin fuente), Course, label (Spanish, short), description, sources (fingerprints), select mode (multi or single), options (single-select only), dependencies (for example, a Concept depends on its term, and an Example depends on its Concepts).
- **Rules**: rejecting an item drops the items that depend on it from later rounds (US3-5, US4-1). Items suppressed by `rejected-check.sh` are counted, not shown.

## Rejection record (row in `rejected.md`)

- **Fields**: run time, item key with label, Source Material path (or URL for an External Source), that file's last change (or `—`).
- **Rule**: an item is suppressed while every row for it matches the current fingerprint (research R9).

## Run cache

- **Identity**: `.cache/compile-sources/<YYYY-MM-DDTHHMM>/`.
- **State**: `state.json.step` moves through `diff → preflight → extract → read → merge → plan → write → glossary → sync → done`. A rebuild moves through `check → plan → write → glossary → sync → done`.
- **Lifecycle**: created at start (or reused when resuming), deleted after `done`, kept on any failure.

## Run report

- **Per Course**: files changed (vault paths), Examples that failed (with the error's last line), items rejected, files with no outline, rebuild flags (sections left out, content placed under the closest section), and Courses skipped (rebuild with unsynced changes).
