---
aliases: [order of convergence]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [error-de-truncamiento]
links: [suma-de-riemann, regla-del-trapecio, regla-de-simpson]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Orden de convergencia

> Exponente que dice cuán rápido baja el error de un método al refinar la partición.

> [!abstract] Definición
> El orden de convergencia p de un método numérico indica cuán rápido decae su error al refinar la partición: cuanto mayor es p, más rápido.[^1]

## Intuición

Doblar el número de subintervalos n multiplica la precisión por 2ᵖ; en una gráfica log-log del error frente a n, una ley error ∝ n⁻ᵖ aparece como una recta de pendiente −p; Simpson mejora 16 veces al doblar n, frente a las 4 veces del trapecio y de Riemann de punto medio.[^1][^2][^4]

## Formalización

|Eₙ[f]| ≤ C (b − a) Δxᵖ máx_{x∈[a,b]} |f⁽ᵏ⁾(x)|, con Δx = (b − a)/n.[^1]

La suma de Riemann tiene p = 1 (p = 2 en la variante del punto medio), el trapecio p = 2 y Simpson p = 4.[^1]

## Notación

## Casos de uso

Cuando no se conoce la solución exacta, el orden se estima calculando el error con varios tamaños de paso y midiendo la pendiente de la recta en un gráfico log-log.[^3]

## Ejemplos

- [[examples/integracion_numerica_riemann_trapecio_simpson/integracion_numerica_riemann_trapecio_simpson]]: Riemann (izquierda, derecha y punto medio), trapecio y Simpson sobre ∫₀² x·eˣ dx, con errores absoluto y relativo y el orden de convergencia leído en una gráfica log-log

## Relacionados

- [[concepts/error-de-truncamiento]]
- [[concepts/suma-de-riemann]]
- [[concepts/regla-del-trapecio]]
- [[concepts/regla-de-simpson]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 35.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Oregon State University, Math 311, «Order of convergence», https://web.engr.oregonstate.edu/~phamt3/Courses/W26-Math-311/Order-of-convergence.pdf
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 36.
