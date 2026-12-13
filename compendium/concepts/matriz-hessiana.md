---
aliases: [Hessian matrix]
courses: [calculo-optimizacion]
tags: [calculo]
dependencies: [derivada-parcial, gradiente]
links: [punto-de-silla, prueba-de-la-segunda-derivada, vector-propio]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Matriz hessiana

> Matriz de segundas derivadas parciales que describe la curvatura de una función de varias variables.

> [!abstract] Definición
> La matriz hessiana describe cómo cambian las derivadas parciales del gradiente de una función de varias variables.[^1]

## Intuición

La hessiana describe la curvatura local de una función de varias variables; la de una función convexa es semidefinida positiva.[^2]

## Formalización

La matriz hessiana es la matriz cuadrada de derivadas parciales de segundo orden, H_ij = ∂²f/∂x_i∂x_j; si estas son continuas, la matriz es simétrica.[^2]

## Notación

## Casos de uso

El signo de los autovalores de la hessiana distingue mínimos, máximos y puntos de silla en dimensión n.[^3]

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana

## Relacionados

- [[concepts/derivada-parcial]]
- [[concepts/gradiente]]
- [[concepts/punto-de-silla]]
- [[concepts/prueba-de-la-segunda-derivada]]
- [[concepts/vector-propio]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=8]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Hessian matrix», https://en.wikipedia.org/wiki/Hessian_matrix
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 51.
