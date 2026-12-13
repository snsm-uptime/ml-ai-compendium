---
aliases: [negative predictive value]
courses: [probabilidad-estadistica]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [precision, especificidad]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Valor predictivo negativo

> Proporción de negativos predichos que son negativos reales.

> [!abstract] Definición
> El valor predictivo negativo es la probabilidad de que un resultado negativo sea correcto: VN / (VN + FN).[^3]

## Intuición

El valor predictivo negativo cambia con la prevalencia en sentido opuesto al valor predictivo positivo.[^3]

## Formalización

VPN = VN/(VN + FN).[^1][^2]

## Notación

## Casos de uso

Es una de las cuatro métricas básicas de las pruebas diagnósticas, junto con la sensibilidad, la especificidad y el valor predictivo positivo.[^3]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral

## Relacionados

- [[concepts/matriz-de-confusion]]
- [[concepts/precision]]
- [[concepts/especificidad]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=6]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 35.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Radiopaedia, «Negative predictive value», https://radiopaedia.org/articles/negative-predictive-value
