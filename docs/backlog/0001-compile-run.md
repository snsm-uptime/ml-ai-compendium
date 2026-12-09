---
spec: specs/001-compile-sources
---

# Compile Sources

Context: [Compendium](../../GLOSSARY-MAP.md)

Compile Sources is an owner-only project skill, `/compile-sources [<course folder>]`. It brings the compendium vault (`compendium/`) up to date with the Source Material that changed in one Course or in all of them. It updates each changed Course's Source History and Source Index, its Course Glossary, and the Concepts and Examples the owner approves. Every predictable step is a script in `scripts/`: `sources-changed.sh`, `sources-diff.sh`, `sources-sync.sh`, `extract.sh`, `example-run.sh`, `rejected-check.sh` and `compile-preflight.sh`. Agents do the reading, proposing and writing. Temporary files live in the gitignored `.cache/compile-sources/<run-time>/`; the folder is deleted when a run succeeds and kept when it fails. A run never commits. It ends with a report per Course listing files changed, Examples that failed and items rejected.

Decisions behind this item: `.scratch/compile-run/map.md` (local) and `docs/research/source-material-extraction.md`.

## User stories

### Source History and Source Index sync (P1)

**Given** a Course folder `compendium/sources/<course>/` whose files differ from its Source Index **When** the owner runs `/compile-sources` with no argument **Then** `sources-changed.sh` reports that Course as changed, and Courses whose files match their Source Index are not touched.

**Given** the owner passes a path that is not a Course folder inside `compendium/sources/` **When** Compile Sources starts **Then** it stops with an error and changes nothing.

**Given** a changed Course **When** Compile Sources starts on it **Then** `sources-diff.sh` lists added, updated, renamed and removed files in Source History bullet format and writes nothing. `compile-preflight.sh` checks only the tools needed for the changed file formats and stops, printing install commands, if any is missing. Python tools are installed through `uv`, never globally.

**Given** a changed Course whose approved Concepts and Examples have been written **When** the run finishes that Course **Then** `sources-sync.sh` appends one heading `## YYYY-MM-DDTHH:MM-06:00` (run time, `America/Costa_Rica`) to `sources/<course>/history.md`. Under it goes one bullet per change: `` - added `p` ``, `` - updated `p` `` (size or change time differs), `` - renamed `old` → `new` `` or `` - removed `p` ``, with paths relative to the Course folder. The first run writes the `# Source History: <course>` title.

**Given** exactly one vanished file and exactly one new file with the same size and change time **When** the diff runs **Then** it records one rename, and any other case is recorded as removed plus added. Moving a file into or out of `graded/` is a rename.

**Given** a sync **When** `index.md` is written **Then** it is a table `Path` (backticked, relative) | `Extension` | `Size` (bytes) | `Last change` (`YYYY-MM-DDTHH:MM:SS`, matching `ls --time-style=+%Y-%m-%dT%H:%M:%S`), sorted by path. Graded Material is listed like any other file, and nothing describes its content. The Course's `GLOSSARY.md`, `history.md`, `index.md`, `rejected.md`, dotfiles and `~$*` lock files are excluded from both files.

**Given** a run that stops partway through a Course **When** the owner runs Compile Sources again **Then** that Course is still reported as changed, because sync runs last. **Given** a Course where the owner rejected every item **Then** it is still synced. **Given** no changes **Then** neither file is touched.

Tests:
- `sources-changed reports only Courses whose files differ from their Source Index`
- `compile-sources rejects a path outside compendium/sources`
- `sources-diff prints added, updated, renamed and removed bullets and writes nothing`
- `sources-diff records a rename only for a unique size and change-time match`
- `moving a file into graded/ is recorded as a rename`
- `sources-sync appends one Costa Rica-time heading per changing run`
- `sources-sync writes the first-run Source History title`
- `Source Index table matches ls output and is sorted by path`
- `Source Index and Source History exclude course meta files, dotfiles and lock files`
- `a run with no changes leaves history.md and index.md untouched`
- `a run interrupted before sync leaves the Course marked as changed`
- `compile-preflight checks only tools needed by the changed formats and prints install commands`

### Course Glossary refresh (P2)

