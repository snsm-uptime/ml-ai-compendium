---
aliases: [gradient descent]
courses: [machine-learning, calculo-optimizacion]
tags: [optimizacion]
dependencies: [funcion-de-coste, gradiente, funcion-objetivo]
links: [tasa-de-aprendizaje, ecuacion-normal, regresion-lineal, regresion-logistica, minimos-cuadrados-ordinarios, extremo-local, extremo-global, descenso-de-gradiente-por-lotes, descenso-de-gradiente-estocastico, descenso-de-gradiente-por-minilotes, momento-optimizacion, optimizador-adaptativo]
created: 2026-12-08T21:13-06:00
updated: 2026-12-13T20:08-06:00
---

# Descenso de gradiente

> Método iterativo que busca el mínimo de una función objetivo, como el coste de un modelo, dando pasos contra el gradiente.

> [!abstract] Definición
> El descenso de gradiente es un método iterativo general de optimización numérica que busca el mínimo (o el máximo) de cualquier función objetivo: parte de un punto inicial y, usando la información local del gradiente, da pasos sucesivos en sentido contrario a él hacia un mínimo local o global.[^12][^13][^14] En aprendizaje automático se usa para mejorar paso a paso los parámetros de un modelo, moviéndolos en la dirección en que su función de coste más disminuye, el gradiente con signo negativo.[^1][^2]

## Intuición

Es como bajar una montaña con niebla: no se ve el valle, pero se nota la pendiente bajo los pies y se da un paso en esa dirección.[^3]

Un gradiente calculado analíticamente puede comprobarse con diferencias finitas: se mueve un poco un parámetro y se divide el cambio de la pérdida entre lo que se movió.[^4][^5]

Que la pérdida parezca estable no garantiza haber llegado al mínimo: los coeficientes pueden seguir cambiando de forma apreciable.[^6][^7]

También es como una pelota sobre y = f(x) que en cada paso mira la pendiente bajo sus pies y avanza en sentido opuesto; a diferencia de la pelota real, el tamaño del paso lo controla la tasa de aprendizaje α.[^13]

En el caso multidimensional la trayectoria es perpendicular a las curvas de nivel, porque −∇f es en cada punto la dirección de descenso más eficiente.[^15][^16]

## Formalización

Cada iteración repite cuatro pasos: predicción, pérdida, gradiente y actualización de los parámetros.[^8]

β ← β − η∇J(β), donde ∇J(β) es el vector de derivadas del coste respecto a cada β y η la tasa de aprendizaje.[^2][^9]

En la regresión logística, ∇_w L = Xᵀ(p − y)/n y ∂L/∂b = (1/n)Σᵢ(pᵢ − yᵢ); cada parámetro se actualiza con w ← w − α∇_w L y b ← b − α ∂L/∂b.[^7]

Para una función objetivo cualquiera los pasos son: inicializar x₀, la tasa de aprendizaje y un criterio de parada; calcular ∇f(xₖ); actualizar xₖ₊₁ = xₖ − α∇f(xₖ); repetir hasta cumplir el criterio de parada.[^12][^17][^18]

Los criterios de parada típicos son un número máximo de iteraciones o una diferencia muy pequeña entre iterados, ‖xₖ₊₁ − xₖ‖, o entre valores de la función, |f(xₖ₊₁) − f(xₖ)|.[^12][^17][^18]

El signo menos convierte el algoritmo en una minimización; para maximizar se suma el gradiente (ascenso del gradiente), o se minimiza −f.[^18][^19]

Para f(x) = 2x² − 4x + 5 con x₀ = 3 y α = 0.1, el primer paso da x₁ = 3 − 0.1·(4·3 − 4) = 2.2.[^17]

## Notación

| Símbolo | machine-learning | calculo-optimizacion |
|---|---|---|
| Punto que se actualiza | β, w, b, aₙ | xₖ |
| Tasa de aprendizaje | η o α | α |

- En $a_{n+1} = a_n − η∇f(a_n)$, $a_n$ es la estimación del mínimo en la iteración n, η el tamaño de paso o tasa de aprendizaje (un número positivo pequeño) y ∇f(a_n) el gradiente de f en ese punto.[^10]
- El tamaño de paso puede variar en cada iteración y entonces se escribe ηₙ: $x_{n+1} = x_n − η_n∇f(x_n)$, partiendo de un punto inicial x₀.[^10]

