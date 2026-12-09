# Quickstart: validating Compile Sources

How to check that the feature works end to end. The formats are in [contracts/](./contracts/), and the entities are in [data-model.md](./data-model.md).

## Prerequisites

```bash
sudo apt install poppler-utils pandoc libreoffice-impress jq
uv sync --group compile --group examples
tests/run.sh                      # all script tests pass
```

Use a scratch Course so that real Source Material is not touched: `mkdir -p compendium/sources/demo`. Delete it afterwards, together with any `concepts/` and `examples/` files the run wrote.

## 1. Change detection and sync (US1)

1. Put `a.pdf`, `b.md` and `graded/hw.pdf` in `compendium/sources/demo/`.
2. `scripts/sources-changed.sh` prints `demo`. `scripts/sources-diff.sh demo` prints three `added` bullets, and `git status` shows that nothing was written.
3. `/compile-sources demo` and reject every item. **Expect**: `history.md` with the title and one `## …-06:00` heading, `index.md` with 3 rows sorted by path, and `rejected.md` with the rejections.
4. Run `/compile-sources demo` again. **Expect**: "Sin cambios", and `index.md` and `history.md` unchanged (`git diff --stat` is empty for them).
5. `mv compendium/sources/demo/b.md compendium/sources/demo/graded/b.md`, then `scripts/sources-diff.sh demo`. **Expect**: `` - renamed `b.md` → `graded/b.md` ``.
6. `/compile-sources compendium/concepts`. **Expect**: an error, and nothing written.

## 2. Preflight (US1-4)

`tests/test_preflight.sh` covers this with a `PATH` that holds only the tools under test. To check it by hand before installing poppler: add a new `.pdf` and run `scripts/compile-preflight.sh demo`. **Expect**: exit code 3 and `sudo apt install poppler-utils`. With only a new `.md` file: **Expect**: exit code 0.

## 3. Glossary, Concepts and rejections (US2, US3)

1. Add a short PDF that defines one new term (for example "sesgo") and uses one term already owned by another Course.
2. `/compile-sources demo`. **Expect**: a summary first, then the rounds in the order Glosarios → Conceptos → … with `Nuevos 1/N` headers and at most 4 options per question.
3. Approve the new term and its Concept. **Expect**: an entry in `compendium/sources/demo/GLOSSARY.md` in the contract format, a `**<Owner> → demo**` line in `GLOSSARY-MAP.md`, `demo` added to the shared Concept's `courses`, and `scripts/concept-check.sh compendium/concepts/*.md` passing.
4. Reject one Concept, then touch an unrelated file and run again. **Expect**: the rejected Concept is not proposed, and it is counted as skipped in the summary. Touch its PDF (`touch` changes the last change) and run again. **Expect**: it is proposed again.

## 4. Examples (US4)

1. Approve one Example and one Derived Example from `graded/hw.pdf`.
2. **Expect**: both notebooks have outputs, `jq '[.cells[].execution_count] | unique' file.ipynb` gives `[null]`, and there is no `metadata.kernelspec`.
3. `scripts/derived-check.sh <cache extract of hw.pdf> compendium/examples/<derived>.ipynb` reports no overlap. The graded file name appears only in the Concept's Historial (`grep -r "hw.pdf" compendium/concepts compendium/examples`).
4. Break an Example on purpose (an import of a missing module in the writer's draft). **Expect**: the notebook is not written, and the report lists it under "Ejemplos fallidos".

## 5. Failure and resume (US6-4, US6-5)

1. Start `/compile-sources demo` after adding a file, answer the Glosarios round, then interrupt the session.
2. **Expect**: `.cache/compile-sources/<run>/` still exists, and `scripts/sources-changed.sh` still prints `demo`.
3. Run again. **Expect**: no extraction for unchanged files, no Glosarios questions already answered, and the folder deleted after success.

## 6. Rebuild (US5)

1. Commit the vault. Rename the `## Casos de uso` heading in the vault-formats contract and the writer prompt (a test convention change).
2. `/compile-sources --rebuild demo`. **Expect**: a single `Reconstruir N archivos` / `Cancelar` question. Pick Cancelar and check that `git status` is clean.
3. Run again and confirm. **Expect**: `scripts/rebuild-compare.sh` passes for every file (claims, citations and Historial unchanged), each Concept has a new `Formato actualizado (…)` bullet, and `history.md` and `rejected.md` are untouched.
4. Add a new file to `demo` and run `/compile-sources --rebuild demo`. **Expect**: a refusal that names `/compile-sources demo`.

## 7. Hygiene (US6)

- `git log` shows no new commits after any run.
- `git check-ignore compendium/sources/demo/graded/hw.pdf` matches, while the file still shows in Obsidian.
- `git status --porcelain compendium/.obsidian` lists no `workspace*.json` file.
