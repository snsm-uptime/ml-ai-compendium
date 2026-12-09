---
aliases: [feature scaling]
courses: [machine-learning]
tags: [ciencia-de-datos]
dependencies: [z-score]
links: [regresion-logistica, arbol-de-decision, descenso-de-gradiente, z-score, regresion-ridge]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Escalado de variables

> Transformación de las variables de entrada a una escala común.

> [!abstract] Definición
> El escalado de variables es un paso de preprocesamiento que transforma las variables de entrada para que estén en una escala similar.[^1]

## Intuición

Cuando las escalas de las variables son muy distintas esto pesa en la elección del modelo: los árboles son invariantes a la escala, mientras que la regresión logística se entrena con las variables escaladas.[^2][^3][^4]

## Formalización

- Normalización min-max: $x' = \dfrac{x - \min(x)}{\max(x) - \min(x)}$, que lleva los valores a $[0, 1]$.[^1]
- Estandarización: $x' = \dfrac{x - \bar{x}}{\sigma}$, con $\bar{x}$ la media y $\sigma$ la desviación estándar de la variable.[^1]

## Notación

- En scikit-learn se usa `StandardScaler().fit_transform(X)`.[^5]

## Casos de uso

- Es importante en algoritmos basados en distancias, donde una variable de rango amplio dominaría el cálculo, y acelera la convergencia del descenso de gradiente.[^1]
- Los algoritmos basados en árboles de decisión no se ven afectados por el escalado.[^6]

## Ejemplos

## Relacionados

- [[concepts/arbol-de-decision]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/regresion-logistica]]
- [[concepts/regresion-ridge]]
- [[concepts/z-score]]

## Historial

- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Feature scaling», https://en.wikipedia.org/wiki/Feature_scaling
[^2]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 9.
[^3]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
[^4]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 25.
[^5]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 24.
[^6]: ⚠️ Fuente externa (no provista por el dueño): Educative, «What is feature scaling?», https://www.educative.io/answers/what-is-feature-scaling