## Casos de uso

Puede ajustar una regresión lineal minimizando el MSE, actualizando la pendiente y el intercepto con una tasa de aprendizaje y un número máximo de iteraciones.[^11]

Se usa con muchas variables, cuando no hay solución cerrada como en la regresión logística, y como base de modelos más complejos como las redes neuronales; SGDRegressor de scikit-learn lo aplica a la regresión lineal.[^2][^7][^1]

La forma canónica calcula el gradiente exacto sobre todo el dataset; en la práctica tiene un coste O(N) por iteración, zigzaguea en valles estrechos y usa una única tasa de aprendizaje para todos los parámetros, limitaciones que motivan sus variantes.[^20]

Con f(x, y) = x² + y² y ∇f = (2x, 2y), los puntos sucesivos se acercan al mínimo global (0, 0).[^17][^21]

Para f(x) = x² con gradiente 2x, α = 0.1 y x₀ = 5, tras 50 iteraciones x queda cerca del mínimo 0.[^21][^22]

Sobre f(x, y) = x² + 2y² con α = 0.15 la trayectoria parte de (2.5, 2) y llega a ≈ (1.6 × 10⁻⁶, 2.4 × 10⁻¹⁶) en 40 iteraciones.[^15][^16]

## Ejemplos

- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q
- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2
- [[examples/descenso_de_gradiente_tasa_de_aprendizaje/descenso_de_gradiente_tasa_de_aprendizaje]]: descenso de gradiente genérico con criterio de parada: tasas lenta, adecuada y divergente, trayectoria sobre curvas de nivel y mínimo local que depende del punto de partida
- [[examples/momento_y_adam_funcion_mal_condicionada/momento_y_adam_funcion_mal_condicionada]]: descenso básico, momento, AdaGrad, RMSProp y Adam sobre una cuadrática mal condicionada: zigzag, convergencia de f en escala logarítmica y paso efectivo de AdaGrad frente a RMSProp
- [[examples/ascenso_del_gradiente_maximizar_ingresos/ascenso_del_gradiente_maximizar_ingresos]]: maximizar R(p) = −2p² + 60p − 200 sumando el gradiente, equivalente a minimizar −R, con α = 0.5 que oscila y α = 0.01 que avanza lento hacia el óptimo p = 15

## Relacionados

- [[concepts/funcion-de-coste]]
- [[concepts/tasa-de-aprendizaje]]
- [[concepts/ecuacion-normal]]
- [[concepts/regresion-lineal]]
- [[concepts/regresion-logistica]]
- [[concepts/minimos-cuadrados-ordinarios]]
- [[concepts/gradiente]]
- [[concepts/funcion-objetivo]]
- [[concepts/extremo-local]]
- [[concepts/extremo-global]]
- [[concepts/descenso-de-gradiente-por-lotes]]
- [[concepts/descenso-de-gradiente-estocastico]]
- [[concepts/descenso-de-gradiente-por-minilotes]]
- [[concepts/momento-optimizacion]]
- [[concepts/optimizador-adaptativo]]
- [[concepts/ascenso-del-gradiente]]
- [[concepts/criterio-de-parada]]
- [[concepts/mal-condicionamiento]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `assets/ML Basics - Simple Linear Regression Example 1.png`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-09: actualizado desde `assets/apuntes.pdf`.
- 2026-12-09: actualizado desde `assets/nb1.ipynb`.
- 2026-12-13: actualizado desde `assets/apuntes.pdf`.
- 2026-12-13: actualizado desde `assets/nb1.ipynb`.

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
[^12]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=9]]
[^13]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 62.
[^14]: Referencia oficial: Boyd, S. y Vandenberghe, L. Convex Optimization. Cambridge University Press, 2004.
[^15]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 73.
[^16]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 74.
[^17]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=10]]
[^18]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 63.
[^19]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 70.
[^20]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 75.
[^21]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=11]]
[^22]: [[sources/calculo-optimizacion/assets/apuntes.pdf#page=12]]
