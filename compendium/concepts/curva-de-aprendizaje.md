---
aliases: [learning curve]
courses: [machine-learning]
tags: [evaluacion-de-modelos]
dependencies: [validacion-cruzada]
links: [infraajuste, sobreajuste]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Curva de aprendizaje

> Rendimiento en entrenamiento y validación según el tamaño del conjunto de entrenamiento.

> [!abstract] Definición
> Las curvas de aprendizaje representan el rendimiento del modelo en entrenamiento y en validación a medida que aumenta el tamaño del conjunto de entrenamiento.[^1][^2]

## Intuición

- Alto sesgo: ambas curvas convergen pronto a un valor bajo.[^1][^3][^2]
- Alta varianza: la de entrenamiento es alta y la de validación queda por debajo con una brecha grande.[^1][^3][^2]
- Buen ajuste: ambas convergen a un valor alto con poca brecha.[^1][^3][^2]

## Formalización

Para tamaños m₁ < … < m_T se entrena con los primeros m_t ejemplos y se calculan score_train(m_t) y score_val(m_t) sobre un conjunto de validación fijo.[^1][^2]

## Notación

- scikit-learn las construye con `learning_curve` usando validación cruzada.[^1]

## Casos de uso

Sirve para decidir dónde invertir el esfuerzo (más datos solo ayudan con varianza alta); en scikit-learn, `learning_curve`. No sirve con muy pocos datos.[^2][^1]

## Ejemplos

- [[examples/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje/sobreajuste_grado_polinomial_y_curvas_de_aprendizaje]]: polinomios de grado 1, 4 y 15 con R² de entrenamiento frente a validación cruzada, y curvas de aprendizaje que distinguen alto sesgo de alta varianza

## Relacionados

- [[concepts/validacion-cruzada]]
- [[concepts/infraajuste]]
- [[concepts/sobreajuste]]

## Historial

- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.

[^1]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 49.
[^2]: [[sources/machine-learning/resumen-completo#Curvas de aprendizaje]]
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 51.
