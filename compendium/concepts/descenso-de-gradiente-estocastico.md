---
aliases: [stochastic gradient descent (SGD)]
courses: [calculo-optimizacion]
tags: [optimizacion]
dependencies: [descenso-de-gradiente]
links: [descenso-de-gradiente-por-lotes, descenso-de-gradiente-por-minilotes]
created: 2026-12-09T19:00-06:00
updated: 2026-12-09T19:00-06:00
---

# Descenso de gradiente estocástico

> Descenso de gradiente con el gradiente de un solo ejemplo en cada paso.

> [!abstract] Definición
> El descenso de gradiente estocástico (SGD) actualiza los parámetros con el gradiente de un solo ejemplo en cada paso.[^1]

## Intuición

Cada paso es muy rápido pero el gradiente es ruidoso y la trayectoria oscila; ese ruido ayuda a escapar de mínimos locales poco profundos.[^1][^2]

## Formalización

Si la función objetivo es una media sobre ejemplos, L(θ) = (1/N) Σᵢ ℓᵢ(θ), no es necesario calcular siempre el gradiente exacto de L.[^1]

## Notación

- En la literatura de aprendizaje profundo, el descenso por minilotes se etiqueta a menudo simplemente como SGD.[^1]

## Casos de uso

El descenso estocástico se remonta al algoritmo de Robbins–Monro de los años cincuenta y está implementado, por ejemplo, en SGDClassifier y SGDRegressor de scikit-learn.[^3]

## Ejemplos

- [[examples/descenso_de_gradiente_por_lotes_estocastico_y_minilotes/descenso_de_gradiente_por_lotes_estocastico_y_minilotes]]: regresión lineal por mínimos cuadrados ajustada con descenso por lotes, estocástico y por minilotes: trayectorias sobre las curvas de nivel del MSE, pérdida por época y ruido final

## Relacionados

- [[concepts/descenso-de-gradiente]]
- [[concepts/descenso-de-gradiente-por-lotes]]
- [[concepts/descenso-de-gradiente-por-minilotes]]

## Historial

- 2026-12-09: creado desde `assets/nb1.ipynb`.

[^1]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 76.
[^2]: [[sources/calculo-optimizacion/assets/nb1.ipynb]], celda 79.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Stochastic gradient descent», https://en.wikipedia.org/wiki/Stochastic_gradient_descent
