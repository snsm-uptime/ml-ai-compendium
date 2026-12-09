---
aliases: [exploratory data analysis]
courses: [machine-learning]
tags: [ciencia-de-datos]
dependencies: []
links: [matriz-de-correlacion, correlacion, multicolinealidad, desbalance-de-clases, escalado-de-variables, imputacion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Análisis exploratorio de datos

> Estudio inicial de los datos para entender sus relaciones antes de elegir un modelo.

> [!abstract] Definición
> El análisis exploratorio busca entender las relaciones entre las características del conjunto de datos antes de elegir un modelo.[^1][^2]

## Intuición

Lo observado en el análisis exploratorio (multicolinealidad, escalas muy distintas, relaciones no estrictamente lineales) guía la elección entre regresión lineal, polinómica o un modelo basado en árboles.[^3]

## Formalización

Tukey propuso el resumen de cinco números: mínimo, máximo, mediana y los cuartiles, que existen para toda distribución y son más robustos ante asimetría y colas pesadas que la media y la desviación estándar.[^4]

Técnicas típicas: diagrama de caja, histograma, diagrama de dispersión, mapa de calor y reducción de dimensionalidad como el PCA.[^4]

## Notación

## Casos de uso

Incluye estadísticas descriptivas (`describe`), un mapa de calor de correlaciones y el recuento de muestras por clase.[^5][^6]

## Ejemplos

## Relacionados

- [[concepts/matriz-de-correlacion]]
- [[concepts/correlacion]]
- [[concepts/multicolinealidad]]
- [[concepts/desbalance-de-clases]]
- [[concepts/escalado-de-variables]]
- [[concepts/imputacion]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 3.
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 7.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Exploratory data analysis», https://en.wikipedia.org/wiki/Exploratory_data_analysis
[^5]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 8.
[^6]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 10.
