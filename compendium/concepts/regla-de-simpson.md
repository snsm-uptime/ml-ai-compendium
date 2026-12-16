---
aliases: [Simpson's rule]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [integracion-numerica]
links: [regla-del-trapecio, suma-de-riemann, orden-de-convergencia]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Regla de Simpson

> Aproximación de una integral con arcos de parábola por tres puntos consecutivos.

> [!abstract] Definición
> La regla de Simpson aproxima el área bajo la curva con segmentos de parábola que pasan por tres puntos consecutivos, y exige un número par de subintervalos.[^1][^2]

## Intuición

Cada tramo se aproxima por un polinomio de grado 2, que captura la curvatura de la gráfica mejor que los segmentos rectos del trapecio.[^2][^3]

## Formalización

∫ₐᵇ f(x) dx ≈ (Δx/3)[f(x₀) + 4Σ_{i impar} f(xᵢ) + 2Σ_{i par} f(xᵢ) + f(xₙ)], con n par.[^2]

Su orden de convergencia es 4: el error cae como n⁻⁴, así que doblar n multiplica su precisión por 16, frente al factor 4 de Riemann punto medio y trapecio.[^4][^5][^6]

## Notación

## Casos de uso

La regla de Simpson es exacta para polinomios de grado tres o menor y suele ser más precisa que las reglas del punto medio y del trapecio en funciones suaves.[^7]

Con f(x) = x² en [0, 1] y cuatro subintervalos da exactamente 1/3.[^8]

## Ejemplos

- [[examples/integracion_numerica_riemann_trapecio_simpson/integracion_numerica_riemann_trapecio_simpson]]: Riemann (izquierda, derecha y punto medio), trapecio y Simpson sobre ∫₀² x·eˣ dx, con errores absoluto y relativo y el orden de convergencia leído en una gráfica log-log

## Relacionados

- [[concepts/integracion-numerica]]
- [[concepts/regla-del-trapecio]]
- [[concepts/suma-de-riemann]]
- [[concepts/orden-de-convergencia]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=6]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 31.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 34.
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 35.
[^6]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 36.
[^7]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Simpson's rule», https://en.wikipedia.org/wiki/Simpson%27s_rule
[^8]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=6]]
