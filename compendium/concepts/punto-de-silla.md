---
aliases: [saddle point]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [gradiente, matriz-hessiana]
links: [punto-critico]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Punto de silla

> Punto con gradiente nulo en el que la función sube en unas direcciones y baja en otras.

> [!abstract] Definición
> Un punto de silla es un punto con gradiente nulo que no es extremo: en unas direcciones la función crece y en otras decrece.[^1][^2]

## Intuición

f(x, y) = x² − y² tiene ∇f = (0, 0) en el origen, pero crece a lo largo del eje x y decrece a lo largo del eje y; la superficie tiene forma de silla de montar y sus curvas de nivel son hipérbolas.[^1][^2]

## Formalización

Se distingue de mínimos y máximos por el signo de los autovalores de la matriz hessiana.[^1]

## Notación

## Casos de uso

Un punto crítico es de silla cuando la hessiana es indefinida; los algoritmos de optimización pueden estancarse allí porque el gradiente se anula como en un mínimo.[^3]

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana

## Relacionados

- [[concepts/gradiente]]
- [[concepts/matriz-hessiana]]
- [[concepts/punto-critico]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 51.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 52.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Saddle point», https://en.wikipedia.org/wiki/Saddle_point
