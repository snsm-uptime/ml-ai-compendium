---
aliases: [critical point]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [derivada, gradiente]
links: [prueba-de-la-segunda-derivada, extremo-local, punto-de-silla]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Punto crítico

> Punto donde la derivada se anula o no existe; candidato a extremo.

> [!abstract] Definición
> Un punto crítico es un punto donde la derivada de f se anula o no existe; es candidato a máximo o mínimo.[^1]

## Intuición

Todo máximo o mínimo local en el interior del dominio es un punto crítico, pero no todo punto crítico es un extremo.[^2]

## Formalización

Para encontrarlos se requiere continuidad en el intervalo de interés, diferenciabilidad en el punto y f′(x*) = 0.[^3][^4][^1]

En varias variables, los puntos críticos son aquellos con ∇f(x*) = 0 o donde el gradiente no existe.[^4][^5]

## Notación

## Casos de uso

Con SymPy, sp.solve(sp.diff(f, x), x) da los puntos críticos y sp.diff(f, x, 2).subs(x, c) permite clasificarlos.[^6]

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana

## Relacionados

- [[concepts/derivada]]
- [[concepts/gradiente]]
- [[concepts/prueba-de-la-segunda-derivada]]
- [[concepts/extremo-local]]
- [[concepts/punto-de-silla]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-09: creado desde `assets/apuntes.pdf`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 46.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Critical point (mathematics)», https://en.wikipedia.org/wiki/Critical_point_(mathematics)
[^3]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=7]]
[^4]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=8]]
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 49.
[^6]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 48.
