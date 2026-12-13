---
aliases: [vector]
courses: [algebra-lineal]
tags: [algebra-lineal]
dependencies: [escalar]
links: [producto-escalar, norma, tensor, espacio-vectorial]
created: 2026-12-09T19:03-06:00
updated: 2026-12-09T19:03-06:00
---

# Vector

> Lista ordenada de componentes que representa una magnitud con dirección o un punto.

> [!abstract] Definición
> Un vector es una lista ordenada de números, llamados componentes del vector, que puede representar magnitudes con dirección o coordenadas en un espacio n-dimensional.[^1][^2][^3][^4][^5]

## Intuición

Geométricamente un vector se dibuja como una flecha cuya longitud indica la magnitud y cuya orientación indica la dirección.[^6]

La suma v + w sigue la regla del paralelogramo, y la resta v − w es el vector que va del extremo de w al extremo de v, pues w + (v − w) = v.[^7]

## Formalización

Suma, resta y multiplicación por escalar se hacen componente a componente: $v + w = [v_1 + w_1, \dots, v_n + w_n]$, $v - w = [v_1 - w_1, \dots, v_n - w_n]$ y $kv = [kv_1, \dots, kv_n]$.[^1][^8][^9]

## Notación

- En NumPy un vector se crea con `np.array([1, 2, 3])`; un vector es un tensor de orden 1.[^1][^10]

## Casos de uso

En un conjunto de datos sobre casas, un vector puede recoger el número de habitaciones, el tamaño en metros cuadrados y el precio de una vivienda.[^1]

## Ejemplos

- [[examples/operaciones_con_vectores_y_producto_escalar/operaciones_con_vectores_y_producto_escalar]]: suma, norma, productos escalar y vectorial, regla del paralelogramo y coseno entre vectores alineados, perpendiculares y opuestos

## Relacionados

- [[concepts/producto-escalar]]
- [[concepts/norma]]
- [[concepts/tensor]]
- [[concepts/espacio-vectorial]]

## Historial

- 2026-12-09: creado desde `assets/apuntes.pdf`.
- 2026-12-09: creado desde `assets/nb1/110-s-algebra-lineal.ipynb`.

[^1]: [[sources/algebra-lineal/assets/apuntes.pdf#page=3]]
[^2]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 9.
[^3]: Referencia oficial: Burgos, J. (2006). Álgebra Lineal y Geometría Cartesiana. McGraw Hill.
[^4]: Referencia oficial: Larson, R., Edwards, B. H., Falvo, D. (2004). Álgebra Lineal. Pirámide.
[^5]: Referencia oficial: Strang, G. (2006). Linear Algebra and Its Applications. Thomson, Brooks/Cole.
[^6]: [[sources/algebra-lineal/assets/apuntes.pdf#page=2]]
[^7]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 15.
[^8]: [[sources/algebra-lineal/assets/apuntes.pdf#page=4]]
[^9]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 11.
[^10]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 10.
