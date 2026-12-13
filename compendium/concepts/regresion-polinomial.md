---
aliases: [polynomial regression]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [regresion-lineal]
links: [sobreajuste, infraajuste]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Regresión polinomial

> Regresión lineal sobre las potencias de $x$ hasta un grado $d$.

> [!abstract] Definición
> La regresión polinomial incluye las potencias $x, x^2, \dots, x^d$ como nuevas variables y aplica una regresión lineal sobre ese espacio expandido.[^1][^2][^3]

## Intuición

Sigue siendo lineal en los coeficientes $\beta$; lo que cambia son las variables.[^3]

Un grado demasiado bajo no captura la curvatura y uno demasiado alto persigue el ruido.[^4]

## Formalización

$\hat{y} = \beta_0 + \beta_1 x + \beta_2 x^2 + \dots + \beta_d x^d$, con $d$ el grado del polinomio.[^3]

## Notación

En scikit-learn se construye con `PolynomialFeatures` seguido de `LinearRegression`.[^5]

## Casos de uso

Se elige cuando la relación entre las variables no es lineal.[^6][^1][^7]

Conviene cuando los residuos de la regresión lineal muestran una curva suave; con grados altos o muchas variables el número de términos crece rápido y el modelo sobreajusta.[^3]

## Ejemplos

- [[examples/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje]]: polinomios de grado 1, 4 y 15 con R² de entrenamiento frente a validación cruzada, y curvas de aprendizaje que distinguen alto sesgo de alta varianza
- [[examples/seleccion_de_modelo_regresion_con_validacion_cruzada/seleccion_de_modelo_regresion_con_validacion_cruzada]]: lineal, Ridge, Lasso y polinomial de grado 2 comparadas con R² de test y validación cruzada de 5 pliegues, con variables colineales

## Relacionados

- [[concepts/regresion-lineal]]
- [[concepts/sobreajuste]]
- [[concepts/infraajuste]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/how-to-choose-your-regression-model.png`.
- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 41.
[^2]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 42.
[^3]: [[sources/machine-learning/resumen-completo#Regresión polinomial]]
[^4]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 47.
[^5]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 43.
[^6]: [[sources/machine-learning/assets/how-to-choose-your-regression-model.png]]
[^7]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 12.
