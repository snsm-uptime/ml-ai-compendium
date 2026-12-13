---
aliases: [F-beta score]
courses: [probabilidad-estadistica]
tags: [evaluacion-de-modelos]
dependencies: [precision, sensibilidad, f1-score]
links: []
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Fβ-Score

> Generalización del F1-Score que pondera la sensibilidad frente a la precisión con β.

> [!abstract] Definición
> El Fβ-Score generaliza el F1-Score y permite ajustar el equilibrio entre precisión y sensibilidad con un parámetro β.[^1][^2]

## Intuición

Con β = 1 equivale al F1; con β > 1 pesa más la sensibilidad y con β < 1 pesa más la precisión.[^2]

## Formalización

Fβ = (1 + β²)·(Precisión·Sensibilidad)/(β²·Precisión + Sensibilidad).[^1][^2]

## Notación

- Se escribe F_β; F_1 es el caso β = 1 y F_2 se usa cuando la sensibilidad importa más que la precisión.[^5]

## Casos de uso

En pruebas de detección de COVID-19, donde los falsos negativos favorecen la expansión del virus, conviene un F2 o un β mayor para priorizar la sensibilidad.[^1][^3][^4]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral

## Relacionados

- [[concepts/precision]]
- [[concepts/sensibilidad]]
- [[concepts/f1-score]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=8]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 39.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 40.
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 42.
[^5]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «sklearn.metrics.fbeta_score», https://scikit-learn.org/stable/modules/generated/sklearn.metrics.fbeta_score.html
