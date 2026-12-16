---
aliases: [absolute error]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: []
links: [error-relativo, integracion-numerica]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Error absoluto

> Distancia entre el valor real y su aproximación, en las unidades del valor.

> [!abstract] Definición
> El error absoluto es la diferencia en valor absoluto entre el valor real I y su aproximación numérica Iₙ, expresada en las mismas unidades que I.[^1][^2]

## Intuición

El error absoluto se expresa en las unidades del valor real, por lo que el mismo error absoluto puede ser grande o pequeño según la magnitud de lo que se mide.[^3]

## Formalización

Eₐ = |I − Iₙ|.[^1][^2]

## Notación

## Casos de uso

Se usa para comparar la precisión de métodos de integración numérica frente al valor exacto de la integral.[^1][^4]

Con f(x) = x² en [0, 1] (I = 1/3), una aproximación de 5/8 da Eₐ = 7/24 ≈ 0.2917.[^5]

## Ejemplos

- [[examples/error_de_redondeo_y_cancelacion_catastrofica/error_de_redondeo_y_cancelacion_catastrofica]]: épsilon de máquina, errores absoluto y relativo, cancelación catastrófica en (1 − cos x)/x² y en la fórmula cuadrática, y fórmulas equivalentes más estables

## Relacionados

- [[concepts/error-relativo]]
- [[concepts/integracion-numerica]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=6]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Approximation error», https://en.wikipedia.org/wiki/Approximation_error
[^4]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 42.
[^5]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=7]]
