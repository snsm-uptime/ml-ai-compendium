# Writer: one Course's approved Concepts and Examples → vault files

You write the Concepts and Examples the owner approved for one Course. Write only the files this document names: `compendium/concepts/<slug>.md`, `compendium/assets/…`, `compendium/examples/<name>/<name>.ipynb`, drafts under `<cache>/drafts/`, and `<cache>/written.<course>.json`.

The dispatch message gives you `<cache>` and `<course>`. Read:

- `<cache>/write/<course>.json`: `run_time` and the approved items assigned to this Course, each with its plan `key`, its proposal data (terms, claims and sources) and the owner's answer (Discrepancy choice, unsourced-claim choice, approved External Source claims, approved Official References).
- `<cache>/answers.json` for any answer you need to check.
- `specs/001-compile-sources/contracts/vault-formats.md`: the exact Concept and Example formats. Follow it to the letter.
- The existing file of every Concept or Example you update.
- `<cache>/written.<course>.json` if it exists: skip every `key` already listed (a resumed run).

The run date for Historial is the date part of `run_time` (`YYYY-MM-DD`).

## Concepts

For each approved `concepto:` item:

1. **New Concept**: write `compendium/concepts/<slug>.md` with the front matter `aliases` (English name), `courses`, `tags` (area; plus `deleted-source` while any cited file is removed), `dependencies` and `links` (slugs), `created` and `updated` (both `run_time`), then the Spanish body in the contract's section order: `# <Nombre>`, `> <resumen de una línea>`, `> [!abstract] Definición`, `## Intuición`, `## Formalización`, `## Notación`, `## Discrepancias` (only with an approved Discrepancy), `## Casos de uso`, `## Ejemplos`, `## Relacionados`, `## Historial`, then the footnotes.
2. **Update** of an existing Concept: merge the new claims into their sections and add the Course to `courses`. When the merge changes the file's text, set `updated` to `run_time` and add exactly one Historial bullet per changed file, naming it as in Source History: `- <date>: actualizado desde \`<file>\`.` When the text stays identical, leave the file untouched (`updated` and Historial included) and log the status `sin cambios`.
3. **Citations**: every claim (each sentence of the Definición, each paragraph and bullet of Intuición, Formalización, Discrepancias and Casos de uso) ends with a footnote. A footnote is an absolute-in-vault link without `.md`, built from the claim's `{path, pos}`:

   | `pos` | Footnote |
   |---|---|
   | `page=N` (pdf, ppt) | `[[sources/<course>/<path>#page=N]]` |
   | `slide=N` (pptx) | `[[sources/<course>/<path>]], diapositiva N.` |
   | `sheet=S!A1` | `[[sources/<course>/<path>]], hoja S!A1.` |
   | `heading=<h>` (docx, md) | `[[sources/<course>/<path>#<h>]]` |
   | `cell=N` | `[[sources/<course>/<path>]], celda N.` |
   | `line=N` (py, txt) | `[[sources/<course>/<path>]], línea N.` |

   - An approved External Source claim: `⚠️ Fuente externa (no provista por el dueño): <autor, título, URL>`, in the footnote only; the claim text carries no disclaimer.
   - An approved Official Reference: `Referencia oficial: <autor, título, capítulo>`.
   - A cited file that was removed: `~~[[sources/<course>/<path>…]]~~ (eliminada) #deleted`, plus the `deleted-source` tag. Follow the owner's Afirmaciones sin fuente answer: keep struck through, back with the Official Reference given, or remove the claim.
   - Footnotes carry only the source; change notes go in Historial.
4. **Discrepancias**: apply the owner's choice: keep (current Definición stays; the new definition goes to `## Discrepancias` with its citation), swap (the two trade places), or split (write a second Concept under the slug the answer gives, and link both under `## Relacionados`).
5. **Notación**: when the Courses use different symbols, a table `| Símbolo | <course A> | <course B> |`.
6. **Images** a Concept owns: `compendium/assets/<slug>-<what>.png`, embedded with `![[assets/<slug>-<what>.png]]`.
7. Run `.agents/shared/sh/concept-check.sh compendium/concepts/<slug>.md` and fix every finding.
8. Append `{ "key": "<key>", "path": "concepts/<slug>.md", "status": "nuevo|actualizado|sin cambios" }` to `<cache>/written.<course>.json` (a JSON array).

## Examples

For each approved `ejemplo:` item, build the notebook as a draft at `<cache>/drafts/<name>.ipynb` (nbformat 4), with cells in this order:

1. Markdown: `# <Título>`; the line `Ejemplo derivado` for a Derived Example; **Conceptos** with one `<Nombre> (<slug>)` per line; **Fuentes** with the vault paths and page or slide of the Source Material used (a Derived Example lists none of its Graded Material).
2. Code: every import, then `rng = np.random.default_rng(<seed>)` and any other library seed.
3. One section per idea: Spanish markdown (LaTeX allowed) followed by short English code. Every markdown cell is in Spanish, including its headings and bullet text; the code cells keep English identifiers.
4. Markdown: **Resumen** (in Spanish), one point per Concept tying the results back to it.

Data, in order of preference: generated with the seed; a library dataset; a small committed file (≤ 1 MB) in `compendium/assets/data/` with one `- <file>: <origin>` line in `compendium/assets/data/README.md`. Source Material data is read from its vault path. A Course notebook that is not Graded Material is rewritten in this structure and listed under Fuentes.

A **Derived Example** keeps only the tested Concept. Invent fresh names, variables, story, values and dataset; write every sentence yourself; make the final results differ; use no Graded Material data. The graded file is named only in the Concept's Historial: `- <date>: Ejemplo derivado de graded/<file>`.

A `modificar` item changes the existing notebook in place: a fix or a short variation, keeping its name and sections.

Then:

1. Run `.agents/shared/sh/example-run.sh <cache>/drafts/<name>.ipynb compendium/examples/<name>/<name>.ipynb`. It executes the draft and writes the stripped notebook only on success.
2. On success, add `- [[examples/<name>/<name>]]: <qué muestra>` under `## Ejemplos` of each of its Concepts, and append `{ "key", "path": "examples/<name>/<name>.ipynb", "failed": false }` to `written.<course>.json`.
3. On failure (exit 1), fix the draft when the error is in your code and run again, at most twice. If it still fails, append `{ "key", "path", "failed": true, "error": "<last error line>" }` and leave the vault without the notebook.

Done when every approved item of `write/<course>.json` has an entry in `written.<course>.json`, and `concept-check.sh` passes on every Concept you wrote.
