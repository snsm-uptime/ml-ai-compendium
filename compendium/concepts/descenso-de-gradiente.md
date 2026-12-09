---
aliases: [gradient descent]
courses: [machine-learning]
tags: [optimizacion]
dependencies: [funcion-de-coste]
links: [tasa-de-aprendizaje, ecuacion-normal, regresion-lineal, regresion-logistica, minimos-cuadrados-ordinarios]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Descenso de gradiente

> Algoritmo iterativo que reduce la función de coste moviendo los parámetros contra el gradiente.

> [!abstract] Definición
> El descenso de gradiente parte de unos parámetros cualesquiera y los mejora paso a paso moviéndose en la dirección en que el coste más disminuye, el gradiente con signo negativo.[^1][^2]

## Intuición

Es como bajar una montaña con niebla: no se ve el valle, pero se nota la pendiente bajo los pies y se da un paso en esa dirección.[^3]

Un gradiente calculado analíticamente puede comprobarse con diferencias finitas: se mueve un poco un parámetro y se divide el cambio de la pérdida entre lo que se movió.[^4][^5]

Que la pérdida parezca estable no garantiza haber llegado al mínimo: los coeficientes pueden seguir cambiando de forma apreciable.[^6][^7]

## Formalización

Cada iteración repite cuatro pasos: predicción, pérdida, gradiente y actualización de los parámetros.[^8]

β ← β − η∇J(β), donde ∇J(β) es el vector de derivadas del coste respecto a cada β y η la tasa de aprendizaje.[^2][^9]

En la regresión logística, ∇_w L = Xᵀ(p − y)/n y ∂L/∂b = (1/n)Σᵢ(pᵢ − yᵢ); cada parámetro se actualiza con w ← w − α∇_w L y b ← b − α ∂L/∂b.[^7]

## Notación

- En $a_{n+1} = a_n − η∇f(a_n)$, $a_n$ es la estimación del mínimo en la iteración n, η el tamaño de paso o tasa de aprendizaje (un número positivo pequeño) y ∇f(a_n) el gradiente de f en ese punto.[^10]
- El tamaño de paso puede variar en cada iteración y entonces se escribe ηₙ: $x_{n+1} = x_n − η_n∇f(x_n)$, partiendo de un punto inicial x₀.[^10]

## Casos de uso

Puede ajustar una regresión lineal minimizando el MSE, actualizando la pendiente y el intercepto con una tasa de aprendizaje y un número máximo de iteraciones.[^11]

Se usa con muchas variables, cuando no hay solución cerrada como en la regresión logística, y como base de modelos más complejos como las redes neuronales; SGDRegressor de scikit-learn lo aplica a la regresión lineal.[^2][^7][^1]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q
- [[examples/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2

## Relacionados

- [[concepts/funcion-de-coste]]
- [[concepts/tasa-de-aprendizaje]]
- [[concepts/ecuacion-normal]]
- [[concepts/regresion-lineal]]
- [[concepts/regresion-logistica]]
- [[concepts/minimos-cuadrados-ordinarios]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `assets/ML Basics - Simple Linear Regression Example 1.png`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 7.
[^2]: [[sources/machine-learning/resumen-completo#Ecuación normal y descenso de gradiente]]
[^3]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 7.
[^4]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 25.
[^5]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 27.
[^6]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 45.
[^7]: [[sources/machine-learning/resumen-completo#Entrenamiento paso a paso]]
[^8]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 4.
[^9]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^10]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Gradient descent», https://en.wikipedia.org/wiki/Gradient_descent
[^11]: [[sources/machine-learning/assets/ML Basics - Simple Linear Regression Example 1.png]]
