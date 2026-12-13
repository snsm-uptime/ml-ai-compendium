---
aliases: [linear regression]
courses: [machine-learning, big-data-science]
tags: [aprendizaje-supervisado]
dependencies: [funcion-de-coste]
links: [minimos-cuadrados-ordinarios, descenso-de-gradiente, error-cuadratico-medio, coeficiente-de-determinacion, regresion-lineal-multiple, multicolinealidad, regularizacion, heterocedasticidad, grafico-q-q, escalado-de-variables, regresion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# Regresión lineal

> Modelo que predice una variable numérica como combinación lineal de las variables predictoras.

> [!abstract] Definición
> La regresión lineal modela la relación entre una variable objetivo y y una o más variables predictoras x mediante una función lineal; entrenarla es encontrar los coeficientes que minimizan la suma de los cuadrados de los residuos.[^1][^2][^3][^4] Es un modelo de aprendizaje supervisado de regresión que establece una relación lineal entre las características de entrada y la salida.[^19]

## Intuición

La predicción es una recta: β₀ es el valor cuando x = 0 y β₁ lo que sube y por cada unidad de x.[^1]

El coeficiente βⱼ es el cambio esperado en la predicción cuando xⱼ aumenta en una unidad, manteniendo constantes el resto de variables.[^5][^6]

Si las variables tienen escalas distintas, los coeficientes en bruto no son comparables; estandarizando las variables antes del ajuste, el coeficiente de mayor valor absoluto identifica la variable más influyente.[^5][^7][^6]

Para comprobar el ajuste se grafican los residuos frente a la predicción, que deben repartirse al azar alrededor de 0, y un gráfico Q-Q de los residuos contra una normal.[^8]

No todos los conjuntos de datos admiten una regresión lineal: el mejor modelo no es necesariamente el de mejores estadísticas, sino el que equilibra ajuste, complejidad y capacidad de generalización.[^9][^10]

## Formalización

Con una sola variable, el modelo es y = β₀ + β₁x, donde β₀ es el intercepto y β₁ la pendiente, y la función de coste es J(β) = Σᵢ (yᵢ − (β₀ + β₁xᵢ))².[^2][^3][^1]

En general, y = β₀ + β₁x₁ + β₂x₂ + … + βₙxₙ + ε.[^11]

Las hipótesis de la regresión lineal son que los residuos y − ŷ sean aleatorios, sin patrón y aproximadamente normales, con varianza constante.[^9][^12][^1]

Los supuestos habituales son linealidad de las variables, independencia de los residuos, distribución normal de los residuos y varianza igual de los residuos.[^13]

## Notación

- LinearRegression de scikit-learn resuelve el ajuste por la vía exacta de mínimos cuadrados; SGDRegressor implementa la variante por descenso de gradiente.[^14]
- El material llama a x 'variables dependientes' por error; x son variables predictoras (independientes) y solo y es la variable dependiente u objetivo.[^15]

## Casos de uso

Se usa para predecir ventas, analizar la demanda de mercado, evaluar riesgos financieros, estimar precios de bienes raíces y analizar resultados educativos.[^16]

Un ejemplo habitual es predecir el precio de una vivienda a partir de su tamaño y número de habitaciones.[^17][^18]

Un ejemplo clásico de dependencia lineal es la relación entre altura y peso.[^13]

Sirve para predecir un valor numérico continuo cuando la relación es aproximadamente lineal y se quiere entender el efecto de cada variable; no sirve si los residuos muestran una curva o se ensanchan, ni para clasificar.[^1]

Con multicolinealidad los coeficientes pueden salir grandes y de signo opuesto; la regularización los estabiliza.[^6]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q
- [[examples/regresion_multivariable_y_matriz_de_correlacion/regresion_multivariable_y_matriz_de_correlacion]]: mapa de calor de correlaciones, regresión con varias variables, coeficientes en bruto frente a estandarizados y residuos heterocedásticos

## Relacionados

- [[concepts/funcion-de-coste]]
- [[concepts/minimos-cuadrados-ordinarios]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/error-cuadratico-medio]]
- [[concepts/coeficiente-de-determinacion]]
- [[concepts/regresion-lineal-multiple]]
- [[concepts/multicolinealidad]]
- [[concepts/regularizacion]]
- [[concepts/heterocedasticidad]]
- [[concepts/grafico-q-q]]
- [[concepts/escalado-de-variables]]
- [[concepts/regresion]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: creado desde `assets/ML Basics - Simple Linear Regression Example 1.png`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/resumen-completo#Modelo y función de coste]]
[^2]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=2]]
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 6.
[^4]: Referencia oficial: James, G., Witten, D., Hastie, T. y Tibshirani, R. (2013). An Introduction to Statistical Learning. Springer.
[^5]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 31.
[^6]: [[sources/machine-learning/resumen-completo#Interpretación de coeficientes]]
[^7]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 32.
[^8]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 13.
[^9]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 9.
[^10]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 15.
[^11]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^12]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 11.
[^13]: [[sources/machine-learning/assets/ML Basics - Simple Linear Regression Example 1.png]]
[^14]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 7.
[^15]: [[sources/machine-learning/resumen-completo#1. Variables dependientes e independientes]]
[^16]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 8.
[^17]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=4]]
[^18]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=5]]
[^19]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=12]]
