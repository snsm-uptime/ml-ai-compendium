❓ Q1 - What goes inside compendium/? Obsidian only resolves links to files inside the vault. You decided that footnotes link to Source Material assets and that Concepts link to their Course Glossary, so sources/ has to be inside the vault too.
- (a) compendium/ holds concepts/, examples/ and sources/<course>/, including each Course's GLOSSARY.md, history.md, index.md and graded/.
- (b) compendium/ holds only concepts/ and examples/, with sources/ at the repo root. That breaks the links to source assets and to Course Glossaries.

➡️ (a). Graded Material will show up in your local Obsidian, but git still ignores it.

---

❓ Q2 - What stays outside the vault? The project vocabulary, harness files and tooling aren't study content.

➡️ Outside compendium/: GLOSSARY-MAP.md, docs/ (including docs/GLOSSARY.md, memory, backlog, ADRs, research), scripts/, .specify/, .claude/, AGENTS.md. GLOSSARY-MAP.md links to Course Glossaries with normal Markdown paths, like ./compendium/sources/<course>/GLOSSARY.md.

---

❓ Q3 - What path do Obsidian links start from? Obsidian can write links as the shortest unique name, relative to the current file, or as a full path from the vault root.

➡️ A full path from the vault root (Obsidian's "Absolute path in vault" setting), without the extension for .md files. For example [[concepts/gradient-descent|Descenso de gradiente]], [[sources/aprendizaje-supervisado/semana-03.pdf#page=12]], [[examples/gradient-descent-linear-regression.ipynb]]. Links then never depend on where the file that contains them lives.

---

❓ Q4 - Is compendium/.obsidian/ committed?

➡️ Yes, except workspace*.json and the cache folder. That keeps the link-format setting and any plugins the same on every machine, and the run can rely on them.

---

❓ Q5 - Where do images that Concepts use go? I mean images other than Source Material, such as a diagram generated for a Concept.

➡️ compendium/assets/, set as Obsidian's attachment folder. English file names prefixed with the Concept's file name, like gradient-descent-contour.png.

---

 q1.a q2.yes q3.yes q4.yes q5.yes

---

❓ **Q1** - **Shape of a Source History entry**: `history.md` is append-only. One option is one `##` heading per run with one bullet per change under it. The other is one flat line per change, each with its own timestamp.

➡️ Use one heading per run, oldest first: `## 2026-12-08T16:36-06:00`. Under it, one bullet per change: `` - added `semana-03.pdf` ``, `` - updated `notas.docx` ``, `` - renamed `old.pdf` → `semana-04.pdf` ``, `` - removed `borrador.md` ``. The timestamp is the run time, not the file's change time; the index already holds that.

---

❓ **Q2** - **Timezone**: Should history timestamps use Costa Rica time with an explicit offset (`-06:00`), the same zone as `docs/memory/`?

➡️ Yes. Use ISO 8601 to the minute in `America/Costa_Rica` time, with the offset written out.

---

❓ **Q3** - **Change types and what counts as each**: The brainstorm settled four types: added, updated, renamed, removed. Should a change in size *or* change time count as *updated*? And should moving a file into a different subfolder (same size and change time) count as *renamed*, with the full old and new paths?

➡️ Yes to both. Paths are always relative to `sources/<course>/`, so moving a file into `graded/` shows up as `` renamed `tarea-2.pdf` → `graded/tarea-2.pdf` ``.

---

❓ **Q4** - **Source Index columns**: `scripts/sources-changed.sh` compares `index.md` with `ls -laR --time-style=+%Y-%m-%dT%H:%M:%S`, so the table has to round-trip with that output. Should the columns be: **Path** (relative, in backticks) | **Extension** | **Size** (bytes) | **Last change** (`YYYY-MM-DDTHH:MM:SS`, local time, no offset, as `ls` prints it), sorted by path?

➡️ Yes. Make Path a plain backticked path, not an Obsidian link. That keeps the table easy for the script to parse, and the footnotes in Concepts already provide clickable links.

---

❓ **Q5** - **Graded Material in both files**: Graded files sit under `graded/`, which git ignores, but `history.md` and `index.md` are committed. Should graded files be listed exactly like other files (path, extension, size, change time), on the reasoning that a file name and its metadata are not content?

➡️ Yes, list them as-is. The `graded/` path prefix marks them clearly. No column or summary ever describes what a file contains. The alternative would be to hide names behind a hash or a `graded/(N files)` line, but then the script can no longer spot renames or tell which file changed.

---

❓ **Q6** - **Files left out of the index**: Should the Course's own `GLOSSARY.md`, `history.md` and `index.md` be excluded, along with dotfiles (`.DS_Store`) and Office lock files (`~$*`)? They aren't Source Material.

➡️ Yes. Exclude those, and no other files. Everything else under `sources/<course>/`, including `graded/`, is listed.
---

❓ Q6 - Source History entry shape?

➡️ One `## YYYY-MM-DDTHH:MM-06:00` heading per run that changed something (run time, Costa Rica), oldest first, one bullet per change: added, updated, renamed `old` → `new`, removed. First run writes `# Source History: <course>`; no-change runs write nothing.

---

❓ Q7 - What counts as updated or renamed?

➡️ Updated = size or change time differs. Paths are relative to sources/<course>/, so a move into graded/ is a rename. A rename needs exactly one vanished file matching exactly one new file; otherwise removed plus added.

---

❓ Q8 - Source Index columns?

➡️ Path (backticked, relative) | Extension | Size (bytes) | Last change (YYYY-MM-DDTHH:MM:SS as ls prints it), sorted by path. Plain paths so sources-changed.sh parses it.

---

❓ Q9 - Graded Material and exclusions?

➡️ Graded files listed like any other (name and metadata only, never content). The Course's GLOSSARY.md, history.md, index.md, dotfiles and ~$* lock files are excluded.
