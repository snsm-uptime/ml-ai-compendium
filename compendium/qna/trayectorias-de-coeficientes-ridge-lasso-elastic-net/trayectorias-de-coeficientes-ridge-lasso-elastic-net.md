---
question: ¿Para qué sirven las trayectorias de coeficientes de Ridge, Lasso y Elastic Net, y qué conclusiones permite cada una?
aliases: [para que son trayectorias de coeficientes ridge lasso elastic net, qué muestran las trayectorias de coeficientes, qué significa aumentar l1_ratio en elastic net]
concepts: [regularizacion, regularizacion-l1, regularizacion-l2, regresion-ridge, regresion-lasso, elastic-net]
examples: [trayectorias_ridge_lasso_elastic_net]
created: 2026-12-12T23:40-06:00
validated: 2026-12-12T23:40-06:00
---

# ¿Para qué sirven las trayectorias de coeficientes de Ridge, Lasso y Elastic Net?

> Una trayectoria de coeficientes muestra cómo cambian los coeficientes al aumentar la penalización λ: Ridge los encoge sin anularlos, Lasso los anula uno a uno y Elastic Net queda entre ambos, con `l1_ratio` controlando cuánto se parece a cada uno.

## Respuesta

Una **trayectoria de coeficientes** es la gráfica de cada coeficiente de un modelo en función de λ, ajustando el modelo para un barrido de valores de λ. Muestra el efecto de la regularización: qué coeficientes se encogen, cuáles llegan a cero y en qué orden. Su estudio está en [[examples/trayectorias_ridge_lasso_elastic_net/trayectorias_ridge_lasso_elastic_net]], que usa 150 observaciones, seis variables (`x1` y `x2` con correlación 0,92; `x5` y `x6` sin efecto real) y λ entre 10⁻³ y 10² en 40 valores.

La penalización general suma a la función de coste un término λ·P(β) que castiga el tamaño de los coeficientes ([[concepts/regularizacion]]). Con P = Σ β² se obtiene Ridge; con P = Σ |β| se obtiene Lasso ([[concepts/regularizacion-l2]], [[concepts/regularizacion-l1]]).

**Qué conclusión permite cada modelo**

- **Ridge** ([[concepts/regresion-ridge]]): todos los coeficientes bajan suavemente y ninguno llega a cero en el barrido (0 ceros en los seis puntos que cuenta el Example). La conclusión es que Ridge conserva todas las variables y reparte el peso entre las correlacionadas: en λ ≈ 2,15, `x1` y `x2` valen 1,08 y 1,04. Ridge sirve para predecir cuando muchas variables aportan algo, y no permite concluir que una variable no importa, porque nunca la descarta.
- **Lasso** ([[concepts/regresion-lasso]]): los coeficientes se anulan uno a uno, empezando por la variable sin efecto. El Example cuenta 0, 2, 3, 5 y 6 ceros en λ = 0,001; 0,084; 0,661; 3,888 y 22,855. La conclusión es que Lasso selecciona variables: las que siguen distintas de cero tras la penalización son las que sostiene. Con variables correlacionadas, sin embargo, Lasso tiende a quedarse con una y reducir la otra. En λ ≈ 2,15 deja `x1` en 1,73 y `x2` en 0,46, así que su selección entre dos variables casi iguales no prueba que la descartada no importe.
- **Elastic Net** ([[concepts/elastic-net]]): queda entre ambos. Con `l1_ratio` = 0,2 y 0,7 mantiene `x1` y `x2` juntas en λ ≈ 2,15 (1,09 y 1,03; 1,14 y 1,00), a diferencia de Lasso. La conclusión es que Elastic Net es útil cuando hay grupos de variables correlacionadas que conviene tratar como grupo, y que además se quiere algo de selección.

**Qué hace aumentar `l1_ratio`** (ρ en la fórmula de scikit-learn)

La penalización de Elastic Net es α·ρ·‖β‖₁ + ½·α·(1 − ρ)·‖β‖₂², con α la fuerza total y ρ = `l1_ratio` ([[concepts/elastic-net]]). Con ρ = 1 es Lasso y con ρ = 0 es Ridge. Al subir ρ, el peso de la penalización pasa de la parte L2 a la L1: el modelo se acerca a Lasso, anula más coeficientes para el mismo α y reparte menos el peso entre variables correlacionadas. En el Example, para los mismos valores de λ:

- λ = 0,661: 2 ceros con ρ = 0,2 y 2 con ρ = 0,7.
- λ = 3,888: 3 ceros con ρ = 0,2 y 4 con ρ = 0,7.
- λ = 2,154: `x3` vale −0,25 con ρ = 0,2 y −0,00 con ρ = 0,7; `x4` vale 0,06 y 0,00.

Así que subir ρ de 0,2 a 0,7 produce más ceros, como indica la fórmula. El Example solo compara esos dos valores; la tendencia general al acercarse a ρ = 1 se deduce de la fórmula, no de una medición del Example.

## Visual

[[qna/trayectorias-de-coeficientes-ridge-lasso-elastic-net/trayectorias-de-coeficientes-ridge-lasso-elastic-net-202612130211.canvas]]: mapa de los seis Concepts y del Example, con la relación entre regularización L1, L2 y cada modelo.

## Aclaraciones

- La pregunta se entendió como la interpretación de las gráficas del Example y el efecto de `l1_ratio`, no como una definición matemática general de la trayectoria.

## Fuera del compendio

- La tendencia monótona "a mayor ρ, más ceros" para cualquier conjunto de datos no está en las fuentes del dueño. Se deduce de la fórmula de penalización citada en [[concepts/elastic-net]] y solo se ha comprobado con los dos valores de ρ del Example.

## Historial

- 2026-12-12: creada.
