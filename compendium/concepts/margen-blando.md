---
aliases: [soft margin]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [maquina-de-soporte-vectorial]
links: [vector-de-soporte, kernel-rbf, regularizacion, sobreajuste]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Margen blando

> Margen de una SVM que tolera puntos del lado equivocado, con C fijando su penalización.

> [!abstract] Definición
> El parámetro C de una SVM controla cuánto se penaliza tener puntos del lado equivocado del margen (márgenes duros frente a blandos).[^1]

## Intuición

Un C alto tolera pocos errores y da un margen estrecho con riesgo de sobreajuste; un C bajo tolera más errores con un margen ancho y mejor generalización.[^1][^2]

## Formalización

Con variables de holgura $s_l$: minimizar $\frac{1}{n}\sum_l s_l + \alpha\|a\|^2$ sujeto a $y_l(a^\top x_l + b) \ge 1 - s_l$ y $s_l \ge 0$; equivale a minimizar la pérdida hinge media $\max\{0, 1 - y_l(a^\top x_l + b)\}$ más $\alpha\|a\|^2$.[^3]

## Notación

- $a$ es el vector normal del hiperplano, $b$ el sesgo, $s_l \ge 0$ la holgura que mide cuánto viola el margen la muestra $l$, $x_l$ e $y_l \in \{-1, 1\}$ la entrada y la etiqueta, $n$ el número de muestras y $\alpha$ el parámetro de compromiso entre restricciones y tamaño del margen.[^3]

## Casos de uso

Un SVM de margen duro no tiene solución si las clases no son linealmente separables; la holgura relaja las restricciones para que exista una.[^3]

Permite que muestras posiblemente mal etiquetadas violen el margen.[^3]

## Ejemplos

- [[examples/svm_margen_kernels_c_gamma/svm_margen_kernels_c_gamma]]: SVM lineal en 2D con margen 2/‖w‖ y vectores de soporte, efecto de C en el margen blando, y kernels lineal, polinómico y RBF con barrido de C y γ.

## Relacionados

- [[concepts/maquina-de-soporte-vectorial]]
- [[concepts/vector-de-soporte]]
- [[concepts/kernel-rbf]]
- [[concepts/regularizacion]]
- [[concepts/sobreajuste]]

## Historial

- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.

[^1]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 73.
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 75.
[^3]: ⚠️ Fuente externa (no provista por el dueño): HTW Dresden, Data Science and Artificial Intelligence, «Soft margin SVMs», https://www2.htw-dresden.de/~fjeme691/dsai/content/supervised/svm/soft-margin.html
