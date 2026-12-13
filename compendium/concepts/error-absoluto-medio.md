---
aliases: [mean absolute error (MAE)]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: []
links: [error-cuadratico-medio, raiz-del-error-cuadratico-medio, error-porcentual-absoluto-medio]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Error absoluto medio

> Métrica de regresión que promedia los errores en valor absoluto.

> [!abstract] Definición
> El MAE es la media de los errores en valor absoluto y penaliza todos los residuos por igual.[^1][^2]

## Intuición

Crece linealmente con el error, por lo que es la métrica más robusta cuando hay puntos atípicos que no queremos que dominen la evaluación.[^1][^2]

## Formalización

MAE = (1/m) Σᵢ |yᵢ − ŷᵢ|.[^1][^2]

## Notación

- En $\mathrm{MAE} = \frac{1}{n}\sum_{i=1}^{n} |y_i − x_i| = \frac{1}{n}\sum_i |e_i|$, yᵢ es el valor predicho, xᵢ el valor observado, eᵢ el error de la observación i y n el número de pares.[^3]

## Casos de uso

Es una medida de error habitual para evaluar pronósticos en series temporales y para comparar valores predichos con observados.[^3]

Se expresa en las mismas unidades que los datos, por lo que no sirve para comparar predicciones hechas en escalas distintas.[^3]

## Ejemplos

- [[examples/metricas_de_regresion_y_valores_atipicos/metricas_de_regresion_y_valores_atipicos]]: MAE, MSE, RMSE, MAPE y R² a mano y con scikit-learn, y cómo reaccionan a valores atípicos y a valores reales cercanos a cero

## Relacionados

- [[concepts/error-cuadratico-medio]]
- [[concepts/raiz-del-error-cuadratico-medio]]
- [[concepts/error-porcentual-absoluto-medio]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 14.
[^2]: [[sources/machine-learning/resumen-completo#Métricas de regresión]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Mean absolute error», https://en.wikipedia.org/wiki/Mean_absolute_error
