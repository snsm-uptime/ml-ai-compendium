---
aliases: [ill-conditioning]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [momento-optimizacion, adam, optimizador-adaptativo, matriz-hessiana, estabilidad-numerica]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Mal condicionamiento

> Función con curvaturas muy distintas por dirección, que hace zigzaguear al descenso de gradiente.

> [!abstract] Definición
> Una función mal condicionada, como f(x, y) = x² + 10y², tiene curvaturas muy distintas en cada dirección.[^1][^2]

## Intuición

El descenso del gradiente básico avanza poco en la dirección útil y zigzaguea de pared a pared del valle.[^3][^1]

## Formalización

El mal condicionamiento es una propiedad del problema (una matriz con número de condición muy grande) y no del algoritmo; se mitiga reescalando, con la descomposición en valores singulares o con regularización.[^4]

## Notación

## Casos de uso

## Ejemplos

- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/momento-optimizacion]]
- [[concepts/adam]]
- [[concepts/optimizador-adaptativo]]
- [[concepts/matriz-hessiana]]
- [[concepts/estabilidad-numerica]]

## Historial

- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 80.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 81.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 75.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Condition number», https://en.wikipedia.org/wiki/Condition_number
