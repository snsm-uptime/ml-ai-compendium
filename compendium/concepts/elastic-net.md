---
aliases: [Elastic Net]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-lasso, regresion-ridge]
links: [regularizacion, multicolinealidad]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Elastic Net

> Regresión regularizada que mezcla las penalizaciones L1 y L2.

> [!abstract] Definición
> ElasticNet combina las penalizaciones de Lasso y Ridge en una sola fórmula.[^1][^2]

## Intuición

Con `l1_ratio` cerca de 1 se comporta como Lasso y anula coeficientes; cerca de 0, como Ridge, con un encogimiento suave.[^3][^2]

## Formalización

scikit-learn minimiza $\frac{1}{2n}\|y - Xw\|_2^2 + \alpha\rho\|w\|_1 + \frac{1}{2}\alpha(1 - \rho)\|w\|_2^2$, con $\rho$ = `l1_ratio`; $\rho = 1$ da Lasso y $\rho = 0$ una penalización L2 pura.[^4]

Con pesos separados, $\hat{\beta} = \arg\min_\beta (\|y - X\beta\|^2 + \lambda_2\|\beta\|_2^2 + \lambda_1\|\beta\|_1)$; $\lambda_2 = 0$ recupera Lasso y $\lambda_1 = 0$ recupera Ridge.[^5]

## Notación

En scikit-learn, `alpha` multiplica ambas penalizaciones y `l1_ratio` (entre 0 y 1) las mezcla; equivale a $a\|w\|_1 + \frac{1}{2}b\|w\|_2^2$ con `alpha` $= a + b$ y `l1_ratio` $= a/(a + b)$.[^4]

$\|\beta\|_1 = \sum_j |\beta_j|$ es la norma L1 y $\|\beta\|_2$ la norma L2 del vector de coeficientes $\beta$; $\lambda_1, \lambda_2 \ge 0$ son sus pesos.[^5]

## Casos de uso

Es útil con grupos de variables correlacionadas, que trata como grupo en lugar de quedarse con una sola.[^3][^2]

## Ejemplos

- [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]]: trayectorias de los coeficientes de Ridge, Lasso y Elastic Net al barrer λ; Lasso anula coeficientes y Ridge no

## Relacionados

- [[concepts/regresion-lasso]]
- [[concepts/regresion-ridge]]
- [[concepts/regularizacion]]
- [[concepts/multicolinealidad]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 60.
[^2]: [[sources/machine-learning/resumen-completo#Regularización L1 y L2]]
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 62.
[^4]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn, «sklearn.linear_model.ElasticNet», https://scikit-learn.org/stable/modules/generated/sklearn.linear_model.ElasticNet.html
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Elastic net regularization», https://en.wikipedia.org/wiki/Elastic_net_regularization
