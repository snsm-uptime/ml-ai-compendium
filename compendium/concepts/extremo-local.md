---
aliases: [local extremum]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [derivada]
links: [extremo-global, punto-critico, prueba-de-la-segunda-derivada]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Extremo local

> Máximo o mínimo de una función dentro de un entorno pequeño del punto.

> [!abstract] Definición
> Un extremo local es un punto que es el mejor en un entorno suyo: un máximo local es el valor más alto en un intervalo pequeño a su alrededor y un mínimo local, el más bajo.[^1][^2]

## Intuición

Un extremo local se juzga solo en un entorno pequeño del punto; todo extremo global es también local, pero no al revés.[^3]

## Formalización

Se encuentran buscando los puntos donde la derivada vale 0, aunque esa condición no basta y se requieren pruebas adicionales como la de la segunda derivada.[^1]

Una función puede tener dos mínimos locales con un máximo local entre ellos.[^4]

## Notación

## Casos de uso

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana
- [[examples/descenso_de_gradiente_tasa_de_aprendizaje/descenso_de_gradiente_tasa_de_aprendizaje]]: descenso de gradiente genérico con criterio de parada: tasas lenta, adecuada y divergente, trayectoria sobre curvas de nivel y mínimo local que depende del punto de partida

## Relacionados

- [[concepts/derivada]]
- [[concepts/extremo-global]]
- [[concepts/punto-critico]]
- [[concepts/prueba-de-la-segunda-derivada]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=7]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 44.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Brilliant, «Extrema», https://brilliant.org/wiki/extrema/
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 45.
