---
aliases: [mean squared error (MSE)]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [funcion-de-coste]
links: [raiz-del-error-cuadratico-medio, error-absoluto-medio, error-porcentual-absoluto-medio, coeficiente-de-determinacion, minimos-cuadrados-ordinarios, regresion-lineal]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Error cuadrático medio

> Métrica de regresión que promedia los errores al cuadrado.

> [!abstract] Definición
> El MSE es la media de los cuadrados de los errores entre los valores reales y los predichos.[^1][^2]

## Intuición

Es la métrica que minimiza la regresión por mínimos cuadrados y la que el modelo optimiza durante el entrenamiento, aunque no siempre es la más informativa.[^1]

Penaliza los errores cuadráticamente, por lo que es mucho más sensible a los valores atípicos que el MAE.[^1]

## Formalización

MSE = (1/m) Σᵢ (yᵢ − ŷᵢ)².[^1][^3][^2]

## Notación

- En MSE = Σ(yᵢ − pᵢ)²/n, yᵢ es el i-ésimo valor observado, pᵢ su valor predicho y n el número de observaciones.[^4]
- Para un estimador θ̂ de un parámetro θ se escribe MSE(θ̂) = E[(θ̂ − θ)²] = Var(θ̂) + Sesgo(θ̂)²; su raíz cuadrada es el RMSE, en las mismas unidades que y.[^5]

## Casos de uso

Al aplicar una regresión lineal conviene que el MSE sea lo más pequeño posible.[^6]

Conviene cuando los errores grandes son especialmente graves, porque crece cuadráticamente; está en unidades al cuadrado de y.[^2]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q
- [[examples/metricas_de_regresion_y_valores_atipicos/metricas_de_regresion_y_valores_atipicos]]: MAE, MSE, RMSE, MAPE y R² a mano y con scikit-learn, y cómo reaccionan a valores atípicos y a valores reales cercanos a cero

## Relacionados

- [[concepts/funcion-de-coste]]
- [[concepts/raiz-del-error-cuadratico-medio]]
- [[concepts/error-absoluto-medio]]
- [[concepts/error-porcentual-absoluto-medio]]
- [[concepts/coeficiente-de-determinacion]]
- [[concepts/minimos-cuadrados-ordinarios]]
- [[concepts/regresion-lineal]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 14.
[^2]: [[sources/machine-learning/resumen-completo#Métricas de regresión]]
[^3]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^4]: ⚠️ Fuente externa (no provista por el dueño): Encyclopaedia Britannica, «Mean squared error», https://www.britannica.com/science/mean-squared-error
[^5]: ⚠️ Fuente externa (no provista por el dueño): Weisstein, E. W., «Mean Square Error», MathWorld, https://mathworld.wolfram.com/MeanSquareError.html
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 9.
