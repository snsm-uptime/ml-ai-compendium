# Vault layout

Type: grilling
Status: resolved
Blocked by:

## Question

The Obsidian vault is named "compendium". Is `compendium/` a folder inside the repo that holds `concepts/`, `examples/` and `sources/`, or is the repo root the vault? Where do `docs/`, `scripts/` and the glossaries sit relative to it, and what path do Obsidian links start from?

## Answer

- `compendium/` is the Obsidian vault and holds all study content: `concepts/`, `examples/`, `assets/` and `sources/<course>/` (with each Course's `GLOSSARY.md`, `history.md`, `index.md` and `graded/`). Source Material sits inside the vault so footnote links and Course Glossary links resolve; Graded Material shows locally but stays gitignored.
- Outside the vault: `GLOSSARY-MAP.md`, `docs/` (including `docs/GLOSSARY.md`), `scripts/`, `.specify/`, `.claude/`, `AGENTS.md`. `GLOSSARY-MAP.md` links Course Glossaries with plain Markdown paths: `./compendium/sources/<course>/GLOSSARY.md`.
- Obsidian links use "Absolute path in vault", `.md` extension omitted: `[[concepts/gradient-descent|Descenso de gradiente]]`, `[[sources/<course>/semana-03.pdf#page=12]]`, `[[examples/<name>.ipynb]]`.
- `compendium/.obsidian/` is committed except `workspace*.json` and `cache`.
- Concept-owned images (not Source Material) go in `compendium/assets/`, set as the attachment folder, named `<concept-file-name>-<what>.png` in English.
