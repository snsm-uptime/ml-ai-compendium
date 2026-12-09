---
aliases: [singular value decomposition (SVD)]
courses: [machine-learning]
tags: [algebra-lineal]
dependencies: [vector-propio]
links: [vector-propio]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Descomposición en valores singulares

> Factorización de una matriz en rotación, escalado y rotación: $A = U\Sigma V^\top$.

> [!abstract] Definición
> La descomposición en valores singulares (SVD) factoriza una matriz $A$ en el producto $U\Sigma V^\top$.[^1] Factoriza cualquier matriz real o compleja $m \times n$ en una rotación, un escalado y otra rotación, y generaliza la descomposición en valores propios.[^2]

## Intuición

La matriz transforma la esfera unidad en un elipsoide, y los valores singulares no nulos son las longitudes de sus semiejes.[^2]

El rango de la matriz es igual al número de valores singulares no nulos.[^2]

## Formalización

$A = U\Sigma V^\top$.[^1]

## Notación

- $U$ ($m \times m$) y $V$ ($n \times n$) son unitarias (ortogonales si la matriz es real) y sus columnas son los vectores singulares izquierdos y derechos; $\Sigma$ ($m \times n$) es diagonal rectangular con los valores singulares $\sigma_i \ge 0$.[^2]
- Por convención los valores singulares $\sigma_i$ se ordenan de mayor a menor; $V^*$ (o $V^\top$ en el caso real) es la traspuesta conjugada de $V$.[^2]

## Casos de uso

Quedarse con los mayores valores singulares da la mejor aproximación de rango bajo (teorema de Eckart–Young), útil por ejemplo para comprimir imágenes.[^2]

La SVD de la matriz de datos centrada da el PCA; también calcula la pseudoinversa para mínimos cuadrados y se usa en sistemas de recomendación.[^2]

## Ejemplos

## Relacionados

- [[concepts/vector-propio]]

## Historial

- 2026-12-08: creado desde `assets/25 Most Important Mathematical Definitions in Data Science.jpeg`.

[^1]: [[sources/machine-learning/assets/25 Most Important Mathematical Definitions in Data Science.jpeg]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Singular value decomposition», https://en.wikipedia.org/wiki/Singular_value_decomposition
