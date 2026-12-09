---
aliases: [softmax]
courses: [machine-learning]
tags: [redes-neuronales]
dependencies: []
links: [regresion-logistica, funcion-sigmoide, entropia-cruzada]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Función softmax

> Convierte un vector de puntuaciones en probabilidades que suman 1.

> [!abstract] Definición
> La función softmax convierte una tupla de $K$ números reales en una distribución de probabilidad sobre $K$ resultados: las salidas son positivas y suman 1.[^1]

## Intuición

Es una aproximación suave del argmax: al exponenciar amplifica las diferencias, de modo que $\mathrm{softmax}(1, 2, 8) \approx (0{,}001;\ 0{,}002;\ 0{,}997)$.[^1]

Sumar la misma constante a todas las entradas no cambia el resultado, por eso se resta el máximo para estabilidad numérica; una temperatura alta reparte la probabilidad y una baja la concentra en el mayor valor.[^1]

## Formalización

En clasificación multiclase, $P(y = j \mid x) = \dfrac{e^{x^\top w_j}}{\sum_{k=1}^{K} e^{x^\top w_k}}$.[^2]

## Notación

- En $\sigma(z)_i = e^{z_i} / \sum_{j=1}^{K} e^{z_j}$, $z = (z_1, \dots, z_K)$ es el vector de entrada, $K$ el número de clases, $e$ la base del logaritmo natural y $\sigma(z)_i$ la probabilidad asignada al resultado $i$.[^1]
- Con un factor $\beta$ se escribe $\sigma(z)_i = e^{\beta z_i}/\sum_j e^{\beta z_j}$, donde $\beta$ es el inverso de la temperatura $T = 1/\beta$.[^1]

## Casos de uso

Convierte $K$ puntuaciones lineales en probabilidades de clase en la regresión logística multinomial y es la capa final habitual de una red neuronal clasificadora, entrenada con entropía cruzada.[^1]

En aprendizaje por refuerzo, la selección de acciones softmax (Boltzmann) convierte valores de acción en probabilidades; la temperatura regula la exploración.[^1]

## Ejemplos

## Relacionados

- [[concepts/regresion-logistica]]
- [[concepts/funcion-sigmoide]]
- [[concepts/entropia-cruzada]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Softmax function», https://en.wikipedia.org/wiki/Softmax_function
[^2]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
