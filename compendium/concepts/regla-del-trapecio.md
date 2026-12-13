---
aliases: [trapezoidal rule]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [integracion-numerica]
links: [suma-de-riemann, regla-de-simpson, orden-de-convergencia, area-bajo-la-curva, curva-roc]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Regla del trapecio

> Aproximación de una integral uniendo puntos de la curva con segmentos rectos.

> [!abstract] Definición
> La regla del trapecio aproxima la integral uniendo puntos consecutivos de la curva con segmentos rectos y sumando las áreas de los trapecios resultantes.[^1][^2]

## Intuición

Al tocar la curva en los extremos de cada subintervalo, el error se reduce respecto a las sumas de Riemann, y al aumentar n los trapecios se ciñen a la curva.[^2][^3]

## Formalización

∫ₐᵇ f(x) dx ≈ (h/2) Σᵢ₌₁ⁿ [f(xᵢ₋₁) + f(xᵢ)], con h = (b − a)/n; su orden de convergencia es 2.[^1][^4][^2]

## Notación

## Casos de uso

El AUC de una curva ROC se puede calcular integrando la curva con la regla del trapecio, tras ordenar los puntos por la tasa de falsos positivos.[^5][^6]

## Ejemplos

- [[examples/integracion_numerica_riemann_trapecio_simpson/integracion_numerica_riemann_trapecio_simpson]]: Riemann (izquierda, derecha y punto medio), trapecio y Simpson sobre ∫₀² x·eˣ dx, con errores absoluto y relativo y el orden de convergencia leído en una gráfica log-log
- [[examples/auc_roc_con_regla_del_trapecio/auc_roc_con_regla_del_trapecio]]: curva ROC construida recorriendo umbrales y AUC integrado con la regla del trapecio, igual a roc_auc_score; con pocos umbrales el área queda por debajo

## Relacionados

- [[concepts/integracion-numerica]]
- [[concepts/suma-de-riemann]]
- [[concepts/regla-de-simpson]]
- [[concepts/orden-de-convergencia]]
- [[concepts/area-bajo-la-curva]]
- [[concepts/curva-roc]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=6]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 29.
[^3]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 30.
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
[^5]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 37.
[^6]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 39.
