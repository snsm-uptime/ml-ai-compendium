---
aliases: [support vector machine (SVM)]
courses: [machine-learning, big-data-science]
tags: [aprendizaje-supervisado]
dependencies: [frontera-de-decision]
links: [truco-del-kernel, vector-de-soporte, margen-blando, kernel-rbf, escalado-de-variables, sobreajuste, clasificacion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# Máquina de soporte vectorial

> Clasificador que separa las clases con el hiperplano de mayor margen.

> [!abstract] Definición
> Las máquinas de soporte vectorial son un conjunto de algoritmos de aprendizaje supervisado para clasificación y regresión, especialmente conocidos en clasificación binaria.[^1][^2] Es un algoritmo de clasificación supervisada que busca el hiperplano óptimo que mejor separa las clases en un espacio multidimensional.[^13]

## Intuición

En dos dimensiones, la máquina de soporte vectorial dibuja la línea que mejor separa las dos clases; en mayores dimensiones esa línea es un hiperplano.[^1]

Si las clases son linealmente separables existen infinitos hiperplanos válidos; la máquina de soporte vectorial elige el que maximiza la distancia (margen) a los puntos más cercanos de cada clase.[^2][^1][^3]

Maximizar el margen equivale a minimizar $\lVert w \rVert$, porque el margen crece cuando $\lVert w \rVert$ decrece.[^3]

## Formalización

El hiperplano es $f(x) = w^\top x + b = 0$; con $y_i \in \{-1, +1\}$ se exige $y_i f(x_i) \ge 1$, el margen mide $2/\lVert w \rVert$ y el problema primal es $\min \tfrac{1}{2}\lVert w \rVert^2$ sujeto a $y_i(w^\top x_i + b) \ge 1$.[^2][^3]

Con margen blando el problema es $\min_{w,b} \tfrac{1}{2}\lVert w \rVert^2 + C \sum_i \max(0,\ 1 - y_i(w \cdot x_i - b))$.[^4]

$C$ controla cuánto se penalizan los puntos del lado equivocado del margen: $C$ alto da un margen estrecho y riesgo de sobreajuste, $C$ bajo un margen ancho que tolera más errores.[^5]

Las máquinas de soporte vectorial se basan en distancias, por lo que hay que estandarizar las variables antes de entrenar; la extensión multiclase combina clasificadores binarios (One-vs-One / One-vs-Rest) y SVR es la variante para regresión.[^6]

## Notación

- En scikit-learn, `SVC(kernel='linear')` entrena una máquina de soporte vectorial lineal; `coef_` e `intercept_` dan la recta de decisión.[^1][^7]
- `decision_function` devuelve $f(x)$, y las curvas de nivel $-1$, $0$ y $1$ dibujan márgenes e hiperplano.[^8][^9]

## Casos de uso

Separar tumores malignos y benignos a partir de dos características del núcleo celular.[^10][^11]

Clases con separación aproximadamente lineal o, con kernel, fronteras curvas en datasets pequeños o medianos; requiere estandarizar y ajustar $C$ y $\gamma$ juntos con `GridSearchCV`. Es binaria y se extiende a varias clases con One-vs-One u One-vs-Rest; para regresión existe SVR.[^3][^5][^12]

## Ejemplos

- [[examples/svm_margen_y_truco_del_kernel/svm_margen_y_truco_del_kernel]]: dibuja la recta de decisión, el margen y los vectores de soporte de una SVM lineal, y separa datos de una dimensión llevándolos a (x, x²) o con kernels polinómico y RBF.
- [[examples/svm_margen_kernels_c_gamma/svm_margen_kernels_c_gamma]]: SVM lineal en 2D con margen 2/‖w‖ y vectores de soporte, efecto de C en el margen blando, y kernels lineal, polinómico y RBF con barrido de C y γ.

## Relacionados

- [[concepts/truco-del-kernel]]
- [[concepts/vector-de-soporte]]
- [[concepts/margen-blando]]
- [[concepts/kernel-rbf]]
- [[concepts/frontera-de-decision]]
- [[concepts/escalado-de-variables]]
- [[concepts/sobreajuste]]
- [[concepts/clasificacion]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=8]]
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 62.
[^3]: [[sources/machine-learning/resumen-completo#Hiperplano y margen]]
[^4]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^5]: [[sources/machine-learning/resumen-completo#Parámetros C y gamma]]
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 79.
[^7]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=9]]
[^8]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 64.
[^9]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 66.
[^10]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 67.
[^11]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 68.
[^12]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 80.
[^13]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=12]]
