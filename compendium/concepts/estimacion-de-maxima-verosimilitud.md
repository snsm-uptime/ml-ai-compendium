---
aliases: [maximum likelihood estimation (MLE)]
courses: [machine-learning]
tags: [estadistica]
dependencies: []
links: [minimos-cuadrados-ordinarios, regresion-lineal, distribucion-normal, clasificador-bayesiano-ingenuo]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Estimación de máxima verosimilitud

> Elegir los parámetros que hacen más probables los datos observados.

> [!abstract] Definición
> La estimación de máxima verosimilitud es un método para estimar los parámetros de una distribución de probabilidad supuesta a partir de datos observados.[^1]

## Intuición

Elige los valores de los parámetros que hacen más probables los datos observados bajo el modelo supuesto.[^1]

## Formalización

$\hat{\theta} = \arg\max_\theta \prod_i P(x_i \mid \theta)$.[^2]

## Notación

- $L_n(\theta; y) = f_n(y; \theta)$ es la función de verosimilitud de la muestra $y$, y $\theta$ pertenece al espacio de parámetros $\Theta$.[^1]
- $\ell(\theta; y) = \ln L_n(\theta; y)$ es la log-verosimilitud; como el logaritmo es monótono, ambas alcanzan el máximo en el mismo $\theta$.[^1]

## Casos de uso

En regresión lineal con errores normales de igual varianza, el estimador de mínimos cuadrados ordinarios es el de máxima verosimilitud.[^1]

## Ejemplos

## Relacionados

- [[concepts/minimos-cuadrados-ordinarios]]
- [[concepts/regresion-lineal]]
- [[concepts/distribucion-normal]]
- [[concepts/clasificador-bayesiano-ingenuo]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Maximum likelihood estimation», https://en.wikipedia.org/wiki/Maximum_likelihood_estimation
[^2]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
