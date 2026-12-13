---
aliases: [Q-Q plot]
courses: [probabilidad-estadistica, machine-learning]
tags: [estadistica]
dependencies: [distribucion-de-probabilidad]
links: [prueba-de-bondad-de-ajuste, distribucion-normal]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Gráfico Q-Q

> Gráfico que compara los cuantiles de los datos con los de una distribución teórica.

> [!abstract] Definición
> El gráfico Q-Q (cuantil-cuantil) compara los cuantiles de los datos con los de una distribución teórica y es el método gráfico más habitual de bondad de ajuste.[^1]

## Intuición

Las desviaciones sistemáticas de la diagonal indican el tipo de discrepancia: asimetría, colas más pesadas o ligeras, o valores atípicos.[^1]

## Formalización

Con las observaciones ordenadas x₍₁₎ ≤ … ≤ x₍ₙ₎ y posiciones pᵢ = (i − 0,5)/n, los puntos (F⁻¹(pᵢ), x₍ᵢ₎) caen sobre la diagonal si los datos siguen la distribución teórica.[^1]

## Notación

- Q–Q abrevia cuantil–cuantil; si las dos distribuciones coinciden, los puntos caen sobre la recta y = x.[^4]

## Casos de uso

Se usa para comprobar si un conjunto de alturas sigue una distribución normal.[^2][^3]

Se usa para comprobar si los residuos de una regresión lineal son aproximadamente normales: cuanto más se alinean con la diagonal, mejor cumplen la hipótesis.[^5]

## Ejemplos

- [[examples/bondad_de_ajuste_alturas/bondad_de_ajuste_alturas]]: pruebas KS, Anderson-Darling y Shapiro-Wilk y gráficos Q-Q sobre alturas
- [[examples/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente/regresion_lineal_ecuacion_normal_y_descenso_de_gradiente]]: ecuación normal, descenso de gradiente sobre el MSE y LinearRegression dan la misma recta; coste por iteración según la tasa de aprendizaje y residuos con gráfico Q-Q

## Relacionados

- [[concepts/distribucion-de-probabilidad]]
- [[concepts/prueba-de-bondad-de-ajuste]]
- [[concepts/distribucion-normal]]

## Historial

- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: creado desde `solved-notebook/heights_data.csv`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 67.
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 68.
[^3]: [[sources/probabilidad-estadistica/assets/solved-notebook/heights_data.csv]], línea 1.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Q–Q plot», https://en.wikipedia.org/wiki/Q%E2%80%93Q_plot
[^5]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 13.
