❓ **Q1** - **What is one entry about?** You named three things: *terms*, *examples* and *use cases*. Are they three kinds of entry, or three parts of one entry?
- (a) **One entry per Concept.** Each one has a definition, then examples, then use cases. For example, "Gradient Descent" is one entry with its examples and use cases inside it.
- (b) **Three separate kinds of entry that link to each other.** A Term entry, an Example entry and a Use Case entry. One example can show several terms, like a notebook that uses both regularization and cross-validation.
- (c) Something else.

➡️ **(a)**, with a way out: an *Example* or *Use Case* gets its own file only when it spans several Concepts. Until then it stays inside the Concept it belongs to.

---

❓ **Q2** - **How is the compendium organized at the top: by Course or by Concept?** One Concept like "backpropagation" can show up in Deep Learning, Optimization and NLP.
- (a) **By Concept**, with each Concept listing the Courses where it came up.
- (b) **By Course**, with each Concept repeated in every Course that covers it.
- (c) Both: Concepts by subject area, plus a short index page per Course that links to them.

➡️ **(c)**. Each Concept is written once, in a subject area such as `supervised-learning/` or `deep-learning/`. A **Course** page is just a list of links. That way the compendium outlasts your degree and nothing gets written twice.

---

❓ **Q3** - **What format is it in, and how is it read?**
- (a) Plain Markdown files, read on GitHub or in your editor.
- (b) Markdown published as a static site with search and math rendering, such as MkDocs Material or Quartz.
- (c) Jupyter notebooks as the main format.

➡️ **(b), starting as (a).** Write plain Markdown with LaTeX math now, and add a static site later once there's enough content to make search worth having. Runnable code goes in separate notebooks that the Markdown links to.

---

❓ **Q4** - **Who is it for?**
- (a) Just you: study notes and exam review.
- (b) Other students and the public: a resource people can share.
- (c) You first, but written so it can go public someday.

➡️ **(c)**. That affects tone, citing sources, and keeping copyrighted course material such as slides and exam questions out of it.

---

❓ **Q5** - **What language is it written in?** Your courses might be in a different language from the one you want the notes in.

➡️ English for the notes and the canonical terms, with optional translations of key terms in a Concept's header if your courses are in another language.

---

❓ **Q6** - **Do you record where each idea came from?** Should each Concept cite its sources, such as the course lecture, a textbook chapter or a paper?

➡️ Yes. Every Concept gets a short **Sources** list that includes the Course and lecture or week it came from. That's what lets you trace it back at exam time.

---

❓ **Q7** - **How far does "ML and AI" reach?** Does it include the math behind it (linear algebra, probability, optimization), surrounding tools (MLOps, data engineering), and ethics and policy?

➡️ It covers whatever your Courses teach. Math prerequisites get their own subject area, so ML Concepts can link to them instead of re-deriving them.

---

q1.a
q2.a
q3.the course content comes in: docx, xlsx, pdf, ipynb, py, md, txt, ppt, jpeg, png, jpg
q4.c
q5.my degree is in spanish, but I want the code to be in english and terms to have the english translation so it's easy for me to research later in english.
q6.since the idea is that I only feed you context from my masters and you generate the content, then you should always cite sources and add a disclaimer when you got something from a source not provided by me (like research you did yourself/the agent)
q7.it goes as far as the source material and official references (provided by me) go. so far it includes math, modeling and application code

---

I added `GLOSSARY.md` with the terms we've settled: **Concept** (with **Example** and **Use Case** inside it), **Course**, **Source Material**, **Official Reference** and **External Source**. I picked *Concept* instead of "term" because "term" also means the Spanish/English *names* of a Concept, and that clashes with what you said in Q5.

Here's round 2.

---

❓ **Q1** - **What format does the compendium itself use?** Your answer to Q3 covered the formats your Source Material comes in. This question is about the output, what I write.
- (a) Markdown with LaTeX math, read on GitHub or in your editor. A static site with search can come later.
- (b) Jupyter notebooks as the main format.

➡️ **(a)**. Code Examples longer than a short snippet go in a separate `.py` file or notebook that the Concept links to, so they can actually run.

---

