---
aliases: [mean absolute percentage error (MAPE)]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: []
links: [error-absoluto-medio, error-cuadratico-medio]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Error porcentual absoluto medio

> Métrica de regresión que mide el error relativo medio en porcentaje.

> [!abstract] Definición
> El MAPE es el error medio en proporción al valor real, expresado en porcentaje.[^1][^2]

## Intuición

Se interpreta de forma muy intuitiva como un error relativo: cada error se divide por el valor real, así que permite comparar la precisión entre series de distinta escala.[^3]

Es asimétrico: una predicción por debajo del real tiene como mucho un 100 % de error, pero una por encima no tiene límite superior, por lo que favorece sistemáticamente a los modelos que predicen de menos.[^3]

## Formalización

MAPE = (100/m) Σᵢ |(yᵢ − ŷᵢ)/yᵢ|.[^1][^2]

## Notación

- En MAPE = (100 %/n) Σₜ |(Aₜ − Fₜ)/Aₜ|, Aₜ es el valor real, Fₜ el valor pronosticado y n el número de puntos ajustados.[^3]

## Casos de uso

Conviene cuando importa el error relativo o y varía en órdenes de magnitud; no si algún yᵢ vale 0 o está cerca de 0, porque la división se dispara.[^2][^1]

## Ejemplos

- [[examples/metricas_de_regresion_y_valores_atipicos/metricas_de_regresion_y_valores_atipicos]]: MAE, MSE, RMSE, MAPE y R² a mano y con scikit-learn, y cómo reaccionan a valores atípicos y a valores reales cercanos a cero

## Relacionados

- [[concepts/error-absoluto-medio]]
- [[concepts/error-cuadratico-medio]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 14.
[^2]: [[sources/machine-learning/resumen-completo#Métricas de regresión]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Mean absolute percentage error», https://en.wikipedia.org/wiki/Mean_absolute_percentage_error
