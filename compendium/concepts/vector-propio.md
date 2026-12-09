---
aliases: [eigenvector]
courses: [machine-learning]
tags: [algebra-lineal]
dependencies: []
links: [descomposicion-en-valores-singulares, covarianza]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Vector propio

> Vector no nulo que una matriz solo escala, sin cambiar su dirección.

> [!abstract] Definición
> Un vector propio de una matriz $A$ es un vector no nulo $v$ cuya dirección no cambia al aplicarle $A$, que solo lo escala por un valor propio $\lambda$.[^1] En general, un vector propio de una transformación lineal $T$ es un vector no nulo que $T$ solo escala por un factor constante $\lambda$, el valor propio: $T(v) = \lambda v$.[^2]

## Intuición

Aunque la transformación rote, estire o cizalle los vectores, un vector propio conserva su dirección: queda sobre una recta que la transformación lleva en sí misma (un $\lambda$ negativo lo invierte).[^2]

## Formalización

$Av = \lambda v$.[^1]

## Notación

- Para una matriz $A$ de $n \times n$, $Av = \lambda v$ equivale a $(A - \lambda I)v = 0$; hay soluciones no nulas solo si $\det(A - \lambda I) = 0$, cuyas raíces son los valores propios.[^2]

## Casos de uso

En el análisis de componentes principales, los vectores propios de la matriz de covarianza dan las componentes principales y sus valores propios la varianza que explica cada una.[^2]

El PageRank de Google se obtiene del vector propio principal de una matriz de adyacencia modificada del grafo de la web.[^2]

## Ejemplos

## Relacionados

- [[concepts/descomposicion-en-valores-singulares]]
- [[concepts/covarianza]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Eigenvalues and eigenvectors», https://en.wikipedia.org/wiki/Eigenvalues_and_eigenvectors
