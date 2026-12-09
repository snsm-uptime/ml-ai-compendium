---
aliases: [naive Bayes]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [teorema-de-bayes]
links: [estimacion-de-maxima-verosimilitud, desbalance-de-clases]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Clasificador bayesiano ingenuo

> Clasificador que aplica el teorema de Bayes suponiendo variables independientes dada la clase.

> [!abstract] Definición
> Los métodos naive Bayes son algoritmos de aprendizaje supervisado que aplican el teorema de Bayes con la suposición «ingenua» de independencia condicional entre cada par de variables dada la clase.[^1]

## Intuición

Como $P(x_1, \dots, x_n)$ es constante para una entrada dada, basta elegir la clase que maximiza el numerador: $\hat{y} = \arg\max_y P(y)\prod_i P(x_i \mid y)$.[^1]

Pese a su suposición simplificada funciona bien en muchos casos reales, aunque es un mal estimador de probabilidades: las salidas de `predict_proba` no deben tomarse muy en serio.[^1]

## Formalización

$P(y \mid x_1, \dots, x_n) = \dfrac{P(y) \prod_i P(x_i \mid y)}{P(x_1, \dots, x_n)}$.[^2]

## Notación

- $y$ es la variable de clase, $x_1, \dots, x_n$ las variables de entrada, $P(y)$ la probabilidad a priori de la clase y $P(x_i \mid y)$ la verosimilitud de cada variable dada la clase.[^1]
- En scikit-learn, `GaussianNB` supone variables con distribución normal, `MultinomialNB` datos de conteo, `BernoulliNB` variables binarias, `ComplementNB` datos desbalanceados y `CategoricalNB` variables categóricas.[^1]

## Casos de uso

Es famoso en clasificación de documentos y filtrado de spam; necesita pocos datos de entrenamiento y es extremadamente rápido frente a métodos más sofisticados.[^1]

## Ejemplos

## Relacionados

- [[concepts/teorema-de-bayes]]
- [[concepts/estimacion-de-maxima-verosimilitud]]
- [[concepts/desbalance-de-clases]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «Naive Bayes», https://scikit-learn.org/stable/modules/naive_bayes.html
[^2]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
