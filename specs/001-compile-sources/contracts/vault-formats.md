# Contract: vault file formats

These are the current conventions that a rebuild targets. Paths are relative to `compendium/` unless they start with `./`.

## `sources/<course>/index.csv`

```csv
path,extension,size,last_change
graded/hw1.pdf,pdf,182344,2026-09-14T21:03:11
"notes, week 1.md",md,812,2026-08-31T09:00:00
slides/01-intro.pptx,pptx,5120332,2026-08-30T10:12:00
```

Field rules, quoting and the queries agents use are in [source-index-csv.md](../../002-source-index-csv/contracts/source-index-csv.md). A Course may still hold the legacy Markdown `index.md`; it is read only while the Course has no `index.csv`, and the next sync or rebuild replaces it.

## `sources/<course>/history.md`

```markdown
# Source History: <course>

## 2026-12-08T14:30-06:00

- removed `old/notes.pdf`
- renamed `hw1.pdf` → `graded/hw1.pdf`
- updated `slides/02.pptx`
- added `slides/03.pptx`
```

## `sources/<course>/rejected.md`

```markdown
# Rechazados: <course>

| Fecha | Elemento | Fuente | Última modificación |
|---|---|---|---|
| 2026-12-08T14:30-06:00 | `concepto:sesgo-varianza` Sesgo y varianza | `slides/02.pptx` | 2026-11-30T09:00:00 |
| 2026-12-08T14:30-06:00 | `externa:sesgo-varianza:3f2a` Afirmación sobre … | https://… | — |
```

## `sources/<course>/GLOSSARY.md` (written by domain-modeling)

```markdown
# <Course>

<One sentence describing what the Course covers.>

## <Área>

**<Término en español>** (<English name>):
<Una o dos oraciones de definición.>
_Avoid_: <sinónimo real>
Concepto: [[concepts/<slug>]]
```

Entries are sorted alphabetically within each area, and areas are sorted alphabetically. `_Avoid_` appears only when a real synonym exists.

This extends the domain-modeling GLOSSARY format with two additions: `(<English name>)` after the term, and a final `Concepto:` line. Area headings replace `## Language`.

## `./GLOSSARY-MAP.md`

Each Course is listed under `## Contexts` as `- [<Course>](./compendium/sources/<course>/GLOSSARY.md): <scope>`. Shared terms go under `## Relationships` in the domain-modeling format, one line per pair of Courses: `- **<Owner Course> → <Course>** (upstream: <Owner Course>; owner of `<Término>`: <Owner Course>; owner of `<Término>`: <Owner Course>): <Course> usa estos términos a través de sus Concepts`. A new shared term adds one `owner of` clause to the existing line.

## `concepts/<slug>.md`

```markdown
---
aliases: [<English name>]
courses: [<course>, …]
tags: [<área>, deleted-source?]
dependencies: [<slug>, …]
links: [<slug>, …]
created: 2026-12-08T14:30-06:00
updated: 2026-12-08T14:30-06:00
---

# <Nombre>

> <Resumen de una línea.>

> [!abstract] Definición
> <Definición.>[^1]

## Intuición
## Formalización
## Notación
| Símbolo | <course A> | <course B> |   ← only when the symbols differ by Course
## Discrepancias                       ← only when there is one
## Casos de uso
## Ejemplos
- [[examples/<name>]]: <qué muestra>
## Relacionados
- [[concepts/<slug>]]
## Historial
- 2026-12-08: creado desde `slides/02.pptx`.
- 2026-12-20: actualizado desde `slides/02.pptx`.
- 2026-12-20: Ejemplo derivado de graded/hw1.pdf

[^1]: [[sources/<course>/slides/02.pptx]], diapositiva 7.
[^2]: [[sources/<course>/notes.pdf#page=12]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): <autor, título, URL>
[^4]: ~~[[sources/<course>/old/notes.pdf#page=3]]~~ (eliminada) #deleted
[^5]: Referencia oficial: <autor, título, capítulo>
```

- Positions: `#page=N` for PDF and ppt (PDF page); `, diapositiva N` for pptx; `, hoja S!A1` for xlsx; `#<heading>` for docx and md; `, celda N` for ipynb; `, línea N` for py and txt.
- Every claim carries at least one footnote. Footnotes carry no change notes. Change notes go in Historial only.

## `examples/<name>.ipynb`

| Cell | Type | Content |
|---|---|---|
| 1 | markdown | `# <Título>`; `Ejemplo derivado` (Derived Example only); **Conceptos**: `<Nombre> (<slug>)` per line; **Fuentes**: vault paths with page or slide |
| 2 | code | every import; `rng = np.random.default_rng(<seed>)` (and any other library seeds) |
| 3…n | markdown/code | one section per idea: Spanish markdown (LaTeX allowed), short English code |
| last | markdown | **Resumen**: one point per Concept tying the results back to it |

Stored with outputs. Every `execution_count` is `null`, and there is no `metadata.kernelspec` and no `metadata.widgets`.

## `assets/`

- Concept images: `assets/<concept-file-name>-<what>.png`.
- Data: `assets/data/<file>` (≤ 1 MB), with one line `- <file>: <origin>` in `assets/data/README.md`.

## Ignore rules (`./.gitignore` additions)

Appended at the end of `.gitignore`. `!compendium/**` must come after the generic Python patterns (`lib/`, `env/`, `*.log`, …), which would otherwise hide Source Material.

```gitignore
# Vault: re-include everything the generic patterns above would hide
!compendium/**
compendium/sources/*/graded/
compendium/.obsidian/workspace*.json
compendium/.obsidian/cache
compendium/.trash/
compendium/**/.ipynb_checkpoints/
compendium/**/__pycache__/
compendium/**/.DS_Store
```

`.cache` (which covers `.cache/compile-sources/`) is already ignored.
