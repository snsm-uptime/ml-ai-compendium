---
aliases: [area under the ROC curve (AUC)]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [curva-roc]
links: [umbral-de-decision, desbalance-de-clases]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Área bajo la curva

> Resume la curva ROC en un número entre 0 y 1.

> [!abstract] Definición
> El AUC resume toda la curva ROC en un único número, el área bajo ella.[^1][^2]

## Intuición

AUC = 1 es perfecto, 0.5 es azar y menos de 0.5 es peor que el azar, a menudo porque las clases están invertidas.[^2][^1]

## Formalización

AUC = ∫ TPR d(FPR), integrando la sensibilidad frente a la tasa de falsos positivos sobre todos los umbrales T, y equivale a P(X₁ > X₀).[^3]

Se estima sin sesgo con el estadístico de Wilcoxon–Mann–Whitney (proporción de pares positivo-negativo en que el positivo puntúa más); el índice de Gini es G₁ = 2·AUC − 1.[^3]

## Notación

- TPR(T) y FPR(T) son la sensibilidad y la tasa de falsos positivos con umbral T; X₁ es la puntuación de un caso positivo al azar y X₀ la de un negativo al azar.[^3]

## Casos de uso

No depende del umbral elegido ni del balance de clases, así que permite comparar modelos antes de decidir el umbral.[^1][^2]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: construye la curva ROC recorriendo umbrales de decisión a mano, compara el AUC de varios modelos y muestra que el AUC no fija el umbral.
- [[examples/auc_roc_con_regla_del_trapecio/auc_roc_con_regla_del_trapecio]]: curva ROC construida recorriendo umbrales y AUC integrado con la regla del trapecio, igual a roc_auc_score; con pocos umbrales el área queda por debajo

## Relacionados

- [[concepts/curva-roc]]
- [[concepts/umbral-de-decision]]
- [[concepts/desbalance-de-clases]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 71.
[^2]: [[sources/machine-learning/resumen-completo#Curva ROC y AUC]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Receiver operating characteristic», https://en.wikipedia.org/wiki/Receiver_operating_characteristic
