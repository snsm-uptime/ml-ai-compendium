---
aliases: [RMSProp]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [adagrad]
links: [adam, optimizador-adaptativo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# RMSProp

> Optimizador adaptativo que usa una media móvil de los cuadrados del gradiente.

> [!abstract] Definición
> RMSProp sustituye la suma acumulada de cuadrados de AdaGrad por una media móvil exponencial, evitando que el aprendizaje se detenga.[^1]

## Intuición

RMSProp equivale a Adam sin momento y fue presentado por Tieleman y Hinton en 2012 para evitar la caída continua de la tasa de AdaGrad.[^2]

## Formalización

RMSProp mantiene una media móvil descontada de los cuadrados de los gradientes y divide el gradiente por su raíz; Keras usa por defecto tasa 0,001 y ρ = 0,9.[^2]

## Notación

## Casos de uso

## Ejemplos

- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp

## Relacionados

- [[concepts/adagrad]]
- [[concepts/adam]]
- [[concepts/optimizador-adaptativo]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 80.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Keras, documentación de la API, «RMSprop», https://keras.io/api/optimizers/rmsprop/
