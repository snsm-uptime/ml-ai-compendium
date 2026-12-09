---
aliases: [accuracy]
courses: [probabilidad-estadistica]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [precision, f1-score]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Exactitud

> Proporción de predicciones correctas.

> [!abstract] Definición
> La exactitud mide la proporción de predicciones correctas sobre el total de predicciones realizadas por el modelo.[^1]

## Intuición

La exactitud engaña cuando las clases están desbalanceadas y no distingue entre tipos de error.[^3]

## Formalización

Exactitud = (TP + TN)/(TP + FP + TN + FN).[^1]

## Notación

- Los apuntes llaman 'Precisión' a esta métrica (accuracy), mientras que el notebook reserva 'precisión' para el valor predictivo positivo.[^1][^2]

## Casos de uso

Es adecuada cuando todas las clases tienen la misma importancia y están balanceadas en el conjunto de datos.[^1]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral

## Relacionados

- [[concepts/matriz-de-confusion]]
- [[concepts/precision]]
- [[concepts/f1-score]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/apuntes-probabilidad-y-estadistica.pdf#page=5]]
[^2]: [[sources/probabilidad-estadistica/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 32.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Google, Machine Learning Crash Course, «Classification: Accuracy, recall, precision, and related metrics», https://developers.google.com/machine-learning/crash-course/classification/accuracy
