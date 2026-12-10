---
aliases: [vector subspace]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [espacio-vectorial]
links: [base, reduccion-de-dimensionalidad]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Subespacio vectorial

> Parte de un espacio vectorial que es a su vez espacio vectorial.

> [!abstract] Definición
> Un subespacio vectorial de $V$ es un subconjunto no vacío $U \subseteq V$ que, con las mismas operaciones de $V$, tiene estructura de espacio vectorial sobre $K$.[^1][^2]

## Intuición

El conjunto solución de un sistema lineal homogéneo y el núcleo de una aplicación lineal son subespacios.[^3]

## Formalización

Un subconjunto no vacío $W$ de $V$ es subespacio si para todo $w_1, w_2 \in W$ y $\alpha, \beta \in K$ se cumple $\alpha w_1 + \beta w_2 \in W$.[^3]

## Notación

## Casos de uso

La reducción de dimensionalidad proyecta los datos sobre un subespacio de menor dimensión preservando la mayor parte de la varianza.[^4]

## Ejemplos

## Relacionados

- [[concepts/base]]
- [[concepts/reduccion-de-dimensionalidad]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=13]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 65.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Linear subspace», https://en.wikipedia.org/wiki/Linear_subspace
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 69.
