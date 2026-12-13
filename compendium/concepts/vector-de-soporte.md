---
aliases: [support vector]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [maquina-de-soporte-vectorial]
links: [margen-blando, kernel-rbf, truco-del-kernel, frontera-de-decision]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Vector de soporte

> Punto de entrenamiento que delimita el margen de una SVM.

> [!abstract] Definición
> Los vectores de soporte son los puntos que delimitan el margen de una SVM.[^1]

## Intuición

Con C alto el número de vectores de soporte suele bajar porque solo los puntos más cercanos a la frontera resultan relevantes.[^2]

## Formalización

La SVM de margen duro minimiza $\|w\|^2$ sujeto a $y_i(w^\top x_i - b) \ge 1$; los vectores de soporte son los puntos con $y_i(w^\top x_i - b) = 1$, sobre el borde del margen.[^3]

El vector de pesos se escribe $w = \sum_i c_i y_i x_i$, con $c_i = 0$ fuera del margen, así que $w$ es combinación lineal solo de los vectores de soporte.[^3]

## Notación

- En sklearn se obtienen con el atributo `support_vectors_` (e índices en `support_`).[^4][^5]

## Casos de uso

Las SVM se aplican a categorización de texto, clasificación de imágenes, reconocimiento de caracteres manuscritos y clasificación de proteínas en bioinformática.[^3]

## Ejemplos

- [[examples/svm_margen_kernels_c_gamma/svm_margen_kernels_c_gamma]]: SVM lineal en 2D con margen 2/‖w‖ y vectores de soporte, efecto de C en el margen blando, y kernels lineal, polinómico y RBF con barrido de C y γ.

## Relacionados

- [[concepts/maquina-de-soporte-vectorial]]
- [[concepts/margen-blando]]
- [[concepts/kernel-rbf]]
- [[concepts/truco-del-kernel]]
- [[concepts/frontera-de-decision]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 62.
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 75.
[^3]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Support vector machine», https://en.wikipedia.org/wiki/Support_vector_machine
[^4]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 66.
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 74.
