---
aliases: [catastrophic cancellation]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [propagacion-del-error, error-de-redondeo]
links: [error-relativo, estabilidad-numerica, mal-condicionamiento]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Cancelación catastrófica

> Pérdida de cifras significativas al restar dos números muy parecidos.

> [!abstract] Definición
> La cancelación catastrófica es la situación crítica de propagación del error que se da en restas entre números muy parecidos.[^1]

## Intuición

La cancelación catastrófica ocurre porque la resta es mal condicionada para entradas cercanas; se evita reescribiendo algebraicamente la expresión, como en (1 − cos x)/x² cerca de 0 o en la fórmula cuadrática.[^2]

## Formalización

## Notación

## Casos de uso

## Ejemplos

- [[examples/error_de_redondeo_y_cancelacion_catastrofica/error_de_redondeo_y_cancelacion_catastrofica]]: épsilon de máquina, errores absoluto y relativo, cancelación catastrófica en (1 − cos x)/x² y en la fórmula cuadrática, y fórmulas equivalentes más estables

## Relacionados

- [[concepts/propagacion-del-error]]
- [[concepts/error-de-redondeo]]
- [[concepts/error-relativo]]
- [[concepts/estabilidad-numerica]]
- [[concepts/mal-condicionamiento]]

## Historial

- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Loss of significance», https://en.wikipedia.org/wiki/Loss_of_significance
