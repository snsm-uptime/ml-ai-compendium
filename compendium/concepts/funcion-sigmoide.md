---
aliases: [sigmoid function]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: []
links: [regresion-logistica, funcion-softmax, frontera-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Función sigmoide

> Lleva cualquier número real al intervalo (0, 1) sin alterar el orden.

> [!abstract] Definición
> La sigmoide convierte cualquier combinación lineal z en una probabilidad entre 0 y 1 sin alterar el orden de las observaciones.[^1][^2][^3]

## Intuición

z = 0 da 0,5; z positivo da más de 0,5 y negativo menos; la curva se satura, y a partir de z ≈ 4 el modelo ya está casi seguro.[^4][^1]

## Formalización

σ(z) = 1/(1 + e^(−z)); σ(0) = 0.5 y la curva se satura a partir de z ≈ 4.[^3][^5][^2]

## Notación

- σ denota la sigmoide logística σ(x) = 1/(1 + e^(−x)), con x real y salida estrictamente entre 0 y 1; e es la base del logaritmo natural.[^7]
- «Sigmoide» designa en general cualquier función acotada, diferenciable y creciente con forma de S, como tanh, que va de −1 a 1; en aprendizaje automático suele referirse a la σ anterior.[^7]

## Casos de uso

Es la función con la que la regresión logística convierte la puntuación lineal en probabilidad.[^6]

## Ejemplos

- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2

## Relacionados

- [[concepts/regresion-logistica]]
- [[concepts/funcion-softmax]]
- [[concepts/frontera-de-decision]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 69.
[^2]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 8.
[^3]: [[sources/machine-learning/resumen-completo#Sigmoide y probabilidad]]
[^4]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 10.
[^5]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^6]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=2]]
[^7]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Sigmoid function», https://en.wikipedia.org/wiki/Sigmoid_function
