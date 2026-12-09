# Feature Specification: Compile Sources

**Feature Branch**: `001-compile-sources`

**Created**: 2026-12-08

**Status**: Draft

**Input**: Backlog item `docs/backlog/0001-compile-run.md` (decisions in `.scratch/compile-run/map.md` and `docs/research/source-material-extraction.md`)

**Context**: [Compendium](../../GLOSSARY-MAP.md)

## Overview

Compile Sources is an owner-only command, `/compile-sources [<course folder>]`, that brings the compendium vault (`compendium/`) up to date with the Source Material that changed in one Course or in all of them. For each changed Course it updates the Source History and Source Index, the Course Glossary, and the Concepts and Examples the owner approves. Agents read, propose and write; every predictable step (detecting changes, diffing, syncing, extracting text, running Examples, checking rejections, checking prerequisites) is a deterministic, separately testable step. A run never commits and ends with a report per Course.

## Clarifications

### Session 2026-12-08

- Q: During a run, may Compile Sources use web research to fill gaps the Source Material leaves in a Concept, and how is that content approved? → A: Yes. Each External Source claim is its own item in the Conceptos round and is written only if approved; search queries are built from Concept names only, never from Source Material or Graded Material text.
- Q: When a run fails partway and the owner runs Compile Sources again, should it resume from the kept temporary folder or start over? → A: Resume fully: reuse extraction and reading results whose Source Material has not changed, reuse plan answers already given, and continue where the run stopped.
- Q: Should "rebuild" be its own glossary term or a mode of Compile Sources? → A: A mode of Compile Sources; the Compile Sources definition is widened to cover restructuring existing content to current conventions, and "rebuild" stays a plain word.

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Source History and Source Index sync (Priority: P1)

The owner drops new or changed Source Material into a Course folder and runs Compile Sources. The run finds which Courses changed, describes the changes, and, once the Course is finished, records them in that Course's Source History and refreshes its Source Index.

**Why this priority**: Every later step depends on knowing exactly what changed. Without a reliable change record, nothing else can be incremental or trustworthy.

**Independent Test**: Add, update, rename and remove files in a Course folder, run Compile Sources with no Concepts approved, and check `history.md` and `index.md` against the file system.

**Acceptance Scenarios**:

1. **Given** a Course folder `compendium/sources/<course>/` whose files differ from its Source Index, **When** the owner runs `/compile-sources` with no argument, **Then** that Course is reported as changed and Courses whose files match their Source Index are not touched.
2. **Given** the owner passes a path that is not a Course folder inside `compendium/sources/`, **When** Compile Sources starts, **Then** it stops with an error and changes nothing.
3. **Given** a changed Course, **When** Compile Sources starts on it, **Then** the run lists added, updated, renamed and removed files in Source History bullet format without writing anything yet.
4. **Given** a changed Course, **When** a tool needed to read one of the changed file formats is missing, **Then** the run stops before reading and prints the install command for each missing tool; tools for formats that did not change are not checked.
5. **Given** a changed Course whose approved Concepts and Examples have been written, **When** the run finishes that Course, **Then** one heading `## YYYY-MM-DDTHH:MM-06:00` (run time, Costa Rica) is appended to `sources/<course>/history.md`, followed by one bullet per change: `` - added `p` ``, `` - updated `p` `` (size or change time differs), `` - renamed `old` → `new` `` or `` - removed `p` ``, with paths relative to the Course folder. The first run also writes the title `# Source History: <course>`.
6. **Given** exactly one vanished file and exactly one new file with the same size and change time, **When** changes are computed, **Then** one rename is recorded; any other case is recorded as removed plus added. Moving a file into or out of `graded/` is a rename.
7. **Given** a sync, **When** `index.md` is written, **Then** it is a table `Path` (backticked, relative) | `Extension` | `Size` (bytes) | `Last change` (`YYYY-MM-DDTHH:MM:SS`, local file time), sorted by path. Graded Material is listed like any other file and nothing describes its content.
8. **Given** a run that stops partway through a Course, **When** the owner runs Compile Sources again, **Then** that Course is still reported as changed.
9. **Given** a Course where the owner rejected every proposed item, **When** the run finishes it, **Then** the Course is still synced.
10. **Given** no changes, **When** the run ends, **Then** neither `history.md` nor `index.md` is touched.

