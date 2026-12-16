---
aliases: [error propagation]
courses: [calculo-optimizacion]
tags: [analisis-numerico]
dependencies: [error-de-redondeo]
links: [cancelacion-catastrofica, error-relativo, estabilidad-numerica]
created: 2026-12-13T20:08-06:00
updated: 2026-12-13T20:08-06:00
---

# Propagación del error

> Amplificación del error de los operandos por cada operación aritmética.

> [!abstract] Definición
> La propagación del error es la amplificación que cada operación aritmética puede producir sobre el error de sus operandos.[^1]

## Intuición

Las situaciones más críticas son las restas entre números muy parecidos y las divisiones por cantidades pequeñas.[^1]

## Formalización

La propagación del error de operaciones individuales (suma, producto, potencias) se puede determinar con fórmulas analíticas específicas para cada operación.[^2]

## Notación

## Casos de uso

## Ejemplos

## Relacionados

- [[concepts/error-de-redondeo]]
- [[concepts/cancelacion-catastrofica]]
- [[concepts/error-relativo]]
- [[concepts/estabilidad-numerica]]

## Historial

- 2026-12-13: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 41.
[^2]: ⚠️ Fuente externa (no provista por el dueño): Science Education Resource Center, Carleton College, https://serc.carleton.edu/37886
