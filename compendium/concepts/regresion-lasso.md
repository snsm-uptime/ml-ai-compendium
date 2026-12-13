---
aliases: [Lasso regression (L1)]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-lineal, regularizacion]
links: [regularizacion-l1, regresion-ridge, elastic-net, sobreajuste, multicolinealidad]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regresión Lasso

> Regresión lineal con penalización L1, que puede anular coeficientes.

> [!abstract] Definición
> Lasso agrega a la función de coste una penalización igual al valor absoluto de los coeficientes multiplicado por el parámetro de regularización $\lambda$.[^1]

## Intuición

Al crecer $\lambda$ empuja coeficientes exactamente a cero, por lo que actúa como una selección automática de variables.[^1][^2][^3]

Con grupos de variables correlacionadas, Lasso tiende a quedarse con una y descartar las demás.[^4]

## Formalización

$J_{L1}(\beta) = J(\beta) + \lambda \sum_i |\beta_i|$.[^1][^2]

## Notación

En la forma $\min_\beta \{\frac{1}{N}\|y - X\beta\|_2^2 + \lambda\|\beta\|_1\}$, $y$ es el vector de respuestas, $X$ la matriz de covariables, $\beta$ el vector de coeficientes, $N$ el número de casos y $\lambda$ el peso de la penalización.[^5]

$\|\beta\|_1 = \sum_j |\beta_j|$ es la norma L1; en la forma restringida se exige $\|\beta\|_1 \le t$, con $t$ un parámetro libre que fija el grado de regularización; el intercepto $\beta_0$ no se penaliza.[^5]

## Casos de uso

Se recomienda ante alta dimensionalidad o sobreajuste.[^6]

## Ejemplos

- [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]]: trayectorias de los coeficientes de Ridge, Lasso y Elastic Net al barrer λ; Lasso anula coeficientes y Ridge no
- [[examples/seleccion_de_modelo_regresion_con_validacion_cruzada/seleccion_de_modelo_regresion_con_validacion_cruzada]]: lineal, Ridge, Lasso y polinomial de grado 2 comparadas con R² de test y validación cruzada de 5 pliegues, con variables colineales

## Relacionados

- [[concepts/regresion-lineal]]
- [[concepts/regularizacion]]
- [[concepts/regularizacion-l1]]
- [[concepts/regresion-ridge]]
- [[concepts/elastic-net]]
- [[concepts/sobreajuste]]
- [[concepts/multicolinealidad]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/how-to-choose-your-regression-model.png`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=4]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 53.
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 59.
[^4]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 62.
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Lasso (statistics)», https://en.wikipedia.org/wiki/Lasso_(statistics)
[^6]: [[sources/machine-learning/assets/how-to-choose-your-regression-model.png]]
