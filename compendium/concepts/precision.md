---
aliases: [precision]
courses: [probabilidad-estadistica]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [sensibilidad, f1-score]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Precisión

> Proporción de positivos predichos que son positivos reales.

> [!abstract] Definición
> La precisión, o valor predictivo positivo, mide qué proporción de los positivos predichos son realmente positivos.[^1][^2]

## Intuición

La precisión mide la exactitud de las predicciones positivas y la sensibilidad su completitud; mejorar una suele empeorar la otra.[^4]

## Formalización

Precisión = VP/(VP + FP).[^1][^2]

## Notación

## Casos de uso

Es útil para evaluar la calidad de las predicciones positivas, y conviene priorizarla cuando los falsos positivos son costosos, como en filtros antispam.[^1][^3]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral

## Relacionados

- [[concepts/matriz-de-confusion]]
- [[concepts/sensibilidad]]
- [[concepts/f1-score]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=6]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 32.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 39.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Precision and recall», https://en.wikipedia.org/wiki/Precision_and_recall
