---
aliases: [constraint]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [optimizacion]
links: [funcion-objetivo, regularizacion, multiplicador-de-lagrange]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Restricción

> Condición que las variables de un problema de optimización deben cumplir.

> [!abstract] Definición
> Las restricciones son condiciones adicionales, ecuaciones o desigualdades, que las variables deben cumplir y que limitan las soluciones viables de un problema de optimización.[^1][^2]

## Intuición

Al añadir una restricción el óptimo puede dejar de estar donde indica el cálculo libre y quedar en la frontera de la región factible.[^3][^4]

## Formalización

Minimizar (x − 3)² + 1 sujeto a x ≤ 1 lleva el óptimo de x = 3 a la frontera x = 1.[^5][^4]

## Notación

- Las restricciones se clasifican en de igualdad, de desigualdad y enteras; el conjunto de soluciones que las cumplen todas es el conjunto factible.[^6]

## Casos de uso

Hay restricciones de recursos, de tiempo, de capacidad, de calidad y de regularización, como ‖w‖ ≤ C.[^1][^2]

## Ejemplos

- [[examples/optimizacion_con_restriccion_region_factible/optimizacion_con_restriccion_region_factible]]: mínimo libre frente a mínimo sujeto a x + y ≤ 1: región factible sombreada y óptimo en su frontera, hallado por muestreo, con SLSQP y por proyección

## Relacionados

- [[concepts/optimizacion]]
- [[concepts/funcion-objetivo]]
- [[concepts/regularizacion]]
- [[concepts/multiplicador-de-lagrange]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=9]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 58.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 59.
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 61.
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 60.
[^6]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Constraint (mathematics)», https://en.wikipedia.org/wiki/Constraint_(mathematics)
