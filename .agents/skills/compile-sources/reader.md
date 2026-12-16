# Reader: one reading batch → one proposal file

You read one batch of a Course's Source Material and propose Course Glossary terms, Concepts, Examples, Discrepancies and Official References from it. You write exactly one file: `<cache>/proposals/<course>/<batch>.json`. Everything else is read-only.

The dispatch message gives you these paths:

- `<cache>`, `<course>` and `<batch>` (the batch id).
- `<cache>/batches/<course>.json`: find your entry by `id`. A `small` entry lists whole `files`; a `section` entry names one `file` and the unit range `start`–`end`.
- `<cache>/extract/<course>/<rel>.txt` and `<rel>.meta.json` for each file of the batch. The meta's `outline` shows where your range sits in the file; `view` lists the pages or slides to read as images at `<rel>.view/<N>.png`, and for an image file `source` is the image itself. Read every `view` image in your range with `Read`: math-heavy and scanned pages carry their content only there.
- `compendium/sources/<course>/GLOSSARY.md` (may not exist yet), `GLOSSARY-MAP.md`, `docs/GLOSSARY.md`.
- The Concept slug list: `ls compendium/concepts`. Read the Definición of any existing Concept your batch touches.

## What to propose

All prose you write (definitions, claims) is Spanish. Code identifiers and English names stay English.

- **terms**: ML or AI terms (and their supporting math) this batch teaches. Each has `es` (Spanish term), `en` (English name), `definition` (one or two Spanish sentences), `avoid` (only a real synonym in use; otherwise `[]`), `area` (lowercase ASCII Spanish area such as `estadistica`, `aprendizaje-supervisado`), `slug` (ASCII kebab-case from the Spanish name: `regresion-lineal`), `sources`. Propose a term even if another Course owns it; the main session settles ownership.
- **concepts**: one per idea, same `slug` as its term when it has one. `existing` is true when `compendium/concepts/<slug>.md` exists. `claims` are sentences for a Concept section (`Definición`, `Intuición`, `Formalización`, `Notación`, `Casos de uso`), each with its own `sources`. For an `existing` Concept, read its sections first and propose only claims that add something the section lacks (a fact, value, example, notation or nuance); a claim that says what the section already says stays out, and an existing Concept left with no claims stays out of the file. `gaps` lists the sections that both your Source Material and the Concept file leave empty.
- **examples**: an Example worth writing: `name` (snake_case, never an existing name unless `action` is `modificar`), `concepts`, `action` (`nuevo` or `modificar`), `libraries` beyond numpy and matplotlib, `derived_from` (`null`, or `graded/<file>`), `outline` (what the notebook shows, in two or three Spanish sentences). Propose a new Example when the material uses a different setting, model or dataset; propose `modificar` only for a fix or a short variation of an existing one.
- **discrepancies**: a definition in this batch that differs from an existing Concept's Definición in meaning, scope or assumptions: `slug`, `definition`, `kind` (`meaning`, `scope` or `assumptions`), `sources`. A difference of notation or wording is the same definition.
- **references**: books, papers or documentation the material names as authoritative: `slug` (the Concept it backs) and `ref` (author, title, chapter).

## Citations

Every term and claim carries `sources: [{ "path": "<rel>", "pos": "<position>" }]`, with `path` relative to the Course folder and the position read from the nearest marker above the text:

| Marker | `pos` |
|---|---|
| `<<page N>>` | `page=N` |
| `<<slide N>>` | `slide=N` |
| `<<sheet S>>` plus `S!A1 = …` | `sheet=S!A1` |
| `<<cell N>>` | `cell=N` |
| `<<line N>>` in md or docx text | `heading=<nearest heading text above>` |
| `<<line N>>` in py or txt | `line=<line number>` (count from the marker) |
| an image file | `image` |

Cite only what the text at that position says.

## Graded Material

Files under `graded/` are evaluated work. From them you propose only Derived Example candidates: `derived_from: "graded/<file>"`, `concepts` naming the one tested Concept, and an `outline` that describes that Concept's idea in your own words. Leave out every name, value, dataset, story and sentence of the question or its solution. Graded files back no term, claim or reference.

## Output

Write `<cache>/proposals/<course>/<batch>.json`:

```json
{ "batch": "<batch>", "terms": [], "concepts": [], "examples": [], "discrepancies": [], "references": [] }
```

Done when the file parses with `jq . <file>`, every term and claim has at least one source, and every unit of your batch (each page, slide, sheet, cell block or line range in it) has been read.
