---
aliases: [numerical integration]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [integral-definida]
links: [suma-de-riemann, regla-del-trapecio, regla-de-simpson, orden-de-convergencia, error-de-truncamiento]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Integración numérica

> Aproximación de una integral definida con una suma ponderada de valores de la función.

> [!abstract] Definición
> La integración numérica aproxima una integral definida cuando no puede calcularse analíticamente, rellenando el área bajo la curva con figuras simples (rectángulos, trapecios, parábolas) cuyas áreas se conocen.[^1][^2]

## Intuición

Se necesita cuando la función no tiene primitiva elemental, como la gaussiana e^(−x²), o cuando solo se dispone de datos discretos sin fórmula para f.[^2]

## Formalización

Una cuadratura tiene la forma ∫ₐᵇ f(x) dx ≈ Qₙ[f] = Σᵢ wᵢ f(xᵢ), con nodos xᵢ ∈ [a, b] y pesos wᵢ fijados por el método.[^2]

## Notación

- Qₙ[f] es la cuadratura con n subintervalos y Δx = (b − a)/n su anchura; Eₙ[f] = ∫ₐᵇ f(x) dx − Qₙ[f] es el error de truncamiento.[^2]

## Casos de uso

Los tres métodos clásicos son las sumas de Riemann, la regla del trapecio y la regla de Simpson, que aproximan f localmente por una constante, una recta y una parábola.[^1][^2]

## Ejemplos

- [[examples/integracion_numerica_riemann_trapecio_simpson/integracion_numerica_riemann_trapecio_simpson]]: Riemann (izquierda, derecha y punto medio), trapecio y Simpson sobre ∫₀² x·eˣ dx, con errores absoluto y relativo y el orden de convergencia leído en una gráfica log-log

## Relacionados

- [[concepts/integral-definida]]
- [[concepts/suma-de-riemann]]
- [[concepts/regla-del-trapecio]]
- [[concepts/regla-de-simpson]]
- [[concepts/orden-de-convergencia]]
- [[concepts/error-de-truncamiento]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=5]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
