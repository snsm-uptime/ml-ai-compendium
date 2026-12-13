---
aliases: [AdaGrad]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [optimizador-adaptativo]
links: [rmsprop, adam]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# AdaGrad

> Optimizador adaptativo que divide el paso por la raíz de los cuadrados acumulados del gradiente.

> [!abstract] Definición
> AdaGrad divide la tasa de aprendizaje de cada parámetro por la raíz de la suma acumulada de los cuadrados de sus gradientes.[^1]

## Intuición

Como la suma solo crece, el paso se encoge y el optimizador deja de aprender con el tiempo.[^1]

## Formalización

## Notación

## Casos de uso

AdaGrad (Duchi, Hazan y Singer, 2011) es adecuado para datos dispersos, pero su tasa efectiva solo decrece y puede volverse demasiado pequeña en entrenamientos largos.[^2]

## Ejemplos

- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp

## Relacionados

- [[concepts/optimizador-adaptativo]]
- [[concepts/rmsprop]]
- [[concepts/adam]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 80.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Gabriele Farina, MIT 6.7220 (primavera 2025), lección 18, «AdaGrad», https://www.mit.edu/~gfarina/2025/67220s25_L18_adagrad
