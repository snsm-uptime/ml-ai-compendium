# Glossary Map

## Contexts

- [Compendium](./docs/GLOSSARY.md): the vocabulary of the compendium itself (Concept, Course, Source Material, provenance)

Each Course adds its own context at `sources/<course>/GLOSSARY.md` when its first run creates it.

## Relationships

- **Compendium → every Course** (upstream: Compendium; owner of `Concept`, `Course`, `Source Material`: Compendium): Course Glossaries use the Compendium's vocabulary to describe their terms

## Notes

- An ML or AI term taught by several Courses is owned by the first Course that taught it; later Courses reference it through a relationship here and never define it again.
