---
aliases: [stopping criterion]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [tasa-de-aprendizaje, funcion-objetivo]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Criterio de parada

> Condición que detiene un algoritmo iterativo.

> [!abstract] Definición
> Un criterio de parada es la condición, definida de antemano, que detiene el proceso iterativo.[^1][^2]

## Intuición

Un criterio de parada es la regla que indica a un optimizador cuándo detenerse; varios criterios pueden combinarse con OR o AND, por ejemplo un máximo de iteraciones o de tiempo, lo que ocurra primero.[^3]

## Formalización

Los típicos son un número máximo de iteraciones y una pequeña diferencia entre valores de la función objetivo (o de x) en iteraciones sucesivas.[^2][^4]

## Notación

## Casos de uso

## Ejemplos

- [[examples/descenso_de_gradiente_tasa_de_aprendizaje/descenso_de_gradiente_tasa_de_aprendizaje]]: descenso de gradiente genérico con criterio de parada: tasas lenta, adecuada y divergente, trayectoria sobre curvas de nivel y mínimo local que depende del punto de partida

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/tasa-de-aprendizaje]]
- [[concepts/funcion-objetivo]]

## Historial

- 2026-12-13: creado desde `assets/apuntes.pdf`.
- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=9]]
[^2]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=10]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): JuliaManifolds, AlgorithmsInterface.jl, «Stopping criterion», https://juliamanifolds.github.io/AlgorithmsInterface.jl/dev/stopping_criterion/
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 63.
