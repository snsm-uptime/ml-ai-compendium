---
aliases: [relative error]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [error-absoluto]
links: [error-de-redondeo]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Error relativo

> Error absoluto dividido por el valor real; adimensional y comparable entre escalas.

> [!abstract] Definición
> El error relativo es el error absoluto dividido por el valor real, una magnitud adimensional que suele expresarse en porcentaje.[^1][^2]

## Intuición

Es casi siempre más informativo que el absoluto porque pone el error en proporción al valor real: un error de 1 cm no es lo mismo midiendo un lápiz que la altura de un edificio.[^2]

## Formalización

Eᵣ = |(I − Iₙ)/I|, multiplicado por 100 % para darlo en porcentaje.[^1][^2]

## Notación

## Casos de uso

El error relativo no está definido cuando el valor real es cero; para vectores se usa la norma de la diferencia dividida por la norma del vector real.[^3]

## Ejemplos

- [[examples/error_de_redondeo_y_cancelacion_catastrofica/error_de_redondeo_y_cancelacion_catastrofica]]: épsilon de máquina, errores absoluto y relativo, cancelación catastrófica en (1 − cos x)/x² y en la fórmula cuadrática, y fórmulas equivalentes más estables

## Relacionados

- [[concepts/error-absoluto]]
- [[concepts/error-de-redondeo]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=7]]
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^3]: ⚠️ Fuente externa (no provista por el dueño): University of Illinois, CS 357 (primavera 2020), notas sobre error, https://courses.grainger.illinois.edu/cs357/sp2020/notes/ref-3-error.html
