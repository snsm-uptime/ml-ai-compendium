---
aliases: [singular value decomposition (SVD)]
courses: [machine-learning, algebra-lineal]
tags: [algebra-lineal]
dependencies: [vector-propio]
links: [vector-propio, analisis-de-componentes-principales]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T19:03-06:00
---

# Descomposición en valores singulares

> Factorización de una matriz en rotación, escalado y rotación: $A = U\Sigma V^\top$.

> [!abstract] Definición
> La descomposición en valores singulares (SVD) factoriza una matriz $A$ en el producto $U\Sigma V^\top$.[^1] Factoriza cualquier matriz real o compleja $m \times n$ en una rotación, un escalado y otra rotación, y generaliza la descomposición en valores propios.[^2] Las matrices $U$ y $V$ son ortogonales (unitarias en el caso complejo) y $\Sigma$ es diagonal con los valores singulares de $A$.[^3]

## Intuición

La matriz transforma la esfera unidad en un elipsoide, y los valores singulares no nulos son las longitudes de sus semiejes.[^2]

El rango de la matriz es igual al número de valores singulares no nulos.[^2]

Generaliza la diagonalización a cualquier matriz, cuadrada o rectangular, lo que la hace muy usada en IA, donde datasets, pesos e imágenes rara vez son matrices cuadradas.[^4]

La compresión funciona porque las imágenes naturales son redundantes y concentran la información en las primeras capas; en una imagen de ruido puro todas las capas pesan igual.[^7]

## Formalización

$A = U\Sigma V^\top$.[^1]

Los valores singulares son las raíces cuadradas de los valores propios de $A^\top A$ ordenados de mayor a menor, $\sigma_i = \sqrt{\lambda_i}$; $V$ sale de los vectores propios de $A^\top A$ y $U$ de los de $AA^\top$.[^3][^5][^4]

## Notación

- $U$ ($m \times m$) y $V$ ($n \times n$) son unitarias (ortogonales si la matriz es real) y sus columnas son los vectores singulares izquierdos y derechos; $\Sigma$ ($m \times n$) es diagonal rectangular con los valores singulares $\sigma_i \ge 0$.[^2]
- Por convención los valores singulares $\sigma_i$ se ordenan de mayor a menor; $V^*$ (o $V^\top$ en el caso real) es la traspuesta conjugada de $V$.[^2]
- Para $A$ de $m \times n$: $U$ es $m \times m$ (vectores singulares izquierdos), $V$ es $n \times n$ (vectores singulares derechos) y $\Sigma$ es $m \times n$ con $\sigma_1 \geq \sigma_2 \geq \dots \geq 0$; en NumPy, `np.linalg.svd`.[^4][^6]

| Símbolo | machine-learning | algebra-lineal |
|---|---|---|
| Traspuesta de $V$ | $V^\top$ (o $V^*$ en el caso complejo) | $V^T$ |

## Casos de uso

Quedarse con los mayores valores singulares da la mejor aproximación de rango bajo (teorema de Eckart–Young), útil por ejemplo para comprimir imágenes.[^2]

Compresión de imágenes: quedarse con las $k$ mayores capas $\sigma_i u_i v_i^\top$ da la mejor aproximación posible con $k$ capas, y la energía retenida $\sum_{i \le k} \sigma_i^2 / \sum_i \sigma_i^2$ mide cuánta información se conserva.[^7][^8]

La SVD de la matriz de datos centrada da el PCA; también calcula la pseudoinversa para mínimos cuadrados y se usa en sistemas de recomendación.[^2]

## Ejemplos

- [[examples/svd_compresion_de_imagenes/svd_compresion_de_imagenes]]: reconstrucción $U\Sigma V^T$ y compresión de una imagen con las $k$ mayores capas, frente a una imagen de ruido

## Relacionados

- [[concepts/vector-propio]]
- [[concepts/analisis-de-componentes-principales]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.
- 2026-12-09: actualizado desde `assets/apuntes.pdf`.
- 2026-12-09: actualizado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Singular value decomposition», https://en.wikipedia.org/wiki/Singular_value_decomposition
[^3]: [[sources/algebra-lineal/assets/apuntes.pdf#page=11]]
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 59.
[^5]: [[sources/algebra-lineal/assets/apuntes.pdf#page=12]]
[^6]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 60.
[^7]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 61.
[^8]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 62.
