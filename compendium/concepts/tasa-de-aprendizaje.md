---
aliases: [learning rate]
courses: [machine-learning]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [funcion-de-coste, regresion-logistica]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Tasa de aprendizaje

> Hiperparámetro que fija el tamaño de cada paso del descenso de gradiente.

> [!abstract] Definición
> La tasa de aprendizaje α controla el tamaño del paso con que cada parámetro se mueve en sentido contrario a su gradiente.[^1][^2]

## Intuición

Con un valor pequeño se avanza despacio pero seguro; con uno grande se avanza rápido a riesgo de pasarse de largo.[^1]

Una tasa demasiado grande puede hacer que la pérdida oscile o incluso aumente en lugar de bajar.[^3]

## Formalización

w ← w − α∇wL y b ← b − α ∂L/∂b.[^1]

## Notación

- Se escribe η o α.[^2][^4]

## Casos de uso

Permite que el algoritmo aprenda más rápido o más despacio.[^5]

En el notebook de regresión logística, con 300 iteraciones, α = 0.01 deja la pérdida en 0.379, α = 0.1 en 0.220 y α = 1 la estabiliza en torno a 0.208 en menos de 100 iteraciones.[^4]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/funcion-de-coste]]
- [[concepts/regresion-logistica]]

## Historial

- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/ML Basics - Simple Linear Regression Example 1.png`.

[^1]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 28.
[^2]: [[sources/machine-learning/resumen-completo#Ecuación normal y descenso de gradiente]]
[^3]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 37.
[^4]: [[sources/machine-learning/resumen-completo#Entrenamiento paso a paso]]
[^5]: [[sources/machine-learning/assets/ML Basics - Simple Linear Regression Example 1.png]]
