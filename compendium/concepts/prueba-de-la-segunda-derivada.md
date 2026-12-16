---
aliases: [second derivative test]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [punto-critico, derivada]
links: [extremo-local, matriz-hessiana]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Prueba de la segunda derivada

> Clasificación de un punto crítico según el signo de la segunda derivada.

> [!abstract] Definición
> La prueba de la segunda derivada clasifica un punto crítico x* según el signo de f″(x*).[^1][^2]

## Intuición

f(x) = x² tiene un mínimo en 0 con f″(0) = 2 > 0, y f(x) = −x² un máximo con f″(0) = −2 < 0.[^3]

## Formalización

Si f″(x*) > 0, x* es un mínimo local (cóncava hacia arriba); si f″(x*) < 0, un máximo local (cóncava hacia abajo); si f″(x*) = 0, la prueba no concluye y se recurre a derivadas de orden superior o a un análisis local.[^1][^2]

## Notación

## Casos de uso

En varias variables la prueba usa la matriz hessiana para decidir si un punto crítico es mínimo local, máximo local o punto de silla.[^4]

En SymPy, sp.solve(sp.diff(f, x), x) da los puntos críticos y sp.diff(f, x, 2).subs(x, c) los clasifica.[^5]

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana

## Relacionados

- [[concepts/punto-critico]]
- [[concepts/derivada]]
- [[concepts/extremo-local]]
- [[concepts/matriz-hessiana]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=8]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 46.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 47.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Second partial derivative test», https://en.wikipedia.org/wiki/Second_partial_derivative_test
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 48.
