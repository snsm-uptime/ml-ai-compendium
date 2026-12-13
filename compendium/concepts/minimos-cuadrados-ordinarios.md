---
aliases: [ordinary least squares (OLS)]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-lineal, funcion-de-coste]
links: [ecuacion-normal, descenso-de-gradiente, error-cuadratico-medio]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Mínimos cuadrados ordinarios

> Método que ajusta una regresión lineal minimizando la suma de residuos al cuadrado.

> [!abstract] Definición
> Los mínimos cuadrados ordinarios buscan los coeficientes que minimizan la suma de los cuadrados de los residuos.[^1]

## Intuición

La ecuación normal es exacta, pero invertir XᵀX cuesta del orden de O(n³) con n el número de variables, y falla si XᵀX no es invertible por variables redundantes.[^2]

## Formalización

La solución cerrada se obtiene derivando J(β), igualando a cero y despejando: β̂ = (XᵀX)⁻¹Xᵀy, con X la matriz de variables e y el vector objetivo.[^2][^3]

Con una variable, igualar a cero las derivadas parciales de S respecto de A y B da A = Σ(xᵢ − x̄)(yᵢ − ȳ) / Σ(xᵢ − x̄)² y B = ȳ − Ax̄.[^1]

## Notación

## Casos de uso

Se usa para estimar modelos de regresión lineal tanto con datos experimentales, donde los regresores los fija el diseño, como con datos observacionales.[^4]

Es la opción preferida cuando los errores son no correlacionados y homocedásticos: por el teorema de Gauss–Markov es entonces el mejor estimador lineal insesgado (BLUE), y con errores normales coincide con el de máxima verosimilitud.[^4]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q

## Relacionados

- [[concepts/regresion-lineal]]
- [[concepts/funcion-de-coste]]
- [[concepts/ecuacion-normal]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/error-cuadratico-medio]]

## Historial

- 2026-12-08: creado desde `assets/ML Basics - Simple Linear Regression Example 1.png`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/machine-learning/assets/ML Basics - Simple Linear Regression Example 1.png]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 7.
[^3]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Ordinary least squares», https://en.wikipedia.org/wiki/Ordinary_least_squares
