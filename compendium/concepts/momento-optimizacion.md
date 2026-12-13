---
aliases: [momentum]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [adam, optimizador-adaptativo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Momento (optimización)

> Inercia que el descenso de gradiente acumula de los pasos anteriores.

> [!abstract] Definición
> El momento añade inercia al descenso de gradiente: cada paso tiene en cuenta la dirección del anterior.[^1]

## Intuición

En superficies con curvaturas muy distintas por dirección, como x² + 10y², el descenso básico zigzaguea entre las paredes del valle; el momento suaviza el zigzag y acelera el avance hacia el mínimo.[^1][^2]

## Formalización

vₖ₊₁ = βvₖ + ∇f(xₖ), xₖ₊₁ = xₖ − αvₖ₊₁, con β ∈ [0, 1), típicamente 0.9.[^1]

La variante Nesterov evalúa el gradiente en una posición adelantada y mejora ligeramente la convergencia.[^1]

## Notación

## Casos de uso

El momento de Polyak (bola pesada) actualiza w_{t+1} = w_t − α∇f(w_t) + β(w_t − w_{t−1}); el gradiente acelerado de Nesterov es una variante habitual, expuesta en el parámetro momentum del SGD de Keras.[^3]

## Ejemplos

- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/adam]]
- [[concepts/optimizador-adaptativo]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 80.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 83.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Cornell University, CS 4787 (otoño 2023), lección 9, https://www.cs.cornell.edu/courses/cs4787/2023fa/lectures/lecture9.html
