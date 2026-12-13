---
aliases: [numerical stability]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [error-de-redondeo]
links: [error-relativo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Estabilidad numérica

> Propiedad de un algoritmo de no amplificar las pequeñas perturbaciones de la entrada.

> [!abstract] Definición
> Un algoritmo es numéricamente estable si pequeñas perturbaciones en la entrada producen pequeñas perturbaciones en la salida.[^1]

## Intuición

Dos algoritmos pueden resolver el mismo problema matemático y diferir mucho en estabilidad.[^1]

## Formalización

## Notación

## Casos de uso

La estabilidad es una propiedad del algoritmo, mientras que el mal condicionamiento es una propiedad del problema; fórmulas algebraicamente equivalentes pueden dar resultados numéricos distintos.[^2]

## Ejemplos

- [[examples/error_de_redondeo_y_cancelacion_catastrofica/error_de_redondeo_y_cancelacion_catastrofica]]: épsilon de máquina, errores absoluto y relativo, cancelación catastrófica en (1 − cos x)/x² y en la fórmula cuadrática, y fórmulas equivalentes más estables

## Relacionados

- [[concepts/error-de-redondeo]]
- [[concepts/error-relativo]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Nicholas J. Higham, «What Is Numerical Stability?», https://nhigham.com/2020/08/04/what-is-numerical-stability/
