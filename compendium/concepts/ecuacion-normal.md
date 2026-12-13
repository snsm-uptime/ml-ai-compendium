---
aliases: [normal equation]
courses: [machine-learning]
tags: [optimizacion]
dependencies: [funcion-de-coste, minimos-cuadrados-ordinarios]
links: [regresion-lineal, minimos-cuadrados-ordinarios, descenso-de-gradiente, funcion-de-coste, multicolinealidad, regresion-lineal-multiple]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Ecuación normal

> Fórmula cerrada que da los coeficientes exactos de mínimos cuadrados de una regresión lineal.

> [!abstract] Definición
> La ecuación normal da de una vez la solución exacta de los coeficientes que minimizan $J(\beta)$ en una regresión lineal.[^1]

## Intuición

Los valores ajustados $X\hat{\beta}$ son la proyección ortogonal de $y$ sobre el espacio columna de $X$: el residuo es perpendicular a todas las columnas y es el vector más corto de $y$ a ese espacio.[^2]

## Formalización

$\hat{\beta} = (X^\top X)^{-1} X^\top y$, obtenida al derivar $J(\beta)$, igualar a cero y despejar; $X$ es la matriz de variables con una fila por observación.[^1]

## Notación

- $(X^\top X)\hat{\beta} = X^\top y$, con $X$ la matriz de diseño $n \times p$, $y$ el vector de $n$ respuestas y $\hat{\beta}$ el vector de $p$ coeficientes estimados.[^2]
- $P = X(X^\top X)^{-1}X^\top$ es la matriz de proyección (matriz sombrero): $\hat{y} = Py$.[^2]

## Casos de uso

Conviene con pocas variables; no con muchas, porque invertir $X^\top X$ cuesta del orden de $O(n^3)$, ni cuando $X^\top X$ no es invertible por variables redundantes. `LinearRegression` de scikit-learn usa la vía exacta de mínimos cuadrados.[^1]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/funcion-de-coste]]
- [[concepts/minimos-cuadrados-ordinarios]]
- [[concepts/multicolinealidad]]
- [[concepts/regresion-lineal]]
- [[concepts/regresion-lineal-multiple]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Ecuación normal y descenso de gradiente]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Ordinary least squares», https://en.wikipedia.org/wiki/Ordinary_least_squares
