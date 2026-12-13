---
aliases: [adaptive optimizer]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente, tasa-de-aprendizaje]
links: [adagrad, rmsprop, adam]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Optimizador adaptativo

> Optimizador que ajusta la tasa de aprendizaje de cada parámetro según sus gradientes pasados.

> [!abstract] Definición
> Los optimizadores adaptativos ajustan la tasa de aprendizaje de cada parámetro a partir del historial de sus gradientes.[^1]

## Intuición

Un parámetro con gradientes pequeños necesita un paso mayor y uno con gradientes grandes, uno menor; esto es decisivo con muchos parámetros de escalas muy distintas.[^1][^2]

## Formalización

Un programa de tasa de aprendizaje puede producir efectos parecidos a un optimizador adaptativo, y en algunos estudios SGD con un programa supera a los métodos adaptativos.[^3]

## Notación

## Casos de uso

Los principales son AdaGrad, RMSProp y Adam.[^4][^1]

## Ejemplos

- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/tasa-de-aprendizaje]]
- [[concepts/adagrad]]
- [[concepts/rmsprop]]
- [[concepts/adam]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 80.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 83.
[^3]: ⚠️ Fuente externa (no provista por el dueño): arXiv:2304.03589, https://arxiv.org/abs/2304.03589
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 69.
