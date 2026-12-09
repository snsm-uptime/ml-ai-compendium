---
aliases: [Lagrange multiplier]
courses: [machine-learning]
tags: [optimizacion]
dependencies: []
links: [entropia]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Multiplicador de Lagrange

> Variable $\lambda$ que convierte una optimización con restricción en una sin ella mediante el lagrangiano.

> [!abstract] Definición
> Un multiplicador de Lagrange es la variable $\lambda$ que permite optimizar una función $f(x)$ sujeta a una restricción $g(x) = 0$ mediante el lagrangiano.[^1] El método de los multiplicadores de Lagrange es una estrategia para hallar máximos y mínimos locales de una función sujeta a restricciones de igualdad.[^2]

## Intuición

En un óptimo con restricciones, el gradiente del objetivo es paralelo al de la restricción (combinación lineal de los gradientes de las restricciones): la derivada direccional es cero en toda dirección factible.[^2]

$\lambda$ mide la sensibilidad: la tasa de cambio del valor óptimo cuando se relaja la constante de la restricción; en economía se llama precio sombra.[^2]

## Formalización

Para $\max f(x)$ sujeto a $g(x) = 0$, $\mathcal{L}(x, \lambda) = f(x) - \lambda\, g(x)$.[^1]

## Notación

- $f$ es la función objetivo, $g$ la restricción $g(x) = 0$, $\lambda$ el multiplicador y $\mathcal{L}(x, \lambda)$ el lagrangiano; anular $\partial \mathcal{L}/\partial \lambda$ recupera la restricción.[^2]

## Casos de uso

Se aplica en economía (maximizar utilidad o beneficio con restricciones de presupuesto o producción) y en teoría de control; con él se demuestra que la distribución uniforme maximiza la entropía de Shannon.[^2]

Las condiciones de Karush–Kuhn–Tucker generalizan el método a restricciones de desigualdad.[^2]

## Ejemplos

## Relacionados

- [[concepts/entropia]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Lagrange multiplier», https://en.wikipedia.org/wiki/Lagrange_multiplier
