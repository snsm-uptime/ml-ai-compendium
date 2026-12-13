---
aliases: [goodness-of-fit test]
courses: [probabilidad-estadistica]
tags: [estadistica]
dependencies: [prueba-de-hipotesis, distribucion-de-probabilidad]
links: [grafico-q-q, distribucion-normal]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T19:26-06:00
---

# Prueba de bondad de ajuste

> Contraste de si una muestra sigue una distribución teórica.

> [!abstract] Definición
> Una prueba de bondad de ajuste valida si los datos de una muestra siguen una distribución teórica concreta.[^1]

## Intuición

Suele combinarse un test numérico para cuantificar el ajuste con un gráfico Q-Q para diagnosticar dónde falla.[^1]

## Formalización

Contrasta H₀: X ∼ F frente a H₁: X ≁ F.[^1]

Los métodos numéricos más usados son Kolmogorov-Smirnov (distancia máxima sup_x |F_n(x) − F(x)|), Anderson-Darling (versión ponderada, más sensible a las colas) y Shapiro-Wilk (específico de normalidad).[^1]

## Notación

## Casos de uso

Importa porque muchos métodos asumen una distribución: la prueba t asume normalidad, los modelos lineales residuos normales y los procesos de llegadas Poisson.[^1]

## Ejemplos

- [[examples/bondad_de_ajuste_alturas/bondad_de_ajuste_alturas]]: pruebas KS, Anderson-Darling y Shapiro-Wilk y gráficos Q-Q sobre alturas

## Relacionados

- [[concepts/prueba-de-hipotesis]]
- [[concepts/distribucion-de-probabilidad]]
- [[concepts/grafico-q-q]]
- [[concepts/distribucion-normal]]

## Historial

- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 67.
