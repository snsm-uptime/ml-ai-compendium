---
aliases: [feasible region]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [restriccion]
links: [optimizacion, funcion-objetivo]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Región factible

> Conjunto de puntos que cumplen todas las restricciones de un problema de optimización.

> [!abstract] Definición
> La región factible es la zona donde buscar la solución cuando hay restricciones, por ejemplo x ≤ 1.[^1][^2]

## Intuición

Para minimizar (x − 3)² + 1 con x ≤ 1, el mínimo natural en x = 3 queda fuera y el mejor punto compatible está en la frontera, x = 1 (f = 5).[^1][^2]

## Formalización

Si las restricciones son contradictorias, la región factible es vacía; en programación lineal el óptimo suele estar en un vértice de la región, mientras que en la no lineal puede ser no convexa.[^3]

## Notación

## Casos de uso

## Ejemplos

- [[examples/optimizacion_con_restriccion_region_factible/optimizacion_con_restriccion_region_factible]]: mínimo libre frente a mínimo sujeto a x + y ≤ 1: región factible sombreada y óptimo en su frontera, hallado por muestreo, con SLSQP y por proyección

## Relacionados

- [[concepts/restriccion]]
- [[concepts/optimizacion]]
- [[concepts/funcion-objetivo]]

## Historial

- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 60.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 61.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Feasible region», https://en.wikipedia.org/wiki/Feasible_region
