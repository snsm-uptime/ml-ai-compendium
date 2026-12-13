---
aliases: [truncation error]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: []
links: [error-de-redondeo, integracion-numerica, orden-de-convergencia]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Error de truncamiento

> Error por sustituir un proceso matemático infinito por uno finito.

> [!abstract] Definición
> El error de truncamiento surge al aproximar una operación matemática infinita, como un límite, una serie, una integral o una derivada, por un proceso finito.[^1]

## Intuición

Es el error de truncar una serie infinita o de usar una cuadratura, y se controla refinando la aproximación.[^1]

## Formalización

En una cuadratura, Eₙ[f] = ∫ₐᵇ f(x) dx − Qₙ[f].[^2]

## Notación

## Casos de uso

Reducir el tamaño de paso disminuye el error de truncamiento pero puede aumentar el error de redondeo, por lo que se busca un paso equilibrado.[^3]

## Ejemplos

- [[examples/integracion_numerica_riemann_trapecio_simpson/integracion_numerica_riemann_trapecio_simpson]]: Riemann (izquierda, derecha y punto medio), trapecio y Simpson sobre ∫₀² x·eˣ dx, con errores absoluto y relativo y el orden de convergencia leído en una gráfica log-log

## Relacionados

- [[concepts/error-de-redondeo]]
- [[concepts/integracion-numerica]]
- [[concepts/orden-de-convergencia]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 26.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Truncation error», https://en.wikipedia.org/wiki/Truncation_error