❓ **Q2** - **Where does Source Material live?** Slides, PDFs and notebooks from your courses are usually copyrighted by the university or the instructor, and you might make the repo public someday.
- (a) In the repo, in a git-ignored `sources/` folder organized by Course, so I can read it and cite it by path, but it never gets pushed.
- (b) In the repo and committed. That's fine while the repo is private, but you'd have to remove it from the git history before going public.
- (c) Outside the repo, passed to me each time.

➡️ **(a)**. Citations stay stable, like `sources/aprendizaje-supervisado/semana-03.pdf, slide 12`, and nothing copyrighted ever gets committed.

---

❓ **Q3** - **Which language is each part in?** You said code in English and terms with an English translation. Concretely:
- **Prose:** Spanish, matching your courses.
- **Concept heading:** the Spanish name with the English one next to it, like `# Descenso de gradiente (Gradient Descent)`.
- **File names and folder names:** English, like `gradient-descent.md`, so you can search them in English and they match the code.
- **Code, including comments and variable names:** English.

➡️ Yes, all four as listed.

---

❓ **Q4** - **How detailed are citations?**
- (a) One **Sources** list at the end of each Concept.
- (b) Inline citations on each claim or paragraph, as footnotes that point to the exact file and slide, page or cell, plus the Sources list.

➡️ **(b)**. Footnotes like `[^1]: sources/…/semana-03.pdf, p. 12`. Anything from an External Source gets a visible `> ⚠️ Fuente externa (no proporcionada)` callout right where it's used, not only at the bottom.

---

❓ **Q5** - **How are Concepts grouped into folders?** You mentioned math, modeling and application code.
- (a) One folder per area: `concepts/math/`, `concepts/modeling/`, `concepts/applications/`.
- (b) One flat `concepts/` folder, with the area as a tag in each Concept's front matter.

➡️ **(b)**. Some Concepts fit more than one area (is "loss function" math or modeling?). A flat folder means a Concept never has to move. The area tags can generate index pages later.

---

❓ **Q6** - **What happens when new Source Material covers a Concept that already exists?** For example, a new Course teaches "regularization" again, using different notation.

➡️ I merge it into the existing Concept: add the Course to its list, add the new Examples and Use Cases, and write a short "Notación" note wherever the notation differs. I never create a second entry for the same idea.

---

❓ **Q7** - **Does graded work go in?** Should assignment solutions and exam questions from your Source Material be turned into Examples?

➡️ No, not as written. I'd use the concept the assignment tests but build a new Example, so the compendium never holds a graded solution. That matters for academic integrity, and for your Q4 answer that the repo may go public someday.

---

❓ **Q8** - **If you name a reference without providing the file, does it count as an Official Reference?** For example, you say "use the scikit-learn docs" and I fetch them myself.

➡️ Yes. A reference counts as an Official Reference once you name it, even if I fetch it. Only sources I pick myself count as External Sources and get the disclaimer.

---

q1.Markdown, the idea is to use Obsidian (markdown editor) links [[path/to/file|label]] so I can identify concept relationships or dependence. Examples will always be jupyter notebooks that don't use obsidian syntax.
q2.the repo will have a sources/<course-name>/ folders, each folder has a history.md file that updates based on changes to the sources, this update includes time of change, and if a file was removed, updated, renamed or added. this should be a hook of the skill that generates the summary as the first step. See all sources, update the history. After that, validate the glossary is up to date based on the latest content, update the glossary by running data-model with the new context.
q3.yes
q4.Use footnotes. Since citations go on markdown files, feel free to use obsidian links to the asset.
q5.flat q6.merge into an existing file, include a mention of how the source was updated on the footnote. use the history.md file from the corresponding sources folder to add datetime details.
q7.Include it into an ignored by git folder so the agent can replace the names and
values in order to create a new example based on a real evaluated question.
q8.yes, you can even suggest them and they become official if I agree.

---

❓ Q1 - Which glossary does each run check? In Q2 you said each run should "validate the glossary is up to date". I see two possible meanings:
- (a) GLOSSARY.md, the project's own vocabulary: words like Concept, Course and Source History. It only changes when the way the compendium works changes, and it never lists ML terms.
- (b) An index of every ML/AI Concept, like "Gradient Descent", "Regularization" and so on, kept up to date from the latest Source Material.

