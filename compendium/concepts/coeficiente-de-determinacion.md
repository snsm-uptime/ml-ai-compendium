---
aliases: [coefficient of determination]
courses: [probabilidad-estadistica]
tags: [evaluacion-de-modelos]
dependencies: []
links: [correlacion]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Coeficiente de determinación

> Métrica R² que compara los errores de un modelo de regresión con la variación de los datos.

> [!abstract] Definición
> El coeficiente de determinación R² es una métrica habitual para cuantificar la precisión de un modelo de regresión.[^1]

## Intuición

R² es la proporción de la variación de la variable dependiente que explica el modelo de regresión.[^3]

## Formalización

R² = 1 − Σᵢ(yᵢ − ŷᵢ)² / Σᵢ(yᵢ − ȳ)², donde yᵢ es el valor observado, ŷᵢ el predicho, ȳ la media de los observados y n el número de observaciones.[^2][^1]

## Notación

- Los apuntes lo llaman 'error cuadrático medio R²', pero la fórmula que dan es la del coeficiente de determinación.[^2]

## Casos de uso

Se usa para validar la precisión de los resultados de un modelo comparándolos con las predicciones.[^2]

## Ejemplos

## Relacionados

- [[concepts/correlacion]]

## Historial

- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.

[^1]: [[sources/probabilidad-estadistica/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 5.
[^2]: [[sources/probabilidad-estadistica/apuntes-probabilidad-y-estadistica.pdf#page=3]]
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Coefficient of determination», https://en.wikipedia.org/wiki/Coefficient_of_determination
