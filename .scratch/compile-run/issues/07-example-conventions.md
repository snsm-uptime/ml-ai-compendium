# Example conventions

Type: grilling
Status: resolved
Assignee: Sebastian Soto M
Blocked by: 01

## Question

How is an Example notebook built: cell structure, the opening cell listing its Concepts, the Python environment and dependency management, where datasets live, whether notebooks are committed with outputs, and the rules that make a Derived Example far enough from its Graded Material?

## Answer

- **Cells**: (1) markdown `# <Spanish title>` with **Conceptos** (Spanish name plus slug, plain text) and **Fuentes** (plain vault paths with page or slide); (2) one code cell with all imports and a fixed random seed; (3) one section per idea, Spanish markdown (LaTeX allowed) alternating with short English code; (4) a closing **Resumen** cell tying results back to each Concept. A Derived Example says `Ejemplo derivado` in its opening cell and never names its Graded Material.
- **Environment**: one `uv` project at the repo root: `pyproject.toml` with an `examples` dependency group, committed `uv.lock`, `.python-version` 3.12. Notebooks run with `uv run jupyter ...`. A new library is added with `uv add --group examples` and shown in the plan. No per-notebook environments.
- **Data**, in order of preference: generated in the notebook with the seed; library datasets (e.g. `sklearn.datasets`); small committed files (≤ 1 MB) in `compendium/assets/data/` with a one-line origin each in `compendium/assets/data/README.md`. Source Material data is referenced by path, never copied. Graded Material data is never used, not even its values.
- **Outputs**: the run executes each new or changed Example top to bottom (`uv run jupyter nbconvert --execute --inplace`) and commits it with outputs, execution counts and kernel metadata stripped. A failing Example is not written, and the failure is reported at the end of the run.
- **Derived Example distance**: keeps only the Concept the graded item tests; every name, variable and story context replaced (ideally another domain); every value and dataset replaced; no sentence of the question or solution reused or paraphrased line by line; final results differ from the original's. The graded file name appears only in the plan and in the Concept's `## Historial` (`Ejemplo derivado de graded/<file>`).
- **Plan**: an **Ejemplos** dialog round after Conceptos in [Plan approval](06-plan-approval.md): notebook name, Concepts, nuevo/modificar, new libraries, `derivado de graded/<file>`. Rejecting a Concept drops its Examples; rejected Examples go to `rejected.md`.
- **Existing Examples**: new material with a different setting, model or dataset gets a new notebook; an existing one is changed ("modificar" in the plan) only for a fix or a short variation of the same setup; never split or renamed.
- **Course notebooks** (non-graded Source Material): code is rewritten, not copied (short idioms are fine); the notebook is listed under Fuentes.
- **Graded file changes**: removed → the Derived Example stays, and the Concept's Historial records the removal; updated → the plan proposes re-checking the Derived Example against the distance rules as a "modificar" item.
- **Glossary**: the Example definition was sharpened to cover several Concepts.
