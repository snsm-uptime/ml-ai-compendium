---
aliases: [learning rate]
courses: [machine-learning, calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [funcion-de-coste, regresion-logistica, optimizador-adaptativo]
created: 2026-12-08T21:13-06:00
updated: 2026-12-13T20:08-06:00
---

# Tasa de aprendizaje

> Hiperparámetro que fija el tamaño de cada paso del descenso de gradiente.

> [!abstract] Definición
> La tasa de aprendizaje α es un hiperparámetro que controla el tamaño de los pasos que da el descenso de gradiente en cada iteración.[^6][^7][^8] Fija cuánto se mueve cada parámetro en sentido contrario a su gradiente.[^1][^2]

## Intuición

Con un valor pequeño se avanza despacio pero seguro; con uno grande se avanza rápido a riesgo de pasarse de largo.[^1]

Una tasa demasiado grande puede hacer que la pérdida oscile o incluso aumente en lugar de bajar.[^3]

Si es demasiado pequeña, la convergencia es segura pero muy lenta; si es adecuada, razonable; si es demasiado grande, los pasos sobrepasan el mínimo y la trayectoria oscila o diverge.[^8][^9]

## Formalización

w ← w − α∇wL y b ← b − α ∂L/∂b.[^1]

## Notación

- Se escribe η o α.[^2][^4]
- La tasa de aprendizaje suele cambiarse durante el entrenamiento con programas como decaimiento por pasos, exponencial o polinomial, o con un calentamiento inicial.[^11]

## Casos de uso

Permite que el algoritmo aprenda más rápido o más despacio.[^5]

En el notebook de regresión logística, con 300 iteraciones, α = 0.01 deja la pérdida en 0.379, α = 0.1 en 0.220 y α = 1 la estabiliza en torno a 0.208 en menos de 100 iteraciones.[^4]

Un valor típico de partida está en [10⁻⁴, 10⁻¹]; es habitual el decaimiento de la tasa, empezar grande y reducirla al acercarse al mínimo.[^10]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q
- [[examples/descenso_de_gradiente_tasa_de_aprendizaje/descenso_de_gradiente_tasa_de_aprendizaje]]: descenso de gradiente genérico con criterio de parada: tasas lenta, adecuada y divergente, trayectoria sobre curvas de nivel y mínimo local que depende del punto de partida
- [[examples/ascenso_del_gradiente_maximizar_ingresos/ascenso_del_gradiente_maximizar_ingresos]]: maximizar R(p) = −2p² + 60p − 200 sumando el gradiente, equivalente a minimizar −R, con α = 0.5 que oscila y α = 0.01 que avanza lento hacia el óptimo p = 15

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/funcion-de-coste]]
- [[concepts/regresion-logistica]]
- [[concepts/optimizador-adaptativo]]
- [[concepts/ascenso-del-gradiente]]
- [[concepts/criterio-de-parada]]

## Historial

- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/ML Basics - Simple Linear Regression Example 1.png`.
- 2026-12-09: actualizado desde `assets/apuntes.pdf`.
- 2026-12-09: actualizado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

[^1]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 28.
[^2]: [[sources/machine-learning/resumen-completo#Ecuación normal y descenso de gradiente]]
[^3]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 37.
[^4]: [[sources/machine-learning/resumen-completo#Entrenamiento paso a paso]]
[^5]: [[sources/machine-learning/assets/ML Basics - Simple Linear Regression Example 1.png]]
[^6]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=9]]
[^7]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 62.
[^8]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 67.
[^9]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 68.
[^10]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 69.
[^11]: ⚠️ Fuente externa (no provista por el dueño): IBM Think, «Learning rate», https://www.ibm.com/think/topics/learning-rate
