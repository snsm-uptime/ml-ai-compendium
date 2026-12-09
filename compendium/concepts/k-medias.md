---
aliases: [k-means]
courses: [machine-learning]
tags: [aprendizaje-no-supervisado]
dependencies: []
links: [similitud-del-coseno]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# K-medias

> Agrupamiento en k clústeres alrededor de sus centroides.

> [!abstract] Definición
> K-medias es un método de cuantización vectorial que particiona $n$ observaciones en $k$ clústeres, asignando cada una al clúster de media (centroide) más cercana.[^1]

## Intuición

El algoritmo estándar (Lloyd) alterna dos pasos hasta converger: asignar cada observación al centroide más cercano y recalcular cada centroide como la media de sus observaciones.[^1]

Supone clústeres esféricos y separables; con valores atípicos o clústeres basados en densidad puede no ajustarse bien a los datos.[^2]

## Formalización

$\arg\min_S \sum_{i=1}^{k} \sum_{x \in S_i} \lVert x - \mu_i \rVert^2$.[^3]

## Notación

- $k$ es el número de clústeres, $S_i$ el conjunto de observaciones del clúster $i$ y $\mu_i$ su centroide, la media de los puntos de $S_i$.[^1]

## Casos de uso

Se ha usado con éxito en segmentación de mercado, visión por computador y astronomía, y en cuantización de color de imágenes.[^1]

Hay que fijar $k$ de antemano, y una mala elección de $k$ puede dar malos resultados.[^1]

## Ejemplos

## Relacionados

- [[concepts/similitud-del-coseno]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «k-means clustering», https://en.wikipedia.org/wiki/K-means_clustering
[^2]: ⚠️ Fuente externa (no provista por el dueño): Google for Developers, «What is k-means clustering?», https://developers.google.com/machine-learning/clustering/kmeans/overview
[^3]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
