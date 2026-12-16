---
name: compile-sources
description: Bring the compendium up to date with the Source Material that changed in one Course or in all of them, or rebuild existing content to current conventions.
disable-model-invocation: true
---

# Compile Sources

```text
/compile-sources [<course folder>]
/compile-sources --rebuild [<course folder>]
```

`<course folder>` is `<course>` or `compendium/sources/<course>`. Run every script from the repository root; each one prints its usage on a bad argument. The formats live in `specs/001-compile-sources/contracts/` (`vault-formats.md`, `run-cache.md`, `command.md`).

Hard rules for every run:

- The run writes to the vault only after the owner answers the last plan question.
- `index.csv` and `history.md` change only through `.agents/shared/sh/sources-sync.sh`, and sync is each Course's last step.
- Course Glossaries and `GLOSSARY-MAP.md` change only through `harness:domain-modeling`.
- The run never commits; the owner reviews `git status` and commits.
- Every subagent is a general-purpose Agent started with a fresh context and given paths only.

With `--rebuild`, follow [Rebuild run](#rebuild-run); otherwise follow [Update run](#update-run).

## Update run

Keep the run cache path as `<cache>` and track the step with `.agents/shared/sh/run-cache.sh step <cache> <step>` after each step below.

1. **Changed Courses.** With an argument, `.agents/shared/sh/sources-changed.sh <arg>`; exit 2 means a bad path: print the error and stop, changing nothing. Set `<run-time>` to `TZ=America/Costa_Rica date '+%Y-%m-%dT%H:%M%:z'`. No output → print `Sin cambios` and stop (no cache).
2. **Cache.** `.agents/shared/sh/run-cache.sh find update <courses…>`. When it prints a folder, resume from it ([Resume](#resume)). Otherwise `.agents/shared/sh/run-cache.sh new update <run-time> <courses…>`.
3. **Diff.** Per Course: `.agents/shared/sh/run-cache.sh record <cache> <course>` and show `.agents/shared/sh/sources-diff.sh <course>` in chat. Step `diff`.
4. **Preflight.** `.agents/shared/sh/compile-preflight.sh <courses…>`. Exit 3 → print its output and stop, keeping the cache. Step `preflight`.
5. **Extract.** For each `added`, `updated` and `renamed` file in `state.json.diff` not already extracted: `.agents/shared/sh/extract.sh compendium/sources/<course>/<path> <cache>/extract/<course> --course-root compendium/sources/<course>`. A file whose extraction fails with `unsupported extension` goes to the report under `Sin extraer`; any other failure stops the run. Step `extract`.
6. **Batches.** `.agents/shared/sh/reading-batches.sh <course> <cache>` per Course. Record every `section` batch with `no_outline: true` for the report under `Sin esquema (rangos fijos)`.
7. **Read.** One reader subagent per batch, all in parallel: prompt = `.agents/skills/compile-sources/reader.md` plus `<cache>`, `<course>` and the batch id. Each writes `<cache>/proposals/<course>/<batch>.json`; check every file parses with `jq`. Step `read`.
8. **Merge.** `.agents/shared/sh/candidates-group.sh <cache> <course>` per Course. For a Course with more than one batch, one merger subagent (`merger.md`, given `<cache>` and `<course>`); for a single-batch Course copy `<course>.grouped.json` to `<course>.merged.json`. Step `merge`.
9. **Plan.** Build `<cache>/plan.json` as [rounds.md](rounds.md) says. Step `plan`.
10. **Ask.** Run the question rounds of [rounds.md](rounds.md), saving each answer as it arrives.
11. **Write.** For each Course with approved Concepts or Examples, write `<cache>/write/<course>.json` (`run_time` plus the approved items assigned to that Course, each with its proposal data and answer). When Examples are approved: `uv add --group examples <lib>` for each approved new library, then `.agents/shared/sh/compile-preflight.sh --examples` (exit 3 → stop, cache kept). Then one writer subagent per Course in parallel (`writer.md`, given `<cache>` and `<course>`). Afterwards:
    - merge every `written.<course>.json` into `<cache>/written.json`;
    - run `.agents/shared/sh/concept-check.sh` on every written Concept and put findings in the report;
    - for each Derived Example, `.agents/shared/sh/derived-check.sh <cache>/extract/<course>/graded/<file>.txt compendium/examples/<name>/<name>.ipynb`; on any overlap delete the notebook and its folder, remove its `## Ejemplos` line and report it as failed.
    Step `write`.
12. **Glossaries and rejections.** Invoke `harness:domain-modeling` once, passing the approved Glosarios entries with their owning Course and the relationships, and say: these terms, owners and clashes were **already decided by the owner in the Glosarios round** (see `docs/adr/0001-compile-sources-writes-glossaries-non-interactively.md`); write them without re-asking ownership or challenging terms; only flag a conflict with an existing entry (flags go to the report). It writes:
    - `compendium/sources/<course>/GLOSSARY.md` in the contract format: `# <Course>`, a one-sentence scope, `## <Área>` headings sorted alphabetically, entries sorted alphabetically, `**<Término>** (<English name>):`, the definition, `_Avoid_:` only for a real synonym, `Concepto: [[concepts/<slug>]]`;
    - each new Course under `## Contexts` of `GLOSSARY-MAP.md` as `- [<Course>](./compendium/sources/<course>/GLOSSARY.md): <scope>`;
    - each relationship under `## Relationships` as `**<Owner Course> → <Course>** (upstream: <Owner Course>; owner of \`<Término>\`: <Owner Course>; …)`, adding one `owner of` clause per newly shared term to an existing line.

    A removed Source Material file leaves its glossary entry as is. Then, for every rejected item of any section (including a clash answered `Rechazar el término`, recorded under its `clash:` key), call `.agents/shared/sh/rejected-append.sh <course> <run-time> <key> <label> <source> <last-change>` once per source file; an `externa:` item uses its URL and `—`. Owner ties (`dueno:`) are never recorded. Step `glossary`.
13. **Sync.** `.agents/shared/sh/sources-sync.sh <course> <run-time>` for each Course, last. Step `sync`.
14. **Report and clean up.** Print the [Report](#report), then `.agents/shared/sh/run-cache.sh done <cache>`.

**Failure.** If any step from 4 on fails, stop there: print the partial report naming the failing step, keep the cache, and skip step 13 for every Course whose writes did not finish.

### Resume

When step 2 finds a kept folder, reuse it:

1. `.agents/shared/sh/run-cache.sh stale <cache>` lists files changed since the failed run. Delete their `extract/` entries and every proposal from a batch that read them, then run `.agents/shared/sh/run-cache.sh record <cache> <course>` again for their Courses.
2. Repeat from the step after the last one completed in `state.json.step`, redoing steps 5–8 only for stale files or missing outputs.
3. In the rounds, reuse an `answers.json` entry when its key is still in the new plan and its `sources_fp` matches `.agents/shared/sh/run-cache.sh fp` of the item's sources now; ask again otherwise.
4. Skip every item listed in `written.json` or `written.<course>.json`.

On success, `.agents/shared/sh/run-cache.sh done <cache>` deletes the folder as usual.

## Rebuild run

A rebuild restructures existing content to current conventions without reading Source Material or changing content.

1. **Changed Courses.** `.agents/shared/sh/sources-changed.sh [<course>]` (exit 2 → print and stop). A named Course that it prints → refuse with ``Ejecute `/compile-sources <course>` primero`` and stop. With no Course named, rebuild every Course it does not print and list the printed ones in the report as skipped. `.agents/shared/sh/run-cache.sh new rebuild <run-time> <courses…>`.
2. **Find nonconforming files**, per Course:
   - Concepts whose `courses` holds the Course: `.agents/shared/sh/concept-check.sh`;
   - Examples linked from those Concepts: cell structure per the contract, checked with `jq` (title cell, imports-and-seed cell, Resumen last, `execution_count` all null, no `metadata.kernelspec`);
   - the Course Glossary against the contract glossary format;
   - `index.csv` whose first line is not `path,extension,size,last_change`.
   Step `check`.
3. **Confirm.** Show the convention that changed and the file counts per Course, then one single-select question: `Reconstruir N archivos` (Recomendado) / `Cancelar`. Cancelar → stop with no writes and delete the cache. Step `plan`.
4. **Index.** When a Source Index is nonconforming: `.agents/shared/sh/sources-sync.sh <course> <run-time> --index-only`.
5. **Rebuild.** One rebuild writer subagent per Course (`rebuild-writer.md`, given `<cache>`, `<course>`, the convention and its file list). For each rebuilt file in `<cache>/rebuild/`: `.agents/shared/sh/rebuild-compare.sh <original> <rebuilt>` must pass, otherwise keep the original and flag the file. A passing Concept replaces the original. A passing Example goes through `.agents/shared/sh/example-run.sh <cache>/rebuild/examples/<name>/<name>.ipynb compendium/examples/<name>/<name>.ipynb`, which leaves the original on failure. Step `write`.
6. **Glossaries.** Pass nonconforming Course Glossaries to `harness:domain-modeling` to restructure in the contract format without changing any entry's wording; check each with `.agents/shared/sh/rebuild-compare.sh`. Step `glossary`.
7. **Report** (files rebuilt, flags from `rebuild-flags.json`, failed Examples, skipped Courses), then `.agents/shared/sh/run-cache.sh done <cache>`.

A rebuild leaves `history.md` and `rejected.md` untouched.

## Report

Build `<cache>/report.md` as the run goes, and print it at the end in Spanish, one block per Course:

```text
## <course>
- Archivos modificados: N
  - concepts/<slug>.md (nuevo|actualizado|reconstruido)
  - examples/<name>/<name>.ipynb
- Sin cambios de contenido: N (<slugs>)
- Ejemplos fallidos: <name>: <last error line>
- Rechazados: N (<keys>)
- Sin esquema (rangos fijos): <file>
- Sin extraer: <file>
```

Add, when they apply: `concept-check.sh` findings, domain-modeling flags, rebuild flags (sections left out, content placed under the closest section), Courses skipped by a rebuild, and for a failed run the failing step. End with: `Compile Sources no hace commits: revise git status y haga commit.`
