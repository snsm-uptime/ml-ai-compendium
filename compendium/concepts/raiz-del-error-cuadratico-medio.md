---
aliases: [root mean squared error (RMSE)]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [error-cuadratico-medio]
links: [error-absoluto-medio, coeficiente-de-determinacion, modelo-de-referencia]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Raíz del error cuadrático medio

> Raíz del MSE, que mide el error típico en las unidades de la variable objetivo.

> [!abstract] Definición
> El RMSE es la raíz cuadrada del MSE y vuelve a las unidades de y.[^1][^2]

## Intuición

Conserva las unidades de y, así que se interpreta de forma natural.[^2]

## Formalización

RMSE = √((1/m) Σᵢ (yᵢ − ŷᵢ)²).[^2][^1]

## Notación

- $\mathrm{RMSD} = \sqrt{\sum_{t=1}^{T} (y_t - \hat{y}_t)^2 / T}$, donde $y_t$ es el valor observado, $\hat{y}_t$ el predicho y $T$ el número de predicciones (con datos transversales se usan $i$ y $n$).[^3]
- Para un estimador $\hat{\theta}$ de $\theta$: $\mathrm{RMSD}(\hat{\theta}) = \sqrt{\mathrm{MSE}(\hat{\theta})} = \sqrt{E[(\hat{\theta} - \theta)^2]}$; también se llama RMSD (desviación cuadrática media).[^3]

## Casos de uso

Junto con R² se usa para evaluar sobre el conjunto de test un modelo de referencia de regresión.[^4]

Se usa cuando los errores grandes son graves y se quiere leer el error en las unidades de y; hereda la sensibilidad del MSE a los valores atípicos.[^1]

## Ejemplos

- [[examples/metricas_de_regresion_y_valores_atipicos/metricas_de_regresion_y_valores_atipicos]]: MAE, MSE, RMSE, MAPE y R² a mano y con scikit-learn, y cómo reaccionan a valores atípicos y a valores reales cercanos a cero

## Relacionados

- [[concepts/error-cuadratico-medio]]
- [[concepts/error-absoluto-medio]]
- [[concepts/coeficiente-de-determinacion]]
- [[concepts/modelo-de-referencia]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Métricas de regresión]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 14.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Root mean square deviation», https://en.wikipedia.org/wiki/Root_mean_square_deviation
[^4]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 74.
