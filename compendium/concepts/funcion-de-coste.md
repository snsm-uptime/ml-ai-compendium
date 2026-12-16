---
aliases: [cost function]
courses: [machine-learning, calculo-optimizacion]
tags: [optimizacion]
dependencies: [funcion-objetivo]
links: [error-cuadratico-medio, perdida-logistica, entropia-cruzada, descenso-de-gradiente, regularizacion, regresion-lineal]
created: 2026-12-08T21:13-06:00
updated: 2026-12-13T20:08-06:00
---

# Función de coste

> Número que resume cuánto se equivoca un modelo y que el entrenamiento minimiza.

> [!abstract] Definición
> La función de coste mide con un único número cuánto se equivoca el modelo, y el entrenamiento busca los parámetros que la minimizan.[^1][^2][^3] En aprendizaje automático la función objetivo suele llamarse función de pérdida (loss) o función de coste.[^10]

## Intuición

Añadir un término de penalización a la función de coste original fuerza a los coeficientes a ser pequeños.[^4][^5]

## Formalización

En la regresión lineal la función de coste es la suma de cuadrados de los residuos; en la regresión logística, la log-loss.[^6][^7][^3][^8]

## Notación

- En clasificación la pérdida se escribe $L(\hat{y}, y)$, con $\hat{y}$ la predicción e $y$ el valor real; en estimación, $L(\theta, \delta(X))$, con $\theta$ el parámetro verdadero, $\delta$ la regla de decisión y $X$ los datos.[^9]
- El riesgo es la pérdida esperada: $R(\theta, \delta) = E_\theta[L(\theta, \delta(X))]$.[^9]

## Casos de uso

Son ejemplos el error cuadrático medio en regresión y la entropía cruzada en clasificación.[^10]

En estadística guía la estimación de parámetros: con la pérdida cuadrática $(\theta - \hat{\theta})^2$ el riesgo coincide con el error cuadrático medio.[^9]

En economía y teoría de la decisión representa un coste monetario o un arrepentimiento, y criterios como el minimax eligen la decisión que minimiza el peor riesgo.[^9]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q

## Relacionados

- [[concepts/error-cuadratico-medio]]
- [[concepts/perdida-logistica]]
- [[concepts/entropia-cruzada]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/regularizacion]]
- [[concepts/funcion-objetivo]]
- [[concepts/regresion-lineal]]

## Historial

- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 15.
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 7.
[^3]: [[sources/machine-learning/resumen-completo#Modelo y función de coste]]
[^4]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=4]]
[^5]: [[sources/machine-learning/resumen-completo#Regularización L1 y L2]]
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 6.
[^7]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 63.
[^8]: [[sources/machine-learning/resumen-completo#Log-loss]]
[^9]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Loss function», https://en.wikipedia.org/wiki/Loss_function
[^10]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 54.
