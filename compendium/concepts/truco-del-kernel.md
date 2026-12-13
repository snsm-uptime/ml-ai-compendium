---
aliases: [kernel trick]
courses: [machine-learning]
tags: [aprendizaje-supervisado]
dependencies: [maquina-de-soporte-vectorial]
links: [kernel-rbf, frontera-de-decision, sobreajuste, infraajuste]
created: 2026-12-08T21:13-06:00
updated: 2026-12-08T21:13-06:00
---

# Truco del kernel

> Usar un kernel en lugar del producto escalar para obtener fronteras curvas sin transformar los datos.

> [!abstract] Definición
> Un kernel $K(x, x')$ mide la similitud entre dos observaciones; sustituir con él el producto escalar de la máquina de soporte vectorial permite fronteras curvas sin cambiar el algoritmo ni calcular la transformación de los datos.[^1][^2]

## Intuición

Dos puntos $x = 2$ y $x = 3$ en una recta pasan con $x \mapsto (x, x^2)$ a $(2, 4)$ y $(3, 9)$, separables por una recta en el plano; el kernel consigue ese efecto sin construir las nuevas coordenadas.[^1][^3][^2]

## Formalización

Kernels habituales: lineal (frontera recta), polinómico (curva polinómica) y RBF (curva flexible y local, por defecto en `SVC`); $\gamma$ controla la escala del RBF: pequeño da fronteras suaves y riesgo de infraajuste, grande fronteras retorcidas y sobreajuste.[^1][^4][^2]

## Notación

- $k(x, x') = \langle \varphi(x), \varphi(x') \rangle_{\mathcal{V}}$, donde $\varphi: \mathcal{X} \to \mathcal{V}$ es el mapa de características del espacio de entrada $\mathcal{X}$ a un espacio de características $\mathcal{V}$ con producto interno $\langle \cdot,\cdot \rangle_{\mathcal{V}}$.[^5]
- No hace falta una representación explícita de $\varphi$: basta con que $\mathcal{V}$ sea un espacio con producto interno.[^5]

## Discrepancias

El material del curso también lo describe como el recurso de las máquinas de soporte vectorial que lleva los puntos a un espacio donde sí son separables por un hiperplano cuando no lo son en el original.[^3]

## Casos de uso

Sobre datos en forma de luna creciente, el kernel lineal no separa las clases, el polinómico da una curva forzada y el RBF se adapta a la forma.[^6][^7]

El RBF cuando la frontera es curva y su forma es desconocida; el coste crece mucho con el número de observaciones.[^1]

## Ejemplos

- [[examples/svm_margen_y_truco_del_kernel/svm_margen_y_truco_del_kernel]]: dibuja la recta de decisión, el margen y los vectores de soporte de una SVM lineal, y separa datos de una dimensión llevándolos a (x, x²) o con kernels polinómico y RBF.
- [[examples/svm_margen_kernels_c_gamma/svm_margen_kernels_c_gamma]]: SVM lineal en 2D con margen 2/‖w‖ y vectores de soporte, efecto de C en el margen blando, y kernels lineal, polinómico y RBF con barrido de C y γ.

## Relacionados

- [[concepts/maquina-de-soporte-vectorial]]
- [[concepts/kernel-rbf]]
- [[concepts/frontera-de-decision]]
- [[concepts/sobreajuste]]
- [[concepts/infraajuste]]

## Historial

- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.

[^1]: [[sources/machine-learning/resumen-completo#Truco del kernel]]
[^2]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 69.
[^3]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=9]]
[^4]: [[sources/machine-learning/resumen-completo#Parámetros C y gamma]]
[^5]: ⚠️ Fuente externa (no provista por el dueño): Wikipedia, «Kernel method», https://en.wikipedia.org/wiki/Kernel_method
[^6]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 71.
[^7]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 72.