If you meant (b), a separate glossary would compete with the Concept entries themselves. A generated Concept index works better: a list of every Concept, with its Spanish and English names and a one-line definition, each linking to the Concept.

➡️ Both, kept apart. GLOSSARY.md stays project vocabulary and gets refreshed through domain-modeling only when a run turns up a new kind of thing. Each run also regenerates a concepts/INDEX.md (Spanish name, English name, one line, link).

---

❓ Q2 - Is Source Material committed to git? Your Q7 answer puts Graded Material in a git-ignored folder, which suggests the rest of sources/ gets committed. That would put the university's slides and PDFs in your history, which matters if the repo goes public someday.
- (a) Ignore all of sources/, but commit each Course's history.md so the dates in footnotes still trace back.
- (b) Commit sources/ and ignore only the Graded Material.

➡️ (a). .gitignore gets sources/** with an exception for !sources/*/history.md. Obsidian links to source files still work on your machine.

---

❓ Q3 - Where does Graded Material go? I suggest sources/<course>/graded/, inside the Course folder. That way it gets the same Source History tracking, and the run knows it may only produce Derived Examples from it.

➡️ Yes: sources/<course>/graded/, tracked in history.md like everything else.

---

❓ Q4 - How many Concepts does one Example cover? For example, a notebook that trains a model with regularization and cross-validation.
- (a) One notebook per Concept, always.
- (b) A notebook can cover several Concepts, and each of those Concepts links to it.

