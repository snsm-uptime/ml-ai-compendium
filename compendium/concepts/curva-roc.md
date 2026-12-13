---
aliases: [ROC curve]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [umbral-de-decision, sensibilidad, tasa-de-falsos-positivos]
links: [area-bajo-la-curva, matriz-de-confusion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Curva ROC

> Sensibilidad frente a tasa de falsos positivos para cada umbral posible.

> [!abstract] Definición
> La curva ROC dibuja, para cada umbral posible, la sensibilidad (TPR) frente a la tasa de falsos positivos (FPR).[^1][^2]

## Intuición

Un umbral muy alto deja el punto en (0, 0) y uno muy bajo en (1, 1); el modelo ideal pasa por (0, 1) y la diagonal es un clasificador al azar.[^1][^2]

## Formalización

TPR = VP/(VP + FN) y FPR = FP/(FP + VN); cada umbral da un punto (FPR, TPR).[^1][^2]

## Notación

- scikit-learn la calcula con `roc_curve` a partir de las probabilidades de la clase positiva.[^3]

## Casos de uso

Sirve para comparar modelos de forma global antes de decidir el umbral de operación, pero no para fijarlo.[^1]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: construye la curva ROC recorriendo umbrales de decisión a mano, compara el AUC de varios modelos y muestra que el AUC no fija el umbral.
- [[examples/auc_roc_con_regla_del_trapecio/auc_roc_con_regla_del_trapecio]]: curva ROC construida recorriendo umbrales y AUC integrado con la regla del trapecio, igual a roc_auc_score; con pocos umbrales el área queda por debajo

## Relacionados

- [[concepts/umbral-de-decision]]
- [[concepts/sensibilidad]]
- [[concepts/tasa-de-falsos-positivos]]
- [[concepts/area-bajo-la-curva]]
- [[concepts/matriz-de-confusion]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/resumen-completo#Curva ROC y AUC]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 71.
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 72.
