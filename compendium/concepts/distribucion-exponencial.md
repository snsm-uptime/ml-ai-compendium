---
aliases: [exponential distribution]
courses: [probabilidad-estadistica]
tags: [probabilidad]
dependencies: [distribucion-de-probabilidad, distribucion-de-poisson]
links: []
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Distribución exponencial

> Tiempo entre eventos sucesivos de un proceso de Poisson.

> [!abstract] Definición
> La distribución exponencial es una distribución continua que modela el tiempo entre eventos sucesivos de un proceso de Poisson.[^1][^2][^5]

## Intuición

Es la única distribución continua sin memoria: P(X > s + t | X > s) = P(X > t), así que el tiempo ya esperado no cambia lo que queda por esperar.[^2]

## Formalización

f(x) = λe^(−λx) si x ≥ 0 y 0 si x < 0; E[X] = 1/λ y Var[X] = 1/λ².[^3][^2]

Su función de distribución es F(x) = 1 − e^(−λx) y su mediana ln 2/λ es siempre menor que la media 1/λ.[^4]

## Notación

- λ es la tasa media de eventos por unidad de tiempo, inversa de la media (λ = 1/μ).[^3]

## Casos de uso

Se usa en teoría de colas y fiabilidad: tiempo entre llegadas de clientes, espera en una cola o tiempo entre llamadas.[^3][^2]

## Ejemplos

- [[examples/distribuciones_discretas_y_continuas/distribuciones_discretas_y_continuas]]: muestras de seis distribuciones frente a su PMF o PDF, sus medias y varianzas, y binomial ≈ Poisson
- [[examples/exponencial_falta_de_memoria/exponencial_falta_de_memoria]]: tiempos entre llegadas de un proceso de Poisson y la falta de memoria de la exponencial

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/distribucion-de-poisson]]

## Historial

- 2026-12-08: creado desde `apuntes-probabilidad-y-estadistica.pdf`.
- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=13]]
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 63.
[^3]: [[sources/probabilidad-estadistica/assets/apuntes-probabilidad-y-estadistica.pdf#page=14]]
[^4]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 66.
[^5]: Referencia oficial: DeGroot, M. H. y Schervish, M. J. (2012). Probability and Statistics. Pearson Education. Capítulo no indicado.