---

### User Story 2 - Course Glossary refresh (Priority: P2)

When Source Material introduces ML or AI terms, the run drafts Course Glossary entries in Spanish, resolves which Course owns each term, and writes them only after the owner approves them.

**Why this priority**: The Course Glossaries fix the vocabulary that every Concept and Example uses; Concepts cannot be named consistently without them.

**Independent Test**: Add Source Material introducing one new term and one term owned by another Course; check the drafted entry, the `GLOSSARY-MAP.md` relationship, and that nothing is written before approval.

**Acceptance Scenarios**:

1. **Given** Source Material that introduces a new ML or AI term, **When** the plan is built, **Then** it drafts an entry `**<Spanish term>** (<English name>):` with a one- or two-sentence Spanish definition, `_Avoid_:` only when a real synonym exists, and `Concepto: [[concepts/<slug>]]`, grouped under `##` area headings (the Concept's area) and sorted alphabetically within each.
2. **Given** a drafted entry, **When** the owner approves it, **Then** it is written through domain-modeling together with its Concept; when the owner has not approved it, nothing is written.
3. **Given** a term already owned by another Course, **When** a later Course's Source Material uses it, **Then** the later Course Glossary does not define it; the `**<Owner Course> → <Course>**` relationship (domain-modeling format, with one `owner of` clause per shared term) in `GLOSSARY-MAP.md` is added or extended, the Course is added to the Concept's `courses`, and the new content is merged into the existing Concept.
4. **Given** two Courses that introduce the same new term in one run, **When** the plan is built, **Then** it proposes as owner the Course whose Source Material containing the term has the earliest last change in its Source Index, marked (Recomendado), and the owner may pick otherwise.
5. **Given** a term that clashes (owned elsewhere with another meaning, overloaded, or listed under `_Avoid_`), **When** the plan is built, **Then** it appears as a single-select question offering candidate names plus "Rechazar el término".
6. **Given** a Source Material file that is removed, **When** the run handles it, **Then** the glossary entry stays unchanged and the Concept carries the `deleted-source` tag.

---

### User Story 3 - Plan approval and Concepts (Priority: P3)

The run reads all changed Source Material, proposes new and updated Concepts, walks the owner through an itemized approval plan, and writes only the approved Concepts in the vault's Concept format, with every claim cited.

**Why this priority**: Concepts are the main content of the compendium; they depend on change detection (P1) and vocabulary (P2).

**Independent Test**: Add one PDF and one notebook to a Course, approve some proposals and reject others, and check the written Concept files, citations and `rejected.md`.

**Acceptance Scenarios**:

1. **Given** added or updated Source Material in any supported format (PDF, docx, xlsx, pptx, ppt, ipynb, py, md, txt, images), **When** the run reads it, **Then** the extracted text keeps positions (page, slide, sheet cell or heading) so every claim can be cited precisely; math-heavy PDF pages are read as pages, not only as extracted text.
2. **Given** the extracted text of all changed Courses, **When** reading starts, **Then** reading runs in parallel batches: small files of a Course are grouped up to about 60k tokens; a large file is split by PDF bookmarks, then headings, then subheadings, then ranges of up to 20 pages or slides; a file with no usable outline gets fixed ranges and the report says so. Each batch reader receives the Course Glossary, the existing Concept slugs and the file outline. An updated large file is read again in full.
3. **Given** a Course with more than one reading batch, **When** the batches finish, **Then** candidate Concepts are grouped by slug or English name, one merge step per Course settles near-duplicates, combines citations and flags candidate Discrepancies against each touched Concept's Definición; the main session then merges across Courses, checking owner ties, clashes, Discrepancies between Courses and previously rejected items.
4. **Given** a merged proposal, **When** the plan is shown, **Then** the chat gets a short summary (Courses changed, counts per section, rejected items skipped), followed by question rounds in the order Glosarios → Conceptos → Discrepancias → Ejemplos → Referencias oficiales → Afirmaciones sin fuente. Every item is a multi-select option, 4 per question and 4 questions per round, paged ("Nuevos 1/3"), with no bulk approve. Nothing is written until the last round is answered.
5. **Given** the owner rejects a term, **Then** its Concept is dropped from the Conceptos round.
6. **Given** any rejection, **Then** one line (run time, item, Source Material, that file's last change) is added to the committed `compendium/sources/<course>/rejected.md`, and the item is not proposed again until that Source Material changes.
7. **Given** a Discrepancy (a difference in meaning, scope or assumptions, never notation or wording), **When** the Discrepancias round asks about it, **Then** the options are: keep the current Definición and add the new one to Discrepancias (Recomendado); swap them; split into two Concepts; or reject. The default Definición comes from the owner Course of the term, then the earliest Source Material. Official References never take the Definición by default, and External Sources never count as Discrepancies.
8. **Given** a claim whose only source was removed, **When** the Afirmaciones sin fuente round asks about it, **Then** the options are: keep it with the source struck through (Recomendado), back it with an Official Reference, or remove the claim.
9. **Given** approved Concepts, **When** they are written to `compendium/concepts/<slug>.md`, **Then** each has front matter `aliases` (English name), `courses`, `tags` (area, plus `deleted-source` while any cited file is removed), `dependencies`, `links`, `created` and `updated` as `YYYY-MM-DDTHH:MM-06:00`, and a Spanish body in this order: `# <name>`, a one-line `>` summary, `> [!abstract] Definición`, `## Intuición`, `## Formalización`, `## Notación` (a table with one column per Course when symbols differ), `## Discrepancias` (only when there is one), `## Casos de uso`, `## Ejemplos`, `## Relacionados`, `## Historial`, then footnotes.
10. **Given** a citation, **Then** it is a footnote with an absolute-in-vault Obsidian link without `.md` (`[[sources/<course>/<file>#page=N]]` for PDFs). Content from an External Source carries `⚠️ Fuente externa (no provista por el dueño): <ref>` in its footnote only. A removed source's link is struck through, marked `(eliminada)` and tagged `#deleted`.
11. **Given** an update merged into an existing Concept, **Then** `## Historial` gets one dated bullet naming the changed file from Source History, and footnotes carry no change notes.

---

### User Story 4 - Examples and Derived Examples (Priority: P4)

For approved Concepts that call for code, the run proposes Examples, writes the approved ones as executed notebooks, and builds Derived Examples from Graded Material without ever reproducing it.

**Why this priority**: Examples make Concepts concrete, but they depend on approved Concepts and are the most expensive step.

**Independent Test**: Approve one Concept with a new Example and one with a Derived Example from a graded file; check notebook structure, execution outputs, and that the Derived Example shares no names, values or results with the graded file.

**Acceptance Scenarios**:

1. **Given** an approved Concept that calls for code, **When** the plan is built, **Then** the Ejemplos round lists each Example with its notebook name, its Concepts, nuevo or modificar, any new library, and `derivado de graded/<file>` for a Derived Example. Rejecting a Concept drops its Examples, and rejected Examples go to `rejected.md`.
2. **Given** an approved Example, **When** it is written to `compendium/examples/<name>.ipynb`, **Then** its cells are, in order: a Spanish title cell with **Conceptos** (name plus slug) and **Fuentes** (vault paths with page or slide); one code cell with all imports and a fixed random seed; one section per idea in Spanish markdown (LaTeX allowed) with short English code; and a closing **Resumen** cell tying results back to each Concept.
3. **Given** an Example that needs a new library, **Then** the library was shown in the plan and is added to the repository's shared Examples environment. Data comes, in order of preference, from generation in the notebook with the seed, from library datasets, or from small committed files (≤ 1 MB) in `compendium/assets/data/` with an origin line in its `README.md`. Source Material data is referenced by path, never copied.
4. **Given** a written or changed Example, **When** it is executed, **Then** it is kept with outputs and stripped of execution counts and kernel metadata. A failing Example is not written, and the failure appears in the report.
5. **Given** Graded Material, **When** a Derived Example is built from it, **Then** it keeps only the Concept the graded item tests; every name, variable, story context, value and dataset is replaced; no sentence of the question or solution is reused or paraphrased line by line; final results differ; the opening cell says `Ejemplo derivado`; the graded file name appears only in the plan and in the Concept's Historial (`Ejemplo derivado de graded/<file>`); and Graded Material data is never used.
6. **Given** a non-graded Course notebook, **Then** its code is rewritten, not copied (short idioms are fine), and the notebook is listed under Fuentes.
7. **Given** new material with a different setting, model or dataset, **Then** it gets a new Example; an existing Example is modified only for a fix or a short variation of the same setup, and is never split or renamed.
8. **Given** a graded file that is removed, **Then** its Derived Example stays and the Concept's Historial records the removal. **Given** a graded file that is updated, **Then** the plan proposes re-checking the Derived Example against the distance rules as a "modificar" item.

---

### User Story 5 - Rebuild after a format change (Priority: P5)

When a convention changes (Concept template, Example conventions, Course Glossary format or Source Index format) the owner runs `/compile-sources --rebuild [<course folder>]` to restructure existing files to the new conventions without reading Source Material and without changing their content.

**Why this priority**: Only needed once conventions evolve; the vault must already hold content for it to matter.

**Independent Test**: Change a heading in the Concept template, run a rebuild on one Course, and check with `git diff` that only structure changed and every claim, citation and Historial bullet is preserved.

**Acceptance Scenarios**:

1. **Given** a changed convention and no changed Source Material, **When** the owner runs `/compile-sources --rebuild [<course folder>]`, **Then** every Concept, Example, Course Glossary and Source Index of that Course (or of all Courses) is restructured to the current conventions without reading any Source Material; Source History and `rejected.md` are not touched and no Source History heading is written.
2. **Given** a named Course with unsynced Source Material changes, **When** a rebuild is requested, **Then** it refuses and tells the owner to run `/compile-sources <course>` first. **When** no Course is named, **Then** such a Course is skipped and named in the report.
3. **Given** a rebuild, **When** it starts, **Then** the chat shows a summary (the convention that changed, file counts per Course) and one single-select question: "Reconstruir N archivos" (Recomendado) or "Cancelar"; on Cancelar nothing is written.
4. **Given** a Concept or Example with owner edits, **When** it is rebuilt, **Then** only structure changes (section order, heading names, formats, front matter keys); no claim, citation or Historial bullet is reworded, added or removed. Content that fits no section stays under the closest one and the file is flagged in the report. A section only Source Material could fill (for example `## Discrepancias`) is left out and listed in the report.
5. **Given** a rebuilt Concept, **Then** its `updated` is set and `## Historial` gets one dated bullet `Formato actualizado (<convención>)`.
6. **Given** a rebuilt Example, **Then** it is executed; on failure the original file is left untouched and the failure is reported.
7. **Given** a rebuilt Course Glossary, **Then** its entries are restructured without changing their wording and written through domain-modeling after the confirm. **Given** a rebuilt Source Index, **Then** it is rewritten without adding a Source History heading.

---

### User Story 6 - Vault layout and run hygiene (Priority: P6)

The vault has a fixed layout that Obsidian can open directly, private material stays local, and every run leaves the repository in a reviewable, uncommitted state with a clear report.

**Why this priority**: Cross-cutting guarantees; most of them are exercised by the earlier stories, so they are checked last.

**Independent Test**: Run Compile Sources once successfully and once with a forced failure; check git status, the ignore rules, the report and the run's temporary folder.

**Acceptance Scenarios**:

1. **Given** the repository, **Then** `compendium/` is the Obsidian vault holding `concepts/`, `examples/`, `assets/` and `sources/<course>/` (with `GLOSSARY.md`, `history.md`, `index.md`, `rejected.md` and a git-ignored `graded/` that stays visible locally); `GLOSSARY-MAP.md`, `docs/`, `scripts/` and tooling stay outside the vault, and `GLOSSARY-MAP.md` links Course Glossaries as `./compendium/sources/<course>/GLOSSARY.md`.
2. **Given** the vault, **Then** Obsidian links are absolute-in-vault without `.md`; `compendium/.obsidian/` is committed except `workspace*.json` and the cache; Concept-owned images go in `compendium/assets/` as `<concept-file-name>-<what>.png`.
3. **Given** any run, **When** it ends, **Then** no commit was made and the report per Course lists files changed, Examples that failed and items rejected.
4. **Given** any run, **When** it ends, **Then** its temporary folder `.cache/compile-sources/<run-time>/` (git-ignored) is deleted on success and kept on failure.
5. **Given** a kept folder from a failed run, **When** the owner runs Compile Sources again on the same Courses, **Then** the run resumes from it: it reuses extracted text and reading results for Source Material whose path, size and last change are unchanged, reuses plan answers already given for items that are still proposed, skips items already written, and continues from the step where the failed run stopped. On success the resumed folder is deleted.
6. **Given** any run, **Then** `index.md` and `history.md` are produced only by the deterministic sync step, never written by hand by an agent.

---

### Edge Cases

- A path argument outside `compendium/sources/`, or a folder there that is not a Course: stop with an error, change nothing.
- Two vanished and two new files share size and change time: no rename is inferred; all four are recorded as removed and added.
- A run is interrupted (crash, cancel, failed tool check) partway through a Course: no sync has happened, so the Course is still reported as changed next time, the temporary folder is kept, and the next run resumes from it.
- Source Material changes between a failed run and its resume: only the results and plan answers tied to the changed files are redone and asked again; everything else is reused.
- The run fails after some approved items were written but before sync: the resumed run skips the written items and finishes the rest before syncing.
- The owner rejects everything in a Course: the Course is still synced and the rejections are recorded.
- A previously rejected item comes up again from unchanged Source Material: it is skipped and counted in the summary; if that Source Material changed, it is proposed again.
- A large file has no bookmarks or headings: it is split into fixed ranges and the report says so.
- Source Material is removed: glossary entries remain, Concepts gain `deleted-source`, citations are struck through, and claims left with no source go to the Afirmaciones sin fuente round.
- An Example fails to execute: it is not written (or, in a rebuild, the original is kept) and the failure is reported.
- A rebuild is requested while a Course has unsynced changes: refused when named, skipped and reported when not named.
- Owner-edited content that fits no section during a rebuild: kept under the closest section and flagged.
- A Concept has a gap the Source Material does not cover: the run may propose External Source claims found by searching the Concept name; each is a separate Conceptos item, and a rejected one is recorded in `rejected.md` like any other item.
- Spreadsheet lock files (`~$*`), dotfiles and the Course meta files (`GLOSSARY.md`, `history.md`, `index.md`, `rejected.md`) never appear in the Source Index or Source History.

## Requirements *(mandatory)*

### Functional Requirements

**Invocation and change detection**

- **FR-001**: Compile Sources MUST be invocable only by the owner as `/compile-sources [<course folder>]` and `/compile-sources --rebuild [<course folder>]`; with no Course it covers all Courses.
- **FR-002**: The run MUST stop with an error and change nothing when the given path is not a Course folder inside `compendium/sources/`.
- **FR-003**: The run MUST treat a Course as changed exactly when its files differ from its Source Index, and MUST NOT touch unchanged Courses.
- **FR-004**: The run MUST compute added, updated (size or change time differs), renamed and removed files, inferring a rename only for a unique one-to-one match of size and change time, and treating moves into or out of `graded/` as renames.
- **FR-005**: Before reading, the run MUST check only the tools needed for the changed file formats and stop with install instructions when any is missing; Python tools MUST be installed into the project environment, never globally.

**Source History and Source Index**

- **FR-006**: After a Course's approved content is written, the run MUST append one Costa Rica-time heading and one bullet per change to the Course's Source History, writing the `# Source History: <course>` title on the first run.
- **FR-007**: The Source Index MUST be a table of Path, Extension, Size (bytes) and Last change, sorted by path, listing Graded Material without describing its content.
- **FR-008**: Source History and Source Index MUST exclude the Course meta files, dotfiles and `~$*` lock files.
- **FR-009**: Sync MUST be the last step for a Course, so an interrupted Course remains changed; it MUST still run when every item was rejected, and MUST NOT run when nothing changed.

**Course Glossary**

- **FR-010**: The run MUST draft a Spanish Course Glossary entry (term, English name, short definition, optional `_Avoid_`, Concepto link) for each new ML or AI term, grouped by area and sorted alphabetically.
- **FR-011**: Glossary entries and `GLOSSARY-MAP.md` MUST be written only after approval and only through domain-modeling.
- **FR-012**: A term owned by another Course MUST become a relationship in `GLOSSARY-MAP.md` and a merge into the existing Concept, never a second definition.
- **FR-013**: Ownership ties in one run MUST default to the Course whose Source Material containing the term changed earliest, with the owner able to choose otherwise; clashing terms MUST be asked as a single-select question that includes a reject option.

**Reading, planning and approval**

- **FR-014**: Extraction MUST support PDF, docx, xlsx, pptx, ppt, ipynb, py, md, txt and images, keeping page, slide, cell or heading positions for citation.
- **FR-015**: Reading MUST run in parallel batches sized and split as described in User Story 3, with each reader given the Course Glossary, existing Concept slugs and file outline.
- **FR-016**: Candidate Concepts MUST be de-duplicated within each multi-batch Course and then across Courses, with Discrepancies, owner ties, clashes and prior rejections checked before the plan is shown.
- **FR-017**: The plan MUST show a short chat summary and then item-by-item rounds in the fixed section order, 4 items per question, 4 questions per round, paged, with no bulk approve; nothing MUST be written before the last round is answered.
- **FR-018**: Every rejection MUST be recorded in the Course's committed `rejected.md` with run time, item, Source Material and its last change, and the item MUST NOT be proposed again until that Source Material changes.
- **FR-019**: Discrepancies MUST be limited to differences in meaning, scope or assumptions, MUST offer keep (recommended), swap, split and reject, and MUST never come from External Sources or let an Official Reference take the Definición by default.

**Concepts**

- **FR-020**: Concept files MUST follow the front matter and Spanish section order given in User Story 3, scenario 9.
- **FR-021**: Every claim MUST cite its source as a footnote with an absolute-in-vault link; External Source content MUST carry the disclaimer in its footnote only; removed sources MUST be struck through, marked `(eliminada)` and tagged.
- **FR-021a**: The run MAY research the web only to fill gaps the Source Material leaves in a Concept. Each resulting External Source claim MUST appear as its own item in the Conceptos round and MUST be written only if approved. Search queries MUST be built from Concept names (Spanish or English) only and MUST NOT contain Source Material or Graded Material text.
- **FR-022**: Updates merged into an existing Concept MUST add exactly one dated Historial bullet naming the changed file.

**Examples**

- **FR-023**: Examples MUST be proposed in the Ejemplos round with name, Concepts, nuevo or modificar, new libraries and graded origin, and MUST follow the cell structure given in User Story 4, scenario 2.
- **FR-024**: Examples MUST be executed before being kept, stored with outputs and without execution counts or kernel metadata; failing Examples MUST NOT be written and MUST be reported.
- **FR-025**: Derived Examples MUST keep only the tested Concept and share no names, variables, story, values, datasets, sentences or final results with their Graded Material; Graded Material data MUST never be used, and its file name MUST appear only in the plan and the Concept's Historial.
- **FR-026**: Example data MUST follow the preference order generated → library dataset → small committed file (≤ 1 MB) with origin noted; Source Material data MUST be referenced, never copied.

**Rebuild**

- **FR-027**: A rebuild (the restructuring mode of Compile Sources) MUST restructure Concepts, Examples, Course Glossaries and Source Indexes to current conventions without reading Source Material and without touching Source History or `rejected.md`.
- **FR-028**: A rebuild MUST ask one confirm question before writing, MUST preserve every claim, citation and Historial bullet, and MUST report sections left out and content placed under the closest section.
- **FR-029**: A rebuild MUST refuse a named Course with unsynced changes and skip-and-report such Courses when none is named.

**Run hygiene**

- **FR-030**: A run MUST never commit, MUST end with a per-Course report (files changed, failed Examples, rejected items), and MUST delete its temporary folder on success and keep it on failure.
- **FR-030a**: A run MUST resume from the most recent kept folder of a failed run covering the same Courses, reusing extraction and reading results only for Source Material whose path, size and last change are unchanged, reusing plan answers for items still proposed, and not rewriting items already written. Results tied to Source Material that changed since the failure MUST be redone, and plan items affected by them MUST be asked again.
- **FR-031**: Graded Material MUST stay out of version control while remaining visible in the local vault.

### Key Entities

- **Course**: one subject of the master's degree, a folder `compendium/sources/<course>/` holding its Source Material, Course Glossary, Source History, Source Index and `rejected.md`.
- **Source Material**: files the owner provides for a Course; Graded Material is the subset under `graded/`.
- **Source Index**: the current listing of a Course's Source Material (path, extension, size, last change); the baseline for change detection.
- **Source History**: the append-only dated log of changes per Course, one heading per changing run.
- **Course Glossary**: the Spanish terms a Course owns, each backed by one Concept.
- **Concept**: one entry in `compendium/concepts/`, with definition, Discrepancies, Use Cases, Examples, history and cited sources.
- **Example / Derived Example**: an executed notebook in `compendium/examples/` linked from its Concepts; a Derived Example comes from Graded Material without reproducing it.
- **Rejection record**: one line in `rejected.md` that suppresses an item until its Source Material changes.
- **Plan**: the merged proposal of one run, approved item by item before anything is written.
- **Run cache**: the temporary folder of one run holding extracted text, reading results, plan answers and progress; deleted on success, kept on failure and used to resume.
- **Run report**: the per-Course summary printed at the end of a run.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: After any successful run, 100% of files in every processed Course match its Source Index, and a second run with no file changes reports zero changed Courses and modifies zero files.
- **SC-002**: 100% of claims in written or updated Concepts carry a citation that resolves to a file in the vault (or is explicitly marked as removed or as an External Source).
- **SC-003**: Zero items are written that the owner did not approve, and zero previously rejected items are proposed again while their Source Material is unchanged.
- **SC-004**: 100% of Examples kept in the vault execute without error from a clean environment.
- **SC-005**: Zero names, values, sentences, datasets or final results from Graded Material appear in any Derived Example, and zero Graded Material files are tracked in version control.
- **SC-006**: A rebuild changes zero claims, citations or Historial bullets, verified by comparing content before and after.
- **SC-007**: Zero commits are created by any run, and every run prints a report covering 100% of the Courses it processed.
- **SC-008**: A run interrupted at any point leaves every unfinished Course reported as changed on the next run, and a resumed run asks the owner zero plan questions already answered for unchanged Source Material.

## Assumptions

- The owner is the only user; the command is a project skill run from an agent session in this repository, with the owner present to answer plan questions.
- Courses are the folders directly under `compendium/sources/`; the Source Material layout inside a Course is free-form apart from `graded/`.
- Times use `America/Costa_Rica` (UTC−06:00, no daylight saving).
- All vault content (glossary entries, Concept bodies, Example prose, plan questions) is in Spanish; English names and code stay in English.
- Format-specific extraction tools, the shared Examples environment and the Python version were decided in `docs/research/source-material-extraction.md` and `.scratch/compile-run/map.md`; the plan carries those choices over.
- "Reading batch" is a plain description, not a glossary term. "Rebuild" is a mode of Compile Sources, not a separate term; the Compile Sources definition covers it.
- The Concept template, Example conventions and Course Glossary format described here are the current conventions that a rebuild targets.
- Official References are named or approved by the owner during the Referencias oficiales round; finding them is not automated beyond proposing candidates.
