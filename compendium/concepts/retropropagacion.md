---
aliases: [backpropagation]
courses: [calculo-optimizacion]
tags: [aprendizaje-profundo]
dependencies: [regla-de-la-cadena]
links: [red-neuronal-artificial, descenso-de-gradiente, funcion-de-coste, derivada-parcial]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Retropropagación

> Algoritmo que aplica la regla de la cadena para derivar la función de coste de una red neuronal.

> [!abstract] Definición
> La retropropagación es el algoritmo de entrenamiento de redes neuronales que aplica de forma sistemática la regla de la cadena a la composición, muy extensa, de funciones de la red.[^1]

## Intuición

## Formalización

La retropropagación evalúa la derivada de la función de coste como producto de las derivadas entre capas, de derecha a izquierda, y es un caso particular de diferenciación automática en modo inverso.[^2]

## Notación

## Casos de uso

## Ejemplos

## Relacionados

- [[concepts/regla-de-la-cadena]]
- [[concepts/red-neuronal-artificial]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/funcion-de-coste]]
- [[concepts/derivada-parcial]]

## Historial

- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 17.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Backpropagation», https://en.wikipedia.org/wiki/Backpropagation
