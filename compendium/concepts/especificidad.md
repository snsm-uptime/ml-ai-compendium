---
aliases: [specificity]
courses: [probabilidad-estadistica]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [sensibilidad, valor-predictivo-negativo]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Especificidad

> Proporción de negativos reales que el modelo reconoce como negativos.

> [!abstract] Definición
> La especificidad es la tasa de verdaderos negativos: la proporción de verdaderos negativos respecto a todos los casos negativos reales.[^1][^2]

## Intuición

Al mover el punto de corte, la sensibilidad y la especificidad suelen cambiar en sentidos opuestos.[^3]

## Formalización

Especificidad = VN/(VN + FP).[^1][^2]

## Notación

- Los apuntes la presentan como 'False Negative Rate', pero la fórmula que dan es la de la tasa de verdaderos negativos (specificity).[^1]

## Casos de uso

En medicina se describen las pruebas diagnósticas con sensibilidad y especificidad, que no dependen de la prevalencia de la enfermedad.[^3]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral

## Relacionados

- [[concepts/matriz-de-confusion]]
- [[concepts/sensibilidad]]
- [[concepts/valor-predictivo-negativo]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=6]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 34.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Sensitivity and specificity», https://en.wikipedia.org/wiki/Sensitivity_and_specificity
