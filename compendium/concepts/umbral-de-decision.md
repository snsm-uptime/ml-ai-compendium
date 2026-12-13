---
aliases: [decision threshold]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [regresion-logistica]
links: [precision, sensibilidad, curva-roc, frontera-de-decision, validacion-cruzada]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Umbral de decisión

> Valor τ a partir del cual una probabilidad predicha se convierte en la clase positiva.

> [!abstract] Definición
> El umbral τ convierte una probabilidad en clase: positivo si p(x) ≥ τ, negativo si no; scikit-learn usa τ = 0.5 por defecto.[^1][^2][^3]

## Intuición

Un τ alto sube la precisión y baja la sensibilidad; un τ bajo hace lo contrario.[^2][^1]

## Formalización

En scikit-learn, para clasificación binaria se predice la clase positiva si $P(y \mid X) > 0.5$ (con `predict_proba`) o si la puntuación de `decision_function` es mayor que 0.[^4]

`TunedThresholdClassifierCV` elige tras el entrenamiento el umbral que maximiza una métrica (por defecto la exactitud balanceada) con validación cruzada estratificada de 5 particiones; `FixedThresholdClassifier` lo fija a mano.[^4]

## Notación

- $P(y \mid X)$ es la probabilidad condicional estimada de la clase; ajustar el umbral cambia solo las etiquetas predichas, no las salidas de `predict_proba` ni las curvas ROC y precisión-sensibilidad.[^4]

## Casos de uso

Se elige con criterios de negocio según el coste de cada error: bajo cuando un falso negativo es grave (cribado de cáncer), alto cuando lo es un falso positivo (filtro antispam).[^1][^2]

## Ejemplos

- [[examples/metricas_clasificacion_regresion_logistica/metricas_clasificacion_regresion_logistica]]: construye la curva ROC recorriendo umbrales de decisión a mano, compara el AUC de varios modelos y muestra que el AUC no fija el umbral.

## Relacionados

- [[concepts/regresion-logistica]]
- [[concepts/precision]]
- [[concepts/sensibilidad]]
- [[concepts/curva-roc]]
- [[concepts/frontera-de-decision]]
- [[concepts/validacion-cruzada]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.

[^1]: [[sources/machine-learning/resumen-completo#Umbral de decisión]]
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 70.
[^3]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 49.
[^4]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn, «Tuning the decision threshold for class prediction», https://scikit-learn.org/stable/modules/classification_threshold.html
