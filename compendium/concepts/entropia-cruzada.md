---
aliases: [cross-entropy]
courses: [probabilidad-estadistica, machine-learning]
tags: [teoria-de-la-informacion]
dependencies: [entropia]
links: [regresion-logistica, perdida-logistica]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Entropía cruzada

> Diferencia entre una distribución real y una predicha.

> [!abstract] Definición
> La entropía cruzada cuantifica la diferencia entre dos distribuciones de probabilidad, normalmente la real y la predicha por un modelo.[^1]

## Intuición

Es mayor cuanto más difieren las dos distribuciones.[^1]

La pérdida perdona las dudas y castiga con dureza los errores cometidos con mucha confianza: predecir 0,01 para un caso positivo cuesta 4,61.[^6]

Un modelo que responde 0,5 a todo tiene una log-loss de ln 2 ≈ 0,693.[^7]

## Formalización

H(P, Q) = −Σᵢ P(cᵢ) log₂ Q(cᵢ), donde P es la probabilidad real y Q la predicha.[^1]

Para clasificación binaria, la log-loss es −(1/N) Σ[yᵢ log ŷᵢ + (1 − yᵢ) log(1 − ŷᵢ)].[^4][^5]

## Notación

- En aprendizaje automático también se llama log loss o pérdida de entropía cruzada; no es simétrica, así que el orden de P y Q importa.[^3]

| Símbolo | probabilidad-estadistica | machine-learning |
|---|---|---|
| Distribución real | P(cᵢ) | yᵢ |
| Distribución predicha | Q(cᵢ) | ŷᵢ, p(xᵢ) |
| Logaritmo | log₂ | log (natural) |

## Casos de uso

Minimizarla es un objetivo común al entrenar modelos de clasificación, porque acerca las predicciones a la distribución real de los datos.[^1][^2]

La log-loss de la regresión logística es la entropía cruzada media entre las etiquetas y las probabilidades estimadas.[^8][^9][^10]

## Ejemplos

- [[examples/entropia_y_entropia_cruzada/entropia_y_entropia_cruzada]]: entropía binaria y de distribuciones concentradas, y entropía cruzada frente a predicciones
- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2

## Relacionados

- [[concepts/entropia]]
- [[concepts/regresion-logistica]]
- [[concepts/perdida-logistica]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: actualizado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: actualizado desde `resumen-completo.md`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `assets/400-Modelos-de-Machine-Learning.pdf`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=15]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 17.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Cross-entropy», https://en.wikipedia.org/wiki/Cross-entropy
[^4]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^5]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 15.
[^6]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 17.
[^7]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 19.
[^8]: [[sources/machine-learning/resumen-completo#Log-loss]]
[^9]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 63.
[^10]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=2]]
