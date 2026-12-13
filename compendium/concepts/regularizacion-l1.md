---
aliases: [L1 regularization (Lasso)]
courses: [machine-learning]
tags: [regularizacion]
dependencies: [regularizacion, funcion-de-coste]
links: [regularizacion, regresion-lasso, regularizacion-l2, elastic-net, multicolinealidad]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regularización L1

> Penalización $\lambda\sum|\beta_i|$ de la función de coste que lleva coeficientes exactamente a cero.

> [!abstract] Definición
> La regularización L1 (Lasso) suma a la función de coste un término proporcional al valor absoluto de los coeficientes y pone coeficientes exactamente a cero.[^1]

## Intuición

- La región de restricción de la norma $\ell_1$ es un cuadrado rotado con las esquinas sobre los ejes; las curvas de error suelen tocarla en una esquina, donde algunos coeficientes valen exactamente cero, mientras que el círculo de Ridge no tiene esquinas.[^2]
- Con predictores ortonormales, Lasso desplaza cada coeficiente de MCO hacia cero una cantidad fija (umbral suave) y lo anula si es menor que ese desplazamiento; Ridge, en cambio, los multiplica todos por un mismo factor.[^2]

## Formalización

$J_{L1}(\beta) = J(\beta) + \lambda\sum_i |\beta_i|$; el intercepto no se penaliza.[^1]

## Notación

- $\lambda$ se llama `alpha` en `Lasso` de scikit-learn.[^1]

## Casos de uso

Conviene cuando se sospecha que muchas variables sobran, como selección automática; con grupos de variables correlacionadas se queda con una y descarta las demás.[^1]

## Ejemplos

- [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]]: trayectorias de los coeficientes de Ridge, Lasso y Elastic Net al barrer λ; Lasso anula coeficientes y Ridge no

## Relacionados

- [[concepts/elastic-net]]
- [[concepts/multicolinealidad]]
- [[concepts/regresion-lasso]]
- [[concepts/regularizacion]]
- [[concepts/regularizacion-l2]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Regularización L1 y L2]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Lasso (statistics)», https://en.wikipedia.org/wiki/Lasso_(statistics)
