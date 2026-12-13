---
aliases: [Adam]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [momento-optimizacion, rmsprop]
links: [optimizador-adaptativo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Adam

> Optimizador que combina momento y RMSProp con corrección de sesgo.

> [!abstract] Definición
> Adam combina el momento (media móvil del gradiente) y RMSProp (media móvil del cuadrado del gradiente), con una corrección de sesgo.[^1]

## Intuición

Sobre la función mal condicionada x² + 10y², Adam llega al óptimo de forma rápida y estable y reduce f varios órdenes de magnitud más rápido que el descenso básico y que el momento.[^2][^3]

## Formalización

mₖ₊₁ = β₁mₖ + (1 − β₁)∇f(xₖ); vₖ₊₁ = β₂vₖ + (1 − β₂)∇f(xₖ)²; xₖ₊₁ = xₖ − α m̂/(√v̂ + ε), con m̂ = mₖ₊₁/(1 − β₁ᵏ⁺¹) y v̂ = vₖ₊₁/(1 − β₂ᵏ⁺¹).[^1]

## Notación

- Valores por defecto: β₁ = 0.9, β₂ = 0.999 y ε = 10⁻⁸.[^1]

## Casos de uso

Es el optimizador estándar de las redes neuronales modernas y funciona bien con muy poco ajuste.[^1][^3]

## Ejemplos

- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp

## Relacionados

- [[concepts/momento-optimizacion]]
- [[concepts/rmsprop]]
- [[concepts/optimizador-adaptativo]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 80.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 81.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 83.