➡️ (b). Notebooks go in a flat examples/ folder with English file names. Markdown cells are in Spanish and code is in English (that's your Q3 answer). Each notebook opens with a cell listing the Concepts it covers, as plain text since notebooks don't use Obsidian links.

---

❓ Q5 - What starts a run, and what does it cover? The pipeline is: update the Source History, then check the vocabulary, then write or merge Concepts, then write Examples.
- (a) A slash command you run, such as /compile <course>, for one Course at a time.
- (b) A slash command that scans every Course and only processes the ones whose Source History changed.

➡️ (b), with an optional Course name to limit the run to one Course. Before writing any Concept, it stops and shows you a plan: Concepts it will create, Concepts it will merge into, and any External Sources or Official References it suggests. You approve that plan before it writes anything.

---

❓ Q6 - How are changes to Source Material detected? To tell whether a file was renamed or updated, the run needs a record of what each file looked like last time.

➡️ Each Course folder gets a committed .manifest.json that stores each file's path, content hash, size and last-change time. A file with a known hash but a new path counts as renamed. A known path with a new hash counts as updated. The run compares the folder against the manifest and adds the differences to history.md with the date and time.

---

❓ Q7 - What happens to a Concept when the Source Material it cites is removed?

➡️ The Concept stays. Its footnote gets marked (eliminado YYYY-MM-DD HH:MM, ver history). If removing it leaves a claim with no source at all, the run lists that claim in the plan from Q5 for you to decide on.

---

❓ Q8 - How are relationships between Concepts written down? Obsidian's graph shows every link the same way, so "depends on" and "related to" look identical.

➡️ Every Concept has a Prerrequisitos section that links to the Concepts it depends on, plus a Relacionados section for everything else. Links in the body text are fine too. That gives you a dependency structure you can query, while the graph stays useful.

---

q1.since the project itself needs the concept glossary to run skills, generate examples and so on, I the root must use the GLOSSARY-MAP.md and split GLOSSARY.md files per source folder, this way we can reduce context and increase quality of response.
q2.do not commit files from sources other than the history, index.md (a file that lists details about files from this folder like name, extension, size and last update date) and GLOSSARY.md.
q3.yes
q4.b
q5.b, if no source history or GLOSSARY, run too
q6.use the index.md file and compare using the command "ls -lah" to look for differences (this, including response 5, can become a shell script that outputs true or false so the agent knows to run the update to glossary, history, index)
q7.the source for that concept is tagged as "deleted"
q8.leverage obsidian yaml syntax at the top of the file: 
Internal links can be added to frontmatter using the following syntax:
```markdown
```
---
link: "[[Link]]"
linklist:
- "[[Link]]"
- "[[Link2]]"
---
```
```

name the attributes: dependencies & links. File references in the body text must
always be also in the links or dependencies attributes

---

Here's round 4. Settled since last round:
- **Glossaries:** a `GLOSSARY-MAP.md` at the root, plus one `GLOSSARY.md` per Course.
- **Committed from `sources/`:** only `history.md`, `index.md` and `GLOSSARY.md`.
- **Graded Material:** goes in `graded/` inside the Course folder.
- **Examples:** one notebook can cover several Concepts.
- **When a run happens:** when something changed, or when a Course has no Source History or no `GLOSSARY.md` yet.
- **Change detection:** a shell script that compares `index.md` with `ls -lah` and outputs `true` or `false`.
- **Removed Source Material:** the citation gets tagged "deleted".
- **Concept links:** `dependencies` and `links` front matter properties.

---

❓ **Q1** - **Where does the project's own vocabulary go?** Today's root `GLOSSARY.md` holds words like *Concept*, *Course* and *Source History*, which are about the compendium itself, not about any Course. Once there's a `GLOSSARY-MAP.md`, that file needs a place.

➡️ Move it to `docs/GLOSSARY.md` as a context named **Compendium**, listed first in the map and upstream of every Course. Then the root has only `GLOSSARY-MAP.md`.

---

❓ **Q2** - **Which Course owns a term that several Courses teach?** The map rule is that each term is defined in exactly one context's glossary. "Regularización" might come up in three Courses.
- (a) The first Course that teaches it owns the definition. Later Courses list it in the map's Relationships, like **Aprendizaje Supervisado → Deep Learning** (owner of `Regularización`: Aprendizaje Supervisado).
- (b) The Course that covers it in the most depth owns it, and ownership can move later.

➡️ **(a)**. It's predictable, and ownership never moves, so links never break. A later Course's material still merges into the shared Concept file and gets its own footnotes.

---

❓ **Q3** - **Does every glossary term have exactly one Concept file?**

➡️ Yes. A term's glossary definition is one or two sentences and links to its Concept in `concepts/`, where the full explanation lives. A run that adds a term creates that term's Concept file. If a term isn't worth a Concept file, it doesn't go in the glossary.

---

❓ **Q4** - **Can I adjust `ls -lah` a little?** Two catches:
- `-h` rounds sizes, so `1.2M` hides small edits. The file's last-change time usually changes anyway, but not when a tool keeps the original time.
- Renaming a file keeps its size and last-change time. So "a file disappeared, and a new name appeared with the same size and time" can be logged as **renamed**, but that's a best guess, not proof.

➡️ Use `ls -laR --time-style=+%Y-%m-%dT%H:%M:%S`: exact byte sizes, exact times, and it includes the `graded/` folder. Detect renames with the same-size-and-time rule. `index.md` can still show human-readable sizes next to the exact ones.

---

❓ **Q5** - **How are the `sources/` folders named?** Earlier you agreed on English file and folder names, but Course names are proper names in Spanish.

➡️ Spanish slugs for Course folders, like `sources/aprendizaje-supervisado/`, so they match the official Course names. English everywhere else.

---

❓ **Q6** - **What goes in a Concept's front matter besides `dependencies` and `links`?** I suggest:
```yaml
---
aliases: [Gradient Descent]          # English name; makes Obsidian search work in English
courses:
  - "[[sources/aprendizaje-supervisado/GLOSSARY|Aprendizaje Supervisado]]"
tags: [optimization]                 # area tag (flat folder, Q5 of the last round)
dependencies:
  - "[[concepts/derivative|Derivada]]"
links:
  - "[[concepts/learning-rate|Tasa de aprendizaje]]"
  - "[[examples/gradient-descent-linear-regression.ipynb]]"
---
```
That last entry follows your rule that any file referenced in the body must also appear in the front matter, including Example notebooks.

➡️ Yes, use exactly these properties.

---

❓ **Q7** - **How does the change-detection script report its result?**

➡️ `scripts/sources-changed.sh [course]` prints one line per Course, `<course> true|false`. It prints `true` when the listing differs from `index.md`, or when that Course is missing `history.md`, `index.md` or `GLOSSARY.md`. A run then processes only the `true` Courses.

---

q1.yes
q2.a
q3.yes
q4.ok,ok that's a fair assumption
q5.yes
q6.use these properties and include datetime metadata, to know when the concept was last updated and created.
q7.yes