**Given** Source Material that introduces a new ML or AI term **When** the run builds its plan **Then** it drafts a Course Glossary entry: `**<Spanish term>** (<English name>):`, a one- or two-sentence Spanish definition, `_Avoid_:` only when a real synonym exists, and `Concepto: [[concepts/<slug>]]`. Entries are grouped under `##` area headings (the Concept's area tag) and sorted alphabetically within each. The draft is shown as the Glosarios section of the plan and written through domain-modeling only after approval, together with its Concept.

**Given** a term already owned by another Course **When** a later Course's Source Material uses it **Then** the later Course Glossary does not define it. The run adds or extends the `**<Owner Course> → <Course>**` relationship in `GLOSSARY-MAP.md`, adds the Course to the Concept's `courses`, and merges the new content into the existing Concept.

**Given** two Courses that introduce the same new term in one run **When** the plan is built **Then** it proposes as owner the Course whose Source Material containing the term has the earliest last change in its Source Index, marked (Recomendado), and the owner may pick otherwise.

**Given** a term that clashes (owned elsewhere with another meaning, overloaded, or listed under `_Avoid_`) **When** the plan is built **Then** it appears as a single-select question offering candidate names plus "Rechazar el término".

**Given** a Source Material file that is removed **When** the run handles it **Then** the glossary entry stays unchanged and the Concept carries the `deleted-source` tag.

Tests:
- `new term is drafted in Spanish with English name, definition and Concepto link`
- `glossary entries are grouped by area and sorted alphabetically`
- `glossary is written only after approval and only through domain-modeling`
- `term owned by another Course becomes a GLOSSARY-MAP relationship, not an entry`
- `ownership tie proposes the earliest-changed Source Material's Course`
- `clashing term is asked as a single-select question with a reject option`
- `removed source leaves the glossary entry unchanged`

### Plan approval and Concepts (P3)

**Given** added or updated Source Material **When** the run reads it **Then** `extract.sh` uses the tool for each format: pdftotext page by page (plus the model's own page reading for math pages) for PDF, pandoc for docx (equations as TeX, cited by heading), openpyxl for xlsx (`Sheet!A1`), markitdown for pptx (slide numbers and notes), LibreOffice to turn ppt into PDF, and `Read` for ipynb, py, md, txt and images. Positions are kept in the extracted text.

**Given** the extracted text of all changed Courses **When** reading starts **Then** the main session starts reading batches in parallel. Small files of a Course are grouped up to about 60k tokens. A large file is cut by PDF bookmarks, then headings, then subheadings, then ranges of up to 20 pages or slides; a file with no usable outline gets fixed ranges and the report says so. Each batch reader gets the Course Glossary, the existing Concept slugs and the file outline. An updated large file is read again in full.

**Given** a Course with more than one reading batch **When** the batches finish **Then** a script groups candidate Concepts by slug or English name, and one merger subagent per Course settles near-duplicates, combines citations and flags candidate Discrepancies against each touched Concept's Definición. The main session then merges across Courses, checking owner ties, clashes, Discrepancies between Courses and `rejected.md` (via `rejected-check.sh`).

**Given** a merged proposal **When** the plan is shown **Then** the chat gets a short summary (Courses changed, counts per section, rejected items skipped). Then AskUserQuestion rounds go through Glosarios → Conceptos → Discrepancias → Ejemplos → Referencias oficiales → Afirmaciones sin fuente. Every item is shown in a multiSelect question, 4 per question and 4 questions per round, paged ("Nuevos 1/3"), with no bulk approve. Nothing is written until the last round is answered.

**Given** the owner rejects a term **Then** its Concept is dropped from the Conceptos round. **Given** any rejection **Then** one line (run time, item, Source Material, that file's last change) is added to the committed `compendium/sources/<course>/rejected.md`. The item is not proposed again until that Source Material changes.

**Given** a Discrepancy (a difference in meaning, scope or assumptions, never notation or wording) **When** the Discrepancias round asks about it **Then** the options are: keep the current Definición and add the new one to Discrepancias (Recomendado); swap them; split into two Concepts; or reject. The default Definición comes from the owner Course of the term, then the earliest Source Material. Official References never take the Definición by default, and External Sources never count as Discrepancies.

**Given** a claim whose only source was removed **When** the Afirmaciones sin fuente round asks about it **Then** the options are: keep it with the source struck through (Recomendado), back it with an Official Reference, or remove the claim.

**Given** approved Concepts **When** a writer subagent per Course writes them to `compendium/concepts/<slug>.md` **Then** each has front matter `aliases` (English name), `courses`, `tags` (area, plus `deleted-source` while any cited file is removed), `dependencies`, `links`, `created` and `updated` as `YYYY-MM-DDTHH:MM-06:00`. The body is in Spanish: `# <name>`, a one-line `>` summary, `> [!abstract] Definición`, `## Intuición`, `## Formalización`, `## Notación` (a table with one column per Course when symbols differ), `## Discrepancias` (only when there is one), `## Casos de uso`, `## Ejemplos`, `## Relacionados`, `## Historial`, then footnotes.

**Given** a citation **Then** it is a footnote with an absolute-in-vault Obsidian link without `.md` (`[[sources/<course>/<file>#page=N]]` for PDFs). Content from an External Source carries `⚠️ Fuente externa (no provista por el dueño): <ref>` in its footnote only. A removed source's link is struck through, marked `(eliminada)` and tagged `#deleted`.

**Given** an update merged into an existing Concept **Then** `## Historial` gets one dated bullet naming the changed file from Source History, and the footnotes carry no change notes.

Tests:
- `extract.sh picks the tool for each format and keeps page, slide or cell positions`
- `small files are grouped into reading batches up to the token budget`
- `large file is split by bookmarks, then headings, then 20-page ranges`
- `batch reader receives Course Glossary, Concept slugs and file outline`
- `merger runs only for Courses with more than one batch`
- `plan rounds run in section order with 4 items per question and paging`
- `nothing is written before the last plan round is answered`
- `rejecting a term drops its Concept`
- `rejected item is skipped until its Source Material changes`
- `Discrepancias round offers keep, swap, split and reject`
- `External Source content never becomes a Discrepancy`
- `Concept file follows the section order and front matter of the Concept template`
- `Notación becomes a per-Course table when symbols differ`
- `External Source disclaimer appears only in the footnote`
- `removed source is struck through, tagged #deleted and adds deleted-source`
- `merged update adds one dated Historial bullet`

### Examples and Derived Examples (P4)

**Given** an approved Concept that calls for code **When** the plan is built **Then** the Ejemplos round lists each Example with its notebook name, its Concepts, nuevo or modificar, any new library, and `derivado de graded/<file>` for a Derived Example. Rejecting a Concept drops its Examples, and rejected Examples go to `rejected.md`.

**Given** an approved Example **When** the writer subagent writes `compendium/examples/<name>.ipynb` **Then** its cells are: a Spanish title cell with **Conceptos** (name plus slug) and **Fuentes** (vault paths with page or slide); one code cell with all imports and a fixed random seed; one section per idea in Spanish markdown (LaTeX allowed) with short English code; and a closing **Resumen** cell tying results back to each Concept.

**Given** the root `uv` project (`pyproject.toml` with an `examples` dependency group, committed `uv.lock`, `.python-version` 3.12) **When** an Example needs a new library **Then** it is added with `uv add --group examples` and was shown in the plan. Data is generated in the notebook with the seed, then taken from library datasets, then from small committed files (≤ 1 MB) in `compendium/assets/data/` with an origin line in its `README.md`. Source Material data is referenced by path, never copied.

**Given** a written or changed Example **When** `example-run.sh` runs it with `uv run jupyter nbconvert --execute --inplace` **Then** it is kept with outputs and stripped of execution counts and kernel metadata. A failing Example is not written, and the failure appears in the report.

**Given** Graded Material **When** a Derived Example is built from it **Then** it keeps only the Concept the graded item tests. Every name, variable, story context, value and dataset is replaced, no sentence of the question or solution is reused or paraphrased line by line, and the final results differ. The opening cell says `Ejemplo derivado`. The graded file name appears only in the plan and in the Concept's Historial (`Ejemplo derivado de graded/<file>`), and Graded Material data is never used.

**Given** a non-graded Course notebook **Then** its code is rewritten, not copied (short idioms are fine), and the notebook is listed under Fuentes.

**Given** new material with a different setting, model or dataset **Then** it gets a new Example. An existing Example is modified only for a fix or a short variation of the same setup, and is never split or renamed.

**Given** a graded file that is removed **Then** its Derived Example stays and the Concept's Historial records the removal. **Given** a graded file that is updated **Then** the plan proposes re-checking the Derived Example against the distance rules as a "modificar" item.

Tests:
- `Ejemplos round lists notebook, Concepts, nuevo or modificar, new libraries and graded origin`
- `rejecting a Concept drops its Examples`
- `Example has title, imports-and-seed, sections and Resumen cells in order`
- `new library is added to the examples group and shown in the plan`
- `executed Example keeps outputs and strips counts and kernel metadata`
- `failing Example is not written and is reported`
- `Derived Example never names its Graded Material and shares no names, values or results`
- `Graded Material data is never used in an Example`
- `updated graded file proposes a modificar re-check of its Derived Example`
- `removed graded file keeps the Derived Example and records it in Historial`

### Rebuild after a format change (P5)

**Given** a changed convention (Concept template, Example conventions, Course Glossary format or Source Index format) and no changed Source Material **When** the owner runs `/compile-sources --rebuild [<course folder>]` **Then** every Concept, Example, Course Glossary and Source Index of that Course, or of all Courses, is restructured to the current conventions without reading any Source Material. Source History and `rejected.md` are not touched, and no Source History heading is written.

**Given** a Course with unsynced Source Material changes **When** it is named for a rebuild **Then** the rebuild refuses and tells the owner to run `/compile-sources <course>` first. **When** no Course is named **Then** that Course is skipped and named in the report.

**Given** a rebuild **When** it starts **Then** the main session shows a chat summary (the convention that changed, file counts per Course) and one single-select question: "Reconstruir N archivos" (Recomendado) or "Cancelar". The owner reviews the result with `git diff`.

**Given** a Concept or Example with owner edits **When** a writer subagent per Course rebuilds it **Then** only structure changes: section order, heading names, formats (for example a list becoming a Notación table) and front matter keys. No claim, citation or Historial bullet is reworded, added or removed. Content that fits no section stays under the closest one and the file is flagged in the report. A section that only Source Material could fill (for example `## Discrepancias`) is left out and listed in the report.

**Given** a rebuilt Concept **Then** its `updated` is set and `## Historial` gets one dated bullet `Formato actualizado (<convención>)`. **Given** a rebuilt Example **Then** `example-run.sh` runs it. On failure the original file is left untouched and the failure is reported.

**Given** a rebuilt Course Glossary **Then** its entries are restructured without changing their wording and written through domain-modeling after the confirm. **Given** a rebuilt Source Index **Then** `sources-sync.sh` rewrites it without adding a Source History heading.

Tests:
- `rebuild reads no Source Material`
- `rebuild refuses a named Course with pending Source Material changes`
- `rebuild without a Course skips and reports Courses with pending changes`
- `rebuild asks one confirm question and writes nothing on Cancelar`
- `rebuild preserves every claim, citation and Historial bullet`
- `rebuild leaves out sections that need Source Material and reports them`
- `rebuilt Concept gets a Formato actualizado Historial bullet and new updated date`
- `rebuilt Example that fails keeps its original file`
- `rebuild rewrites the Source Index without a Source History heading`

### Vault layout and run hygiene (P6)

**Given** the repo **Then** `compendium/` is the Obsidian vault holding `concepts/`, `examples/`, `assets/` and `sources/<course>/` (with `GLOSSARY.md`, `history.md`, `index.md`, `rejected.md` and a gitignored `graded/`). `GLOSSARY-MAP.md`, `docs/`, `scripts/` and tooling stay outside the vault, and `GLOSSARY-MAP.md` links Course Glossaries as `./compendium/sources/<course>/GLOSSARY.md`. Obsidian links are absolute-in-vault without `.md`. `compendium/.obsidian/` is committed except `workspace*.json` and `cache`. Concept-owned images go in `compendium/assets/` as `<concept-file-name>-<what>.png`.

**Given** any run **When** it ends **Then** no commit was made, the report per Course lists files changed, Examples that failed and items rejected, and `.cache/compile-sources/<run-time>/` is deleted on success and kept on failure. The agent never writes `index.md` or `history.md` by hand.

Tests:
- `graded/ is gitignored and shown locally in the vault`
- `.obsidian workspace and cache files are ignored`
- `run makes no commits and prints a per-Course report`
- `run cache is deleted on success and kept on failure`

## Unknown terms

- `Reading batch`: needs domain-modeling (the Large Source Material decision kept it out of the glossary on purpose; confirm)
- `Rebuild`: needs domain-modeling (the Rebuild after format change decision kept it as a Compile Sources option with no term; the Compile Sources definition only mentions changed Source Material)
