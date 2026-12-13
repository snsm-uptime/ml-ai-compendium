---
aliases: [Ridge regression (L2)]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-lineal, regularizacion]
links: [regularizacion-l2, regresion-lasso, elastic-net, multicolinealidad, sobreajuste]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regresión Ridge

> Regresión lineal con penalización L2, que encoge los coeficientes sin anularlos.

> [!abstract] Definición
> Ridge agrega a la función de coste una penalización equivalente al cuadrado de los coeficientes.[^1]

## Intuición

Encoge los coeficientes hacia cero suavemente, pero ninguno llega a anularse exactamente: conserva todas las variables atenuando su peso.[^1][^2][^3]

## Formalización

$J_{L2}(\beta) = J(\beta) + \lambda \sum_i \beta_i^2$.[^1][^2]

## Notación

$\hat{\beta}_\lambda = (X^\top X + \lambda I)^{-1} X^\top Y$, con $X$ la matriz de diseño, $Y$ el vector de respuesta, $I$ la matriz identidad y $\lambda \ge 0$ el parámetro de regularización.[^4]

$\lambda$ suma una constante a la diagonal de $X^\top X$; en la forma de Tikhonov se escribe $\Gamma = \alpha I$, usando $\alpha$ en lugar de $\lambda$.[^4]

## Casos de uso

Se recomienda ante alta dimensionalidad o sobreajuste.[^5]

## Ejemplos

- [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]]: trayectorias de los coeficientes de Ridge, Lasso y Elastic Net al barrer λ; Lasso anula coeficientes y Ridge no
- [[examples/seleccion_de_modelo_regresion_con_validacion_cruzada/seleccion_de_modelo_regresion_con_validacion_cruzada]]: lineal, Ridge, Lasso y polinomial de grado 2 comparadas con R² de test y validación cruzada de 5 pliegues, con variables colineales

## Relacionados

- [[concepts/regresion-lineal]]
- [[concepts/regularizacion]]
- [[concepts/regularizacion-l2]]
- [[concepts/regresion-lasso]]
- [[concepts/elastic-net]]
- [[concepts/multicolinealidad]]
- [[concepts/sobreajuste]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/how-to-choose-your-regression-model.png`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=4]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 54.
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 59.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Ridge regression», https://en.wikipedia.org/wiki/Ridge_regression
[^5]: [[sources/machine-learning/assets/how-to-choose-your-regression-model.png]]
