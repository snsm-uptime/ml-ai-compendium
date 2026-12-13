---
aliases: [recall]
courses: [probabilidad-estadistica, machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [precision, especificidad, f1-score, curva-roc]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Sensibilidad

> Proporción de positivos reales que el modelo detecta.

> [!abstract] Definición
> La sensibilidad (recall o tasa de verdaderos positivos) mide qué proporción de los positivos reales detecta el modelo.[^1][^2]

## Intuición

Un modelo ajustado para una sensibilidad alta puede marcar demasiados falsos positivos y bajar la precisión.[^5]

## Formalización

Sensibilidad = VP/(VP + FN).[^3][^2]

La tasa de verdaderos positivos es TPR = VP/(VP + FN).[^6]

## Notación

| Símbolo | probabilidad-estadistica | machine-learning |
|---|---|---|
| Sensibilidad | Sensibilidad | TPR |

- En la curva ROC la sensibilidad se escribe TPR, tasa de verdaderos positivos.[^7]

## Casos de uso

Es útil cuando es importante detectar todos los positivos, como en la detección de enfermedades, donde los falsos negativos son críticos.[^1][^4]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral

## Relacionados

- [[concepts/matriz-de-confusion]]
- [[concepts/precision]]
- [[concepts/especificidad]]
- [[concepts/f1-score]]
- [[concepts/curva-roc]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `resumen-completo.md`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=5]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 33.
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=6]]
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 39.
[^5]: ⚠️ Fuente externa (no provista por el dueño): Google, Machine Learning Crash Course, «Classification: Accuracy, recall, precision, and related metrics», https://developers.google.com/machine-learning/crash-course/classification/accuracy
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 71.
[^7]: [[sources/machine-learning/resumen-completo#Curva ROC y AUC]]
