## Glossary (before)

1. If `GLOSSARY-MAP.md` exists at the repo root, read it and pick the bounded context this feature belongs to. If the context is unclear, ask the user before continuing. Then read that context's `GLOSSARY.md`. Without a map, read the root `GLOSSARY.md` if it exists. If neither exists, continue without creating one.
2. Use the glossary's canonical terms in questions and in spec edits; never use a term listed under `_Avoid_`. Treat a spec term that conflicts with the glossary as an ambiguity worth asking about.

{CORE_TEMPLATE}

## Glossary (after)

If a domain term was resolved or its meaning changed during clarification, invoke `domain-modeling` (via the `Skill` tool in Claude Code, or by reading its `SKILL.md` in Antigravity) and update the glossary inline. Do not edit `GLOSSARY.md` or `GLOSSARY-MAP.md` any other way.
