---
aliases: [RBF kernel]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [truco-del-kernel]
links: [maquina-de-soporte-vectorial, vector-de-soporte, margen-blando, sobreajuste, infraajuste, validacion-cruzada]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Kernel RBF

> Kernel cuya similitud decae con la distancia, a la escala que fija γ.

> [!abstract] Definición
> En el kernel RBF la similitud entre dos puntos decae con la distancia que los separa, así que mide el parecido de forma local; es el kernel por defecto de sklearn.[^1]

## Intuición

Un $\gamma$ pequeño hace que cada vector de soporte influya lejos y da un modelo suave que tiende a infraajustar; un $\gamma$ grande limita su influencia a un entorno próximo y tiende a sobreajustar.[^2][^3]

## Formalización

$K(x, x') = \exp\left(-\|x - x'\|^2 / (2\sigma^2)\right)$, que también se escribe $\exp(-\gamma\|x - x'\|^2)$ con $\gamma = 1/(2\sigma^2)$.[^4]

Su valor está entre 0 (distancia infinita) y 1 ($x = x'$), y su espacio de características implícito tiene dimensión infinita.[^4]

## Notación

- $\|x - x'\|^2$ es la distancia euclídea al cuadrado entre los vectores $x$ y $x'$, $\sigma$ es un parámetro libre de escala y $\gamma$ su forma equivalente.[^4]
- También se llama kernel exponencial cuadrático; en scikit-learn el parámetro de escala del RBF para procesos gaussianos es `length_scale`.[^5]

## Casos de uso

C y $\gamma$ interactúan fuertemente y se afinan conjuntamente con `GridSearchCV` u otra búsqueda de hiperparámetros.[^3][^6]

## Ejemplos

- [[examples/svm_margen_kernels_c_gamma/svm_margen_kernels_c_gamma]]: SVM lineal en 2D con margen 2/‖w‖ y vectores de soporte, efecto de C en el margen blando, y kernels lineal, polinómico y RBF con barrido de C y γ.

## Relacionados

- [[concepts/truco-del-kernel]]
- [[concepts/maquina-de-soporte-vectorial]]
- [[concepts/vector-de-soporte]]
- [[concepts/margen-blando]]
- [[concepts/sobreajuste]]
- [[concepts/infraajuste]]
- [[concepts/validacion-cruzada]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 69.
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 76.
[^3]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 78.
[^4]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Radial basis function kernel», https://en.wikipedia.org/wiki/Radial_basis_function_kernel
[^5]: ⚠️ Fuente externa (no provista por el dueño): scikit-learn developers, «sklearn.gaussian_process.kernels.RBF», https://scikit-learn.org/stable/modules/generated/sklearn.gaussian_process.kernels.RBF.html
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 79.
