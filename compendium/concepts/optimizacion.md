---
aliases: [optimization]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: []
links: [funcion-objetivo, restriccion, extremo-local, extremo-global, descenso-de-gradiente]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Optimización

> Búsqueda de los valores que maximizan o minimizan una función.

> [!abstract] Definición
> Optimizar una función es encontrar los valores que hacen que alcance su valor máximo o mínimo.[^1][^2]

## Intuición

Optimizar es elegir la mejor alternativa según un criterio de entre un conjunto de candidatas; los problemas se dividen en optimización discreta y continua.[^3]

## Formalización

La optimización multivariada busca máximos y mínimos de una función f(x₁, x₂, …, xₙ), considerando múltiples direcciones.[^4] Los extremos se clasifican en locales y globales.[^1]

## Notación

## Casos de uso

En Machine Learning se optimiza al ajustar pesos minimizando el error, al maximizar la probabilidad de los datos observados o al buscar la política que maximiza la recompensa esperada.[^1][^2]

## Ejemplos

- [[examples/optimizacion_con_restriccion_region_factible/optimizacion_con_restriccion_region_factible]]: mínimo libre frente a mínimo sujeto a x + y ≤ 1: región factible sombreada y óptimo en su frontera, hallado por muestreo, con SLSQP y por proyección

## Relacionados

- [[concepts/funcion-objetivo]]
- [[concepts/restriccion]]
- [[concepts/extremo-local]]
- [[concepts/extremo-global]]
- [[concepts/descenso-de-gradiente]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=7]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 44.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Mathematical optimization», https://en.wikipedia.org/wiki/Mathematical_optimization
[^4]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=8]]
