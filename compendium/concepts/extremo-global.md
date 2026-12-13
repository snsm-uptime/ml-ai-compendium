---
aliases: [global extremum]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [extremo-local]
links: [descenso-de-gradiente, funcion-objetivo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Extremo global

> Máximo o mínimo de una función en todo su dominio.

> [!abstract] Definición
> Un extremo global es el mejor punto en todo el dominio: el máximo global es el valor más alto que alcanza la función y el mínimo global, el más bajo.[^1][^2]

## Intuición

Encontrarlos es más complejo que encontrar los locales y no se garantiza una solución única; suelen emplearse técnicas como el descenso de gradiente.[^1]

## Formalización

Los extremos globales (o absolutos) se buscan entre los puntos críticos, los puntos donde la función no es derivable y los extremos del dominio; una función puede no alcanzar un máximo o un mínimo en un dominio abierto.[^3]

## Notación

## Casos de uso

Si la función objetivo es un cuenco convexo con un solo valle, como el MSE de una regresión lineal, cualquier optimizador razonable encuentra el mínimo global desde cualquier punto inicial.[^4]

## Ejemplos

- [[examples/puntos_criticos_segunda_derivada_y_punto_de_silla/puntos_criticos_segunda_derivada_y_punto_de_silla]]: puntos críticos de x⁴ − 3x² + x clasificados con la segunda derivada, extremos locales frente a globales en [−2, 2], campo del gradiente y punto de silla reconocido con los autovalores de la hessiana

## Relacionados

- [[concepts/extremo-local]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/funcion-objetivo]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=7]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 44.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Brilliant, «Extrema», https://brilliant.org/wiki/extrema/
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 57.
