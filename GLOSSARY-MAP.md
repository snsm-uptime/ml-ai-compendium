# Glossary Map

## Contexts

- [Compendium](./docs/GLOSSARY.md): the vocabulary of the compendium itself (Concept, Course, Source Material, provenance)
- [Probabilidad y Estadística](./compendium/sources/probabilidad-estadistica/GLOSSARY.md): probabilidad, estadística descriptiva e inferencial, distribuciones, teoría de la información y métricas de evaluación de clasificadores aplicadas a la IA
- [Machine Learning](./compendium/sources/machine-learning/GLOSSARY.md): modelos de aprendizaje supervisado (regresión, clasificación, árboles, ensambles y máquinas de soporte vectorial), su optimización, regularización, evaluación y preprocesamiento

Each Course adds its own context at `compendium/sources/<course>/GLOSSARY.md` when its first run creates it.

## Relationships

- **Compendium → every Course** (upstream: Compendium; owner of `Concept`, `Course`, `Source Material`: Compendium): Course Glossaries use the Compendium's vocabulary to describe their terms
- **Probabilidad y Estadística → Machine Learning** (upstream: Probabilidad y Estadística; owner of `Correlación`: Probabilidad y Estadística; owner of `Coeficiente de determinación`: Probabilidad y Estadística): Machine Learning usa estos términos al evaluar y diagnosticar modelos de regresión

## Notes

- An ML or AI term taught by several Courses is owned by the first Course that taught it; later Courses reference it through a relationship here and never define it again.
- When two Courses introduce the same new term in one run, the owner is the Course whose Source Material containing the term changed earliest, unless the owner of the compendium picks otherwise.
- A Course Glossary lists only the terms its Course owns; terms it shares appear only as relationships here.
