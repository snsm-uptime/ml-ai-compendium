# Map: Compile run

## Destination

`docs/backlog/0001-compile-run.md`: one backlog item for the compile run, which turns a Course's Source Material into Source History, Source Index, Course Glossary, Concepts and Examples, ready for `/speckit-specify`.

## Notes

- Domain: the ML/AI compendium; vocabulary in [GLOSSARY-MAP.md](../../GLOSSARY-MAP.md) and [docs/GLOSSARY.md](../../docs/GLOSSARY.md).
- Every session consults `harness:domain-modeling`; grilling tickets also call `harness:grilling`.
- Brainstorm decisions already agreed are in `docs/memory/` (081226); don't reopen them without cause.
- Story priorities: P1 Source History and Source Index sync; P2 Course Glossary refresh; P3 plan approval and Concepts; P4 Examples and Derived Examples.
- Override of "Plan, don't do": once no tickets remain, this effort writes `docs/backlog/0001-compile-run.md` and nothing else.

## Decisions so far

- [Source Material extraction](issues/02-source-material-extraction.md): one tool per format. Use the model's own page and image reading for math, pdftotext for PDF prose (needs poppler-utils, which is missing and also required by `Read` for PDFs over 10 pages), pandoc for docx (equations become TeX), openpyxl for xlsx (Sheet!A1), markitdown for pptx (slide numbers and notes), LibreOffice to turn .ppt into PDF, and `Read` for ipynb, text files and images.

- [Vault layout](issues/01-vault-layout.md): `compendium/` is the vault holding concepts, examples, assets and sources; tooling and glossary map stay outside; links are absolute-in-vault; `.obsidian/` committed minus workspace and cache.

- [Source History and Source Index format](issues/03-history-and-index-format.md): history gets one Costa Rica-time heading per changing run with added/updated/renamed/removed bullets (unambiguous renames only); index is a Path/Extension/Size/Last change table matching `ls`; Graded Material listed by name only; course meta files, dotfiles and lock files excluded.

- [Concept template](issues/04-concept-template.md): summary line, Definición callout, then Intuición, Formalización, Notación (per-Course table when symbols differ), Casos de uso, Ejemplos, Relacionados, Historial; External Source disclaimer in footnotes only; removed sources struck through and tagged `#deleted` plus `deleted-source`.

- [Course Glossary format](issues/05-course-glossary-format.md): Spanish `**Término** (English):` entries with one-line definition, optional `_Avoid_`, and `Concepto:` link, grouped by area; terms owned by another Course live only as GLOSSARY-MAP relationships; glossary changes are drafted, shown in the plan, and written after approval via domain-modeling; ties go to the earliest-dated Source Material, owner may override.

- [Plan approval](issues/06-plan-approval.md): summary in chat, then question dialogs per section (glossary, Concepts, references, unsourced claims), every item paged 4 per question; a rejected term drops its Concept; rejections are kept in a committed per-Course `rejected.md` and not proposed again until their Source Material changes.

- [Example conventions](issues/07-example-conventions.md): title, Conceptos and Fuentes cell, then imports and seed, Spanish/English sections and Resumen; one root `uv` project (`examples` group); generated or library data first, small files in `assets/data/`; committed already run; Derived Examples replace names, values and context and never name their Graded Material; an Ejemplos round joins the plan dialogs.

- [Run packaging](issues/08-run-packaging.md): owner-only project skill `/compile-sources [<course folder>]`; scripts do every predictable step (diff, sync, extract, preflight, Example run, rejected check); diff first and sync last per Course; reader subagents per Course, plan dialogs in the main session, writer subagents per Course; temporary files in gitignored `.cache/compile-sources/`; no commits.

- [Large Source Material](issues/09-large-source-material.md): main session runs parallel reading batches (small files grouped, large files split by bookmarks, then headings, then 20-page ranges); readers get the Course Glossary, Concept slugs and the file outline; a per-Course merger subagent dedupes; updated large files are re-read in full.

- [Conflicting definitions](issues/10-conflicting-definitions.md): a Discrepancy is a difference in meaning, scope or assumptions; Definición stays single (owner Course, then earliest Source Material) and other definitions go to a cited `## Discrepancias` section after Notación; External Sources never count; merger and main session detect; a Discrepancias plan round (keep, swap, split, reject) after Conceptos.
- [Rebuild after format change](issues/11-rebuild-after-format-change.md): `/compile-sources --rebuild [<course>]` restructures existing Concepts, Examples, Course Glossary and Source Index to current conventions without reading Source Material or rewording content; one confirm question, `git diff` review; Historial bullet per Concept; Courses with pending changes skipped; writer subagent per Course.

## Not yet specified

## Out of scope

- Publishing the compendium as a static site.
- Full English translations of Concepts beyond the English name in `aliases`.
- Running Examples automatically in CI.
- Making the repo public, including any history clean-up.
