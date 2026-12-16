# Glossary Map

## Contexts

- [Compendium](./docs/GLOSSARY.md): the vocabulary of the compendium itself (Concept, Course, Source Material, provenance)
- [Probabilidad y Estadística](./compendium/sources/probabilidad-estadistica/GLOSSARY.md): probabilidad, estadística descriptiva e inferencial, distribuciones, teoría de la información y métricas de evaluación de clasificadores aplicadas a la IA
- [Machine Learning](./compendium/sources/machine-learning/GLOSSARY.md): modelos de aprendizaje supervisado (regresión, clasificación, árboles, ensambles y máquinas de soporte vectorial), su optimización, regularización, evaluación y preprocesamiento
- [Big Data Science](./compendium/sources/big-data-science/GLOSSARY.md): fundamentos de la inteligencia artificial y sus tipos, paradigmas de aprendizaje automático, evaluación de modelos, aprendizaje profundo, procesamiento del lenguaje natural, visión por computadora, Big Data y ética en la IA
- [Álgebra Lineal](./compendium/sources/algebra-lineal/GLOSSARY.md): vectores, matrices y tensores, sus operaciones, valores y vectores propios, descomposiciones matriciales, espacios vectoriales y transformaciones lineales aplicados a la IA
- [Cálculo y Optimización](./compendium/sources/calculo-optimizacion/GLOSSARY.md): cálculo diferencial e integral, integración numérica y análisis del error, y optimización de funciones con descenso de gradiente y optimizadores adaptativos

Each Course adds its own context at `compendium/sources/<course>/GLOSSARY.md` when its first run creates it.

## Relationships

- **Compendium → every Course** (upstream: Compendium; owner of `Concept`, `Course`, `Source Material`: Compendium): Course Glossaries use the Compendium's vocabulary to describe their terms
- **Probabilidad y Estadística → Machine Learning** (upstream: Probabilidad y Estadística; owner of `Correlación`: Probabilidad y Estadística; owner of `Coeficiente de determinación`: Probabilidad y Estadística): Machine Learning usa estos términos al evaluar y diagnosticar modelos de regresión
- **Machine Learning → Big Data Science** (upstream: Machine Learning; owner of `División entrenamiento-prueba`: Machine Learning; owner of `Validación cruzada`: Machine Learning; owner of `Regresión lineal`: Machine Learning; owner of `Regresión logística`: Machine Learning; owner of `Máquina de soporte vectorial`: Machine Learning; owner of `Árbol de decisión`: Machine Learning; owner of `Bosque aleatorio`: Machine Learning; owner of `K-medias`: Machine Learning): Big Data Science presenta estos algoritmos y técnicas de evaluación como ejemplos de los paradigmas de aprendizaje automático
- **Machine Learning → Cálculo y Optimización** (upstream: Machine Learning; owner of `Descenso de gradiente`: Machine Learning; owner of `Tasa de aprendizaje`: Machine Learning; owner of `Función de coste`: Machine Learning): Cálculo y Optimización presenta el descenso de gradiente y la tasa de aprendizaje como método general de optimización numérica
- **Machine Learning → Álgebra Lineal** (upstream: Machine Learning; owner of `Vector propio`: Machine Learning; owner of `Descomposición en valores singulares`: Machine Learning; owner of `Similitud del coseno`: Machine Learning): Álgebra Lineal estudia estos términos como herramientas de factorización de matrices y de comparación de vectores
- **Big Data Science → Álgebra Lineal** (upstream: Big Data Science; owner of `Análisis de componentes principales`: Big Data Science): Álgebra Lineal deriva el análisis de componentes principales a partir de los vectores propios de la matriz de covarianza

## Notes

- An ML or AI term taught by several Courses is owned by the first Course that taught it; later Courses reference it through a relationship here and never define it again.
- When two Courses introduce the same new term in one run, the owner is the Course whose Source Material containing the term changed earliest, unless the owner of the compendium picks otherwise.
- A Course Glossary lists only the terms its Course owns; terms it shares appear only as relationships here.
