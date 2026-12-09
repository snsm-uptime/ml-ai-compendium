# Contract: `/compile-sources` command

Project skill `.claude/skills/compile-sources/SKILL.md`, front matter `disable-model-invocation: true`, so only the owner can start it.

## Invocation

```text
/compile-sources [<course folder>]
/compile-sources --rebuild [<course folder>]
```

- `<course folder>`: `compendium/sources/<course>` or `<course>`. Any other path, or a folder there that is not a Course, makes the run stop with an error and change nothing.
- No argument: every Course (for an update, every changed Course).

## Update run, step by step

| # | Step | Who | Writes |
|---|---|---|---|
| 1 | Validate the argument; set the run time; `sources-changed.sh [<course>]`. When no Course changed, print "Sin cambios" and stop (no cache is created) | main + script | — |
| 2 | `run-cache.sh find update <changed courses>` to resume, else `run-cache.sh new update <run-time> <changed courses>` | main | cache |
| 3 | `sources-diff.sh --json` per Course | script | cache |
| 4 | `compile-preflight.sh <courses>`; stop on exit code 3 (cache kept) | script | — |
| 5 | `extract.sh` for each added or updated file not already in the cache (removed and renamed files are not read) | script | cache |
| 6 | `reading-batches.sh` per Course | script | cache |
| 7 | One reader subagent per batch, in parallel (`reader.md`) | subagents | cache `proposals/` |
| 8 | `candidates-group.sh`, then one merger subagent per multi-batch Course (`merger.md`) | script + subagent | cache |
| 9 | Merge across Courses: owner ties, clashes, cross-Course Discrepancies, removed-source claims, External Source gaps (WebSearch, query = Concept name only), `rejected-check.sh` | main | cache `plan.json` |
| 10 | Summary in chat, then question rounds Glosarios → Conceptos → Discrepancias → Ejemplos → Referencias oficiales → Afirmaciones sin fuente | main | cache `answers.json` |
| 11 | One writer subagent per Course (`writer.md`): approved Concepts, assets, Examples (each through `example-run.sh` after `compile-preflight.sh --examples`) | subagents | vault, cache `written.json` |
| 12 | Glossary entries and `GLOSSARY-MAP.md` through the domain-modeling skill; `rejected-append.sh` for each rejection | main | vault |
| 13 | `sources-sync.sh <course> <run-time>` per Course, last | script | vault |
| 14 | Print the report; `run-cache.sh done` | main | — |

Any failure from step 4 on leaves the cache in place, prints a partial report with the failing step, and never runs step 13 for an unfinished Course.

## Rebuild run

| # | Step |
|---|---|
| 1 | Validate the argument. A named Course for which `sources-changed.sh` reports changes → refuse with "Ejecute `/compile-sources <course>` primero". With no Course named, skip such Courses and list them in the report |
| 2 | Find the files that do not match current conventions (`concept-check.sh`, notebook structure, glossary format, index header) and count them per Course |
| 3 | Chat summary (convention changed, counts) and one single-select question: `Reconstruir N archivos` (Recomendado) / `Cancelar`. Cancelar → no writes |
| 4 | One rebuild writer subagent per Course (`rebuild-writer.md`). For every file: `rebuild-compare.sh` must pass, otherwise the original is kept and the file is flagged. Examples go through `example-run.sh` |
| 5 | Glossaries through domain-modeling; `sources-sync.sh --index-only` when the index format changed |
| 6 | Report: files rebuilt, sections left out, content placed under the closest section, failed Examples, skipped Courses |

## Subagent inputs and outputs

| Prompt | Receives (paths) | Produces |
|---|---|---|
| `reader.md` | batch entry, extracted text, `.view/` images, Course Glossary, Concept slug list, file outline, `docs/GLOSSARY.md` | `proposals/<course>/<batch>.json` |
| `merger.md` | `<course>.grouped.json`, the Definición of each touched Concept | `proposals/<course>.merged.json` |
| `writer.md` | `plan.json` filtered to approved items of the Course, `answers.json`, existing Concept and Example files, vault-formats contract | vault files, `written.json` entries |
| `rebuild-writer.md` | the files to rebuild, vault-formats contract, the convention that changed | rebuilt files, flags in `rebuild-flags.json` |

Readers never see Graded Material outside their own batch, and their proposals never quote it: a Derived Example candidate records only the tested Concept and the graded path.

## Report (printed, Spanish)

```text
## <course>
- Archivos modificados: N
  - concepts/<slug>.md (nuevo|actualizado|reconstruido)
  - examples/<name>.ipynb
- Ejemplos fallidos: <name>: <last error line>
- Rechazados: N (<keys>)
- Sin esquema (rangos fijos): <file>
```
