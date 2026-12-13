---
aliases: [uniform distribution]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: [distribucion-de-probabilidad]
links: [entropia]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Distribución uniforme

> Distribución que da la misma probabilidad a todos los valores de un intervalo.

> [!abstract] Definición
> La distribución uniforme asigna la misma probabilidad a todos los valores posibles de una variable aleatoria dentro de un intervalo; tiene una versión continua y otra discreta.[^1][^6]

## Intuición

Es útil cuando no hay información previa que sugiera preferencia por ciertos valores dentro de un rango.[^2]

## Formalización

Continua en [a, b]: f(x) = 1/(b − a) si a ≤ x ≤ b y 0 en otro caso; E[X] = (a + b)/2 y Var[X] = (b − a)²/12.[^1][^2][^3]

Discreta sobre los enteros de a a b: cada valor tiene probabilidad 1/(b − a + 1); E[X] = (a + b)/2 y Var[X] = [(b − a + 1)² − 1]/12.[^2][^4]

## Notación

- La uniforme continua se parametriza con los extremos a y b del intervalo; la uniforme estándar en (0, 1) equivale a Beta(1, 1).[^5]

## Casos de uso

Modela un número aleatorio en [0, 1], un tiempo de espera entre dos límites, el lanzamiento de un dado justo o la extracción de una carta de una baraja.[^1][^2][^3][^4]

## Ejemplos

- [[examples/distribuciones_discretas_y_continuas/distribuciones_discretas_y_continuas]]: muestras de seis distribuciones frente a su PMF o PDF, sus medias y varianzas, y binomial ≈ Poisson

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/entropia]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=12]]
[^2]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=13]]
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 59.
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 61.
[^5]: ⚠️ Fuente externa (no provista por el dueño): MathWorks, Statistics and Machine Learning Toolbox, «Uniform Distribution (Continuous)», https://www.mathworks.com/help/stats/uniform-distribution-continuous.html
[^6]: Referencia oficial: DeGroot, M. H. y Schervish, M. J. (2012). Probability and Statistics. Pearson Education. Capítulo no indicado.
