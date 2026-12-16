---
aliases: [round-off error]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: []
links: [error-de-truncamiento, estabilidad-numerica, error-relativo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-13T20:08-06:00
---

# Error de redondeo

> Error por representar los números reales con coma flotante finita.

> [!abstract] Definición
> El error de redondeo aparece porque los números reales se almacenan en coma flotante finita, típicamente IEEE 754 de 64 bits.[^1]

## Intuición

Cada operación aritmética puede amplificar el error de sus operandos; lo más crítico son las restas entre números muy parecidos (cancelación catastrófica) y las divisiones por cantidades pequeñas.[^1]

## Formalización

El épsilon de máquina es el menor ε tal que 1 + ε ≠ 1 en esa aritmética, y vale ε ≈ 2.22 × 10⁻¹⁶ en doble precisión.[^1]

## Notación

## Casos de uso

Restar dos números casi iguales (cancelación) puede producir un error relativo grande, y los errores de redondeo se acumulan a lo largo de operaciones repetidas.[^2]

## Ejemplos

- [[examples/error_de_redondeo_y_cancelacion_catastrofica/error_de_redondeo_y_cancelacion_catastrofica]]: épsilon de máquina, errores absoluto y relativo, cancelación catastrófica en (1 − cos x)/x² y en la fórmula cuadrática, y fórmulas equivalentes más estables

## Relacionados

- [[concepts/error-de-truncamiento]]
- [[concepts/estabilidad-numerica]]
- [[concepts/propagacion-del-error]]
- [[concepts/cancelacion-catastrofica]]
- [[concepts/error-relativo]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Round-off error», https://en.wikipedia.org/wiki/Round-off_error
