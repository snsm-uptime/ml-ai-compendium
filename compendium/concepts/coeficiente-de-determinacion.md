---
aliases: [coefficient of determination]
courses: [probabilidad-estadistica, machine-learning]
tags: [evaluacion-de-modelos]
dependencies: []
links: [correlacion, error-cuadratico-medio, raiz-del-error-cuadratico-medio, regresion-lineal]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Coeficiente de determinación

> Métrica R² que compara los errores de un modelo de regresión con la variación de los datos.

> [!abstract] Definición
> El coeficiente de determinación R² es una métrica habitual para cuantificar la precisión de un modelo de regresión.[^1]

## Intuición

R² es la proporción de la variación de la variable dependiente que explica el modelo de regresión.[^3][^4]

Toma valores en (−∞, 1], donde 1 es un ajuste perfecto y 0 equivale a predecir siempre la media.[^4][^6]

## Formalización

R² = 1 − Σᵢ(yᵢ − ŷᵢ)² / Σᵢ(yᵢ − ȳ)², donde yᵢ es el valor observado, ŷᵢ el predicho, ȳ la media de los observados y n el número de observaciones.[^2][^1][^5]

## Notación

- Los apuntes lo llaman 'error cuadrático medio R²', pero la fórmula que dan es la del coeficiente de determinación.[^2]

## Casos de uso

Se usa para validar la precisión de los resultados de un modelo comparándolos con las predicciones.[^2]

Al aplicar una regresión lineal conviene que R² sea lo más próximo a 1 posible.[^7]

Un R² de entrenamiento elevado no garantiza que el modelo generalice: hay que validarlo con datos no vistos.[^8][^6]

## Ejemplos

- [[examples/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje]]: polinomios de grado 1, 4 y 15 con R² de entrenamiento frente a validación cruzada, y curvas de aprendizaje que distinguen alto sesgo de alta varianza
- [[examples/metricas_de_regresion_y_valores_atipicos/metricas_de_regresion_y_valores_atipicos]]: MAE, MSE, RMSE, MAPE y R² a mano y con scikit-learn, y cómo reaccionan a valores atípicos y a valores reales cercanos a cero

## Relacionados

- [[concepts/correlacion]]
- [[concepts/error-cuadratico-medio]]
- [[concepts/raiz-del-error-cuadratico-medio]]
- [[concepts/regresion-lineal]]

## Historial

- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: actualizado desde `resumen-completo.md`.

[^1]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 5.
[^2]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=3]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Coefficient of determination», https://en.wikipedia.org/wiki/Coefficient_of_determination
[^4]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 14.
[^5]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^6]: [[sources/machine-learning/resumen-completo#Métricas de regresión]]
[^7]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 9.
[^8]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 47.
