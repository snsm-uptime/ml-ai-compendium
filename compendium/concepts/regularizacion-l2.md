---
aliases: [L2 regularization (Ridge)]
courses: [machine-learning]
tags: [regularizacion]
dependencies: [regularizacion, funcion-de-coste]
links: [regularizacion, regresion-ridge, regularizacion-l1, elastic-net, multicolinealidad, sobreajuste, regresion-logistica]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regularización L2

> Penalización $\lambda\sum\beta_i^2$ de la función de coste que encoge los coeficientes sin anularlos.

> [!abstract] Definición
> La regularización L2 (Ridge) suma a la función de coste un término proporcional al cuadrado de los coeficientes y los encoge sin anularlos.[^1]

## Intuición

La penalización es la misma fórmula para todos los coeficientes, pero no los reduce en la misma cantidad: encoge más los que aportan menos al ajuste.[^2]

## Formalización

$J_{L2}(\beta) = J(\beta) + \lambda\sum_i \beta_i^2$; el intercepto no se penaliza.[^1]

## Notación

- $\lambda$ se llama `alpha` en `Ridge`; en `LogisticRegression` se usa $C \approx 1/\lambda$, y $C = 1$ equivale a $\lambda = 1/(C \cdot n)$.[^1][^3]

## Casos de uso

Conviene cuando todas las variables aportan algo o hay multicolinealidad; no si el modelo no sobreajusta, porque le quita capacidad, ni sin estandarizar antes las variables.[^1]

## Ejemplos

- [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]]: trayectorias de los coeficientes de Ridge, Lasso y Elastic Net al barrer λ; Lasso anula coeficientes y Ridge no

## Relacionados

- [[concepts/elastic-net]]
- [[concepts/multicolinealidad]]
- [[concepts/regresion-logistica]]
- [[concepts/regresion-ridge]]
- [[concepts/regularizacion]]
- [[concepts/regularizacion-l1]]
- [[concepts/sobreajuste]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Regularización L1 y L2]]
[^2]: [[sources/machine-learning/resumen-completo#4. Ridge no encoge "por igual"]]
[^3]: [[sources/machine-learning/resumen-completo#Entrenamiento paso a paso]]
