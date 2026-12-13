---
aliases: [false positive rate (FPR)]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [matriz-de-confusion]
links: [matriz-de-confusion, especificidad, sensibilidad, curva-roc, area-bajo-la-curva]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Tasa de falsos positivos

> Fracción de los negativos reales que el clasificador marca por error como positivos.

> [!abstract] Definición
> La tasa de falsos positivos es la fracción de negativos reales que el modelo marca por error como positivos.[^1]

## Intuición

Es la probabilidad de falsa alarma: la probabilidad de que un caso negativo se marque por error como positivo; equivale a 1 − especificidad.[^2]

## Formalización

$FPR = \dfrac{FP}{FP + VN}$.[^1]

## Notación

- $FP$ = falsos positivos, $TN$ = verdaderos negativos y $N = FP + TN$ = negativos reales, de modo que $FPR = FP/N$; también se llama fall-out o tasa de falsa alarma.[^3]

## Casos de uso

- La curva ROC representa la tasa de verdaderos positivos frente a la FPR para cada umbral y se usa para comparar clasificadores o pruebas diagnósticas.[^2]
- Se usa sobre todo para evaluar pruebas médicas y dispositivos de diagnóstico, por ejemplo una FPR del 1 %.[^3]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: construye la curva ROC recorriendo umbrales de decisión a mano, compara el AUC de varios modelos y muestra que el AUC no fija el umbral.

## Relacionados

- [[concepts/area-bajo-la-curva]]
- [[concepts/curva-roc]]
- [[concepts/especificidad]]
- [[concepts/matriz-de-confusion]]
- [[concepts/sensibilidad]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Curva ROC y AUC]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Receiver operating characteristic», https://en.wikipedia.org/wiki/Receiver_operating_characteristic
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «False positive rate», https://en.wikipedia.org/wiki/False_positive_rate
