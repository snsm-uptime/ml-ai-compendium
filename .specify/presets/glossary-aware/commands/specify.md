## Glossary and backlog (before)

1. If `GLOSSARY-MAP.md` exists at the repo root, read it and pick the bounded context this feature belongs to. If the context is unclear, ask the user before continuing. Then read that context's `GLOSSARY.md`. Without a map, read the root `GLOSSARY.md` if it exists. If neither exists, continue without creating one.
2. Use the glossary's canonical terms throughout the spec; never use a term listed under `_Avoid_`.
3. If the feature description names a file under `docs/backlog/`, read that file and use it as the feature description. If its frontmatter `spec:` is not empty, stop here: report the linked spec to the user and do not run any of the steps below.

{CORE_TEMPLATE}

## Glossary and backlog (after)

1. If a domain term was resolved or its meaning changed while writing this spec, invoke `domain-modeling` (via the `Skill` tool in Claude Code, or by reading its `SKILL.md` in Antigravity) and update the glossary inline. Do not edit `GLOSSARY.md` or `GLOSSARY-MAP.md` any other way.
2. If the feature description named a backlog item under `docs/backlog/`, set its frontmatter `spec:` to the `feature_directory` value from `.specify/feature.json` (for example `spec: specs/002-my-feature`). Change nothing else in that file.
