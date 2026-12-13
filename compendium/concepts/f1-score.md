---
aliases: [F1 score]
courses: [probabilidad-estadistica, machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [precision, sensibilidad]
links: [f-beta-score, exactitud, umbral-de-decision]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# F1-Score

> Media armónica de la precisión y la sensibilidad.

> [!abstract] Definición
> El F1-Score es la media armónica de la precisión y la sensibilidad.[^1][^2]

## Intuición

La media armónica tira del resultado hacia el valor más pequeño: un modelo con precisión 1 y sensibilidad 0 tendría media aritmética 0,5 pero F1 0, así que solo hay F1 alto si ambas métricas son altas.[^2]

## Formalización

F1 = 2·(Precisión·Sensibilidad)/(Precisión + Sensibilidad); su rango va de 0 a 1 (0 a 100 %) y cuanto más alto, mejor el modelo.[^1][^2]

Con P la precisión y R la sensibilidad, F1 = 2·P·R / (P + R).[^5][^6]

En multiclase, el Macro F1 calcula el F1 de cada clase con one-vs-all y los promedia: Macro F1 = Σᵢ F1ᵢ / n.[^3]

El Micro F1 usa los TP, FP y FN netos: Micro F1 = TP_net / (TP_net + ½(FP_net + FN_net)).[^3]

El F1 ponderado por muestras pondera cada F1ᵢ por la proporción de muestras de la clase i: Weighted F1 = Σᵢ wᵢ·F1ᵢ.[^4]

## Notación

## Casos de uso

Es útil cuando se busca un compromiso entre precisión y sensibilidad y se necesita penalizar fuertemente que cualquiera de las dos sea baja.[^1][^2]

El Macro F1 solo es adecuado con clases balanceadas e igual de importantes; con clases desbalanceadas se prefieren el Micro F1 o el F1 ponderado.[^3][^4]

Sirve para encontrar el umbral de decisión que equilibra precisión y sensibilidad, solo si ese equilibrio es lo que se busca.[^6]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: matriz de confusión y métricas de una regresión logística, Fβ y el efecto del umbral
- [[examples/f1_multiclase_macro_micro_ponderado/f1_multiclase_macro_micro_ponderado]]: Macro, Micro y F1 ponderado a mano desde una matriz multiclase desbalanceada

## Relacionados

- [[concepts/precision]]
- [[concepts/sensibilidad]]
- [[concepts/f-beta-score]]
- [[concepts/exactitud]]
- [[concepts/umbral-de-decision]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=6]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 36.
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=7]]
[^4]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=8]]
[^5]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^6]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 70.
