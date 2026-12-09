# Large Source Material

Type: grilling
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 02, 08

## Question

A PDF page costs roughly 3k–4.5k tokens and `Read` takes at most 20 pages per call (see [Source Material extraction](02-source-material-extraction.md)), so a long PDF or deck does not fit in one session. How does a run split such Source Material: per file, per page range, or per chapter, in parallel subagents or in sequence, and how are the partial results merged into one set of Concepts without duplicates?

## Answer

- **Reading batches**: a Compile Sources run reads Source Material in reading batches, not in one reader per Course. Small files of a Course are grouped together up to about 60k tokens of extracted text. Each chunk of a large file is its own batch. The main session starts all batches of all Courses in parallel, because subagents can't start subagents. This refines the reader step of [Run packaging](08-run-packaging.md).
- **Where a file is cut**: a script plans the chunks from the file's structure: PDF bookmarks first, then headings found in the `pdftotext` or markitdown text. A chapter that is still too big is cut at its subheadings, then into ranges of up to 20 pages or slides. A file with no usable outline gets fixed ranges of up to 20, and the run report says so. Footnotes always cite page or slide numbers of the whole file.
- **What each batch reader gets**: the Course's Course Glossary, the existing Concept slugs, and the file's outline with page numbers, so it can propose merges into existing Concepts and knows about terms that appear in other chunks.
- **Merging**: a script groups candidate Concepts by slug or English name. Then one merger subagent per Course (fresh context, reading only the proposal files) settles near-duplicates, combines citations and writes the Course proposal. It runs only when a Course has more than one batch. The cross-Course merge in the main session stays as decided in Run packaging.
- **Updated large file**: read again in full, every chunk. The merger proposes updates to the existing Concepts rather than new ones.
- **Glossary**: no new term. "Reading batch" lives only in the backlog item and the skill.
