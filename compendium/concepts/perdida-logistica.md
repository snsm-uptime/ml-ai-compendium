---
aliases: [log-loss]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [regresion-logistica, entropia-cruzada]
links: [regresion-logistica, entropia-cruzada, funcion-de-coste, matriz-de-confusion, area-bajo-la-curva]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Pérdida logística

> Función de coste de la regresión logística: la entropía cruzada media entre etiquetas y probabilidades.

> [!abstract] Definición
> La log-loss es la función de coste de la regresión logística: la entropía cruzada media entre las etiquetas y las probabilidades estimadas.[^1]

## Intuición

La etiqueta actúa como interruptor: si $y = 1$ solo queda $-\log p$ y si $y = 0$ solo $-\log(1 - p)$; perdona las dudas y castiga con dureza los errores cometidos con mucha confianza.[^1]

## Formalización

$J(\beta) = -\frac{1}{m}\sum_i \left[ y_i \log p(x_i) + (1 - y_i)\log(1 - p(x_i)) \right]$, con log natural e $y_i \in \{0, 1\}$.[^1]

## Notación

- En $L_{\log}(y, p) = -(y \log p + (1 - y)\log(1 - p))$, $y \in \{0, 1\}$ es la etiqueta verdadera, $p = \Pr(y = 1)$ la probabilidad estimada y $\log$ el logaritmo natural.[^2]
- En scikit-learn es `sklearn.metrics.log_loss(y_true, y_proba)`; las probabilidades se recortan a $[\epsilon, 1 - \epsilon]$ para que el logaritmo sea finito, y `normalize=True` devuelve la media por muestra.[^2]

## Casos de uso

Un modelo que responde 0.5 a todo tiene pérdida $\ln 2 \approx 0.693$, la referencia a batir; no se lee como un porcentaje de aciertos, así que se acompaña de la matriz de confusión o la AUC.[^1]

## Ejemplos

- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2

## Relacionados

- [[concepts/area-bajo-la-curva]]
- [[concepts/entropia-cruzada]]
- [[concepts/funcion-de-coste]]
- [[concepts/matriz-de-confusion]]
- [[concepts/regresion-logistica]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/resumen-completo#Log-loss]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn, «sklearn.metrics.log_loss», https://scikit-learn.org/stable/modules/generated/sklearn.metrics.log_loss.html
