---
aliases: [Kullback-Leibler divergence]
courses: [machine-learning]
tags: [probabilidad]
dependencies: [entropia, entropia-cruzada]
links: [ganancia-de-informacion, teorema-de-bayes]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Divergencia de Kullback-Leibler

> Cuánto difiere una distribución aproximada Q de una distribución verdadera P.

> [!abstract] Definición
> La divergencia KL mide cuánto difiere una distribución aproximada $Q$ de una distribución verdadera $P$; también se llama entropía relativa.[^1]

## Intuición

Es la sorpresa extra esperada por usar $Q$ en lugar de $P$: el número medio de bits adicionales para codificar muestras de $P$ con un código optimizado para $Q$.[^1]

Siempre es no negativa (desigualdad de Gibbs) y vale 0 solo si $P = Q$, pero es asimétrica y no cumple la desigualdad triangular, así que no es una distancia.[^1]

## Formalización

$D_{KL}(P \parallel Q) = \sum_{x \in \mathcal{X}} P(x) \log \dfrac{P(x)}{Q(x)}$.[^2]

## Notación

- En $D_{KL}(P \parallel Q)$, $P$ suele ser la distribución de los datos o verdadera y $Q$ el modelo o aproximación, ambas sobre el mismo espacio muestral $\mathcal{X}$; con log en base 2 se mide en bits y en base $e$ en nats.[^1]

## Casos de uso

Se relaciona con la entropía cruzada mediante $D_{KL}(P \parallel Q) = H(P,Q) - H(P)$.[^1]

Se usa en aprendizaje automático, inferencia variacional (ELBO), ganancia de información en árboles de decisión, actualización bayesiana y selección de modelos.[^1]

## Ejemplos

## Relacionados

- [[concepts/entropia]]
- [[concepts/entropia-cruzada]]
- [[concepts/ganancia-de-informacion]]
- [[concepts/teorema-de-bayes]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Kullback–Leibler divergence», https://en.wikipedia.org/wiki/Kullback%E2%80%93Leibler_divergence
[^2]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
