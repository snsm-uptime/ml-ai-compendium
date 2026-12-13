---
aliases: [regularization]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [funcion-de-coste]
links: [sobreajuste, regresion-lasso, regresion-ridge, elastic-net, regularizacion-l1, regularizacion-l2, regresion-logistica]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regularización

> Penalizar el tamaño de los coeficientes en la función de coste para evitar el sobreajuste.

> [!abstract] Definición
> La regularización añade un término de penalización a la función de coste original que fuerza a los coeficientes a ser pequeños, para combatir el sobreajuste.[^1][^2][^3]

## Intuición

Coeficientes más pequeños dan un modelo menos confiado, con probabilidades más próximas a 0,5.[^4]

Si el modelo apenas sobreajusta, una regularización excesiva reduce demasiado su capacidad y empeora el rendimiento.[^5]

## Formalización

La regularización L1 suma $\lambda \sum_i |\beta_i|$ a la función de coste y la L2 suma $\lambda \sum_i \beta_i^2$.[^1][^6][^7]

Aplicada al error cuadrático medio: $\mathrm{MSE}_{\text{reg}} = \frac{1}{n}\sum_i (y_i - \hat{y}_i)^2 + \lambda \sum_j \beta_j^2$.[^8]

## Notación

En `LogisticRegression` de scikit-learn, que aplica L2 por defecto, el parámetro `C` actúa como el inverso de $\lambda$: $\lambda = 1/(C\cdot n)$, con $n$ el número de observaciones.[^9][^10]

## Casos de uso

Es habitual en problemas con muchas variables, en los que el modelo tiende a ajustarse demasiado a los datos de entrenamiento.[^2]

## Ejemplos

- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2
- [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]]: trayectorias de los coeficientes de Ridge, Lasso y Elastic Net al barrer λ; Lasso anula coeficientes y Ridge no

## Relacionados

- [[concepts/funcion-de-coste]]
- [[concepts/sobreajuste]]
- [[concepts/regresion-lasso]]
- [[concepts/regresion-ridge]]
- [[concepts/elastic-net]]
- [[concepts/regularizacion-l1]]
- [[concepts/regularizacion-l2]]
- [[concepts/regresion-logistica]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=4]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 52.
[^3]: Referencia oficial: James, G., Witten, D., Hastie, T. y Tibshirani, R. (2013), An Introduction to Statistical Learning, Springer, cap. 6 (Linear Model Selection and Regularization).
[^4]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 54.
[^5]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 79.
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 53.
[^7]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 54.
[^8]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^9]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 41.
[^10]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 52.
