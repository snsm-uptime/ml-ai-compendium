---
aliases: [Riemann sum]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [integracion-numerica]
links: [integral-definida, regla-del-trapecio, regla-de-simpson, orden-de-convergencia]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Suma de Riemann

> Aproximación de una integral con rectángulos sobre una partición del intervalo.

> [!abstract] Definición
> La suma de Riemann divide el intervalo en subintervalos y aproxima el área bajo la curva con rectángulos cuya altura es el valor de la función en un punto de cada subintervalo.[^1][^2]

## Intuición

Elegir el punto de muestra a la izquierda, a la derecha o en el centro de cada subintervalo da las sumas izquierda, derecha y del punto medio; para una función monótona la izquierda y la derecha acotan la integral por lados opuestos.[^3]

## Formalización

∫ₐᵇ f(x) dx ≈ Σᵢ₌₁ⁿ f(xᵢ*) Δxᵢ, con xᵢ* un punto del i-ésimo subintervalo y Δxᵢ su longitud.[^1][^4][^2]

Según dónde se tome xᵢ* hay variantes izquierda, derecha y punto medio; su orden de convergencia es 1, y 2 para el punto medio.[^5][^2][^6]

## Notación

## Casos de uso

La integral definida se define como el límite de las sumas de Riemann cuando el ancho de los subintervalos tiende a cero.[^3]

Con f(x) = x² en [0, 1] y cuatro subintervalos de longitud 1/4 se aproxima la integral exacta, 1/3.[^4]

## Ejemplos

- [[examples/integracion_numerica_riemann_trapecio_simpson/integracion_numerica_riemann_trapecio_simpson]]: Riemann (izquierda, derecha y punto medio), trapecio y Simpson sobre ∫₀² x·eˣ dx, con errores absoluto y relativo y el orden de convergencia leído en una gráfica log-log

## Relacionados

- [[concepts/integracion-numerica]]
- [[concepts/integral-definida]]
- [[concepts/regla-del-trapecio]]
- [[concepts/regla-de-simpson]]
- [[concepts/orden-de-convergencia]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=5]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 27.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Riemann sum», https://en.wikipedia.org/wiki/Riemann_sum
[^4]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=6]]
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
[^6]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 28.
