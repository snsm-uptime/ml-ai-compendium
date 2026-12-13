---
aliases: [correlation]
courses: [probabilidad-estadistica, machine-learning]
tags: [estadistica]
dependencies: [covarianza, desviacion-estandar]
links: [coeficiente-de-determinacion, matriz-de-correlacion, multicolinealidad]
created: 2026-12-08T19:26-06:00
updated: 2026-12-08T21:13-06:00
---

# Correlación

> Covarianza normalizada al intervalo [−1, 1].

> [!abstract] Definición
> La correlación es una covarianza normalizada al intervalo [−1, 1], más fácil de interpretar porque no depende de las unidades de las variables.[^1][^2] Evalúa la relación lineal entre dos variables; en Machine Learning se calcula normalmente con el coeficiente de Pearson $r$, que mide su fuerza y dirección.[^3]

## Intuición

Una correlación positiva indica que valores altos de una variable van con valores altos de la otra; una negativa indica lo contrario.[^4]

La covarianza tiene un signo interpretable, pero su magnitud depende de la escala; normalizarla por las desviaciones estándar da el coeficiente de Pearson.[^5]

$r = 1$ indica una relación lineal positiva perfecta, $r = -1$ una negativa perfecta y $r = 0$ ausencia de relación lineal, aunque puede haber una relación no lineal.[^3][^5][^6]

## Formalización

El coeficiente de correlación de Pearson toma valores entre −1 y +1 y solo detecta relaciones lineales.[^4]

$r = \dfrac{\sum_i (x_i - \bar{x})(y_i - \bar{y})}{\sqrt{\sum_i (x_i - \bar{x})^2}\,\sqrt{\sum_i (y_i - \bar{y})^2}}$; el denominador es el producto de las desviaciones estándar.[^3][^5][^7]

De forma equivalente, $\mathrm{Corr}(X, Y) = \mathrm{Cov}(X, Y) / (\mathrm{Std}(X)\cdot\mathrm{Std}(Y))$.[^8]

## Notación

## Casos de uso

Al analizar datos con la correlación hay que recordar que muestra asociación y no establece que una variable cause la otra.[^4]

Un mapa de calor de la matriz de correlaciones (`sns.heatmap(df.corr())`) muestra qué variables están correlacionadas entre sí y con el objetivo.[^9][^10]

En machine learning se usa la matriz de correlación para el análisis exploratorio, para seleccionar variables quitando una de dos muy correlacionadas y para detectar multicolinealidad.[^7][^3][^11]

No sirve para relaciones curvas (para ellas se usan correlaciones de rangos como Spearman o Kendall), es sensible a valores atípicos y no permite concluir causalidad.[^7][^5]

## Ejemplos

- [[examples/estadisticos_descriptivos_dos_variables/estadisticos_descriptivos_dos_variables]]: media, varianza, desviación estándar, covarianza y correlación de dos variables sintéticas, y estandarización con el Z-Score
- [[examples/covarianza_relaciones_no_lineales/covarianza_relaciones_no_lineales]]: covarianza positiva, nula y negativa, una relación circular con covarianza casi nula y el efecto de las unidades
- [[examples/regresion_multivariable_y_matriz_de_correlacion/regresion_multivariable_y_matriz_de_correlacion]]: mapa de calor de correlaciones, regresión con varias variables, coeficientes en bruto frente a estandarizados y residuos heterocedásticos

## Relacionados

- [[concepts/covarianza]]
- [[concepts/desviacion-estandar]]
- [[concepts/coeficiente-de-determinacion]]
- [[concepts/matriz-de-correlacion]]
- [[concepts/multicolinealidad]]

## Historial

- 2026-12-08: creado desde `solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb`.
- 2026-12-08: actualizado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: actualizado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: actualizado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-08: actualizado desde `resumen-completo.md`.
- 2026-12-08: actualizado desde `assets/nb3/450-solucion.ipynb`.
- 2026-12-08: actualizado desde `assets/act4/act4 enunciado.pdf`.

[^1]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 10.
[^2]: [[sources/probabilidad-estadistica/assets/solved-notebook/310-s-Probabilidad-y-Estadistica-en-IA.ipynb]], celda 12.
[^3]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=3]]
[^4]: ⚠️ Fuente externa (no provista por el dueño): JMP, Statistics Knowledge Portal, «What is correlation?», https://www.jmp.com/en/statistics-knowledge-portal/what-is-correlation
[^5]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 17.
[^6]: [[sources/machine-learning/resumen-completo#Preguntas de validación]]
[^7]: [[sources/machine-learning/resumen-completo#Correlación de Pearson]]
[^8]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^9]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 8.
[^10]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 9.
[^11]: [[sources/machine-learning/assets/act4/act4 enunciado.pdf#page=2]]
