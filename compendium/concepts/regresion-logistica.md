---
aliases: [logistic regression]
courses: [machine-learning, big-data-science]
tags: [aprendizaje-supervisado]
dependencies: [funcion-sigmoide, entropia-cruzada, descenso-de-gradiente]
links: [umbral-de-decision, frontera-de-decision, perdida-logistica, regularizacion-l2, escalado-de-variables, modelo-de-referencia, bosque-aleatorio, clasificacion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# Regresión logística

> Clasificador binario que pasa una puntuación lineal por la sigmoide para obtener una probabilidad.

> [!abstract] Definición
> La regresión logística estima la probabilidad p(x) de que una observación pertenezca a la clase positiva convirtiendo una puntuación lineal z con la función sigmoide.[^1][^2][^3][^11] Es un modelo supervisado utilizado para problemas de clasificación binaria que estima la probabilidad de que una instancia pertenezca a una clase.[^16]

## Intuición

La salida es una probabilidad que se traduce en una clase con un umbral, comúnmente 0,5.[^2][^4]

Cada variable suma o resta puntos a favor de la clase 1 según su coeficiente, y la sigmoide aplasta esa puntuación al intervalo (0, 1).[^1]

Durante el entrenamiento la frontera se orienta pronto y después el modelo gana confianza al crecer los coeficientes.[^5][^6]

## Formalización

p(x) = 1 / (1 + e^(−(β₀ + β₁x))), y la función de coste es la log-loss J(β) = −(1/m) Σ[yᵢ log p(xᵢ) + (1 − yᵢ) log(1 − p(xᵢ))].[^2][^3][^1]

No tiene solución cerrada: se entrena con descenso de gradiente minimizando la log-loss, repitiendo predicción, pérdida, gradiente y actualización.[^7]

Los gradientes son ∇wL = Xᵀ(p − y)/n y ∂L/∂b = media(p − y).[^8][^9]

## Notación

- En scikit-learn se usa `LogisticRegression(max_iter=1000, random_state=42)`.[^10]

## Casos de uso

- Clasificación binaria donde interesa la probabilidad además de la clase (riesgo de crédito, enfermedad, clic, fraude); su frontera es lineal salvo que se añadan variables transformadas.[^1][^12][^13]
- Con escalado previo de las variables (`StandardScaler`), sirve como modelo de referencia frente a un Random Forest.[^10]
- Con clases perfectamente separables y sin regularización los coeficientes crecen sin límite; `LogisticRegression` aplica L2 por defecto con C = 1.[^7][^14][^15]

## Ejemplos

- [[examples/regresion_logistica_desde_cero/regresion_logistica_desde_cero]]: regresión logística con numpy: sigmoide, log-loss, gradiente comprobado con diferencias finitas, evolución de la frontera de decisión y comparación con LogisticRegression con y sin L2
- [[examples/pca_antes_de_clasificar_digitos/pca_antes_de_clasificar_digitos]]: exactitud y tiempo de una regresión logística sobre dígitos con todas las características y tras reducirlas con PCA

## Relacionados

- [[concepts/funcion-sigmoide]]
- [[concepts/entropia-cruzada]]
- [[concepts/descenso-de-gradiente]]
- [[concepts/umbral-de-decision]]
- [[concepts/frontera-de-decision]]
- [[concepts/perdida-logistica]]
- [[concepts/regularizacion-l2]]
- [[concepts/escalado-de-variables]]
- [[concepts/modelo-de-referencia]]
- [[concepts/bosque-aleatorio]]
- [[concepts/clasificacion]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `assets/nb1/410.1-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Ejemplo-Regresion-Logistica.ipynb`.
- 2026-12-08: creado desde `assets/nb3/450-solucion.ipynb`.
- 2026-12-08: creado desde `assets/how-to-choose-your-regression-model.png`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/resumen-completo#Sigmoide y probabilidad]]
[^2]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=2]]
[^3]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 63.
[^4]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 49.
[^5]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 37.
[^6]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 57.
[^7]: [[sources/machine-learning/resumen-completo#Entrenamiento paso a paso]]
[^8]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 4.
[^9]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 20.
[^10]: [[sources/machine-learning/assets/nb3/450-solucion.ipynb]], celda 24.
[^11]: Referencia oficial: James, G., Witten, D., Hastie, T. y Tibshirani, R. (2013). An Introduction to Statistical Learning. Springer.
[^12]: [[sources/machine-learning/assets/nb1/410.1-s-Modelos-de-ML.ipynb]], celda 64.
[^13]: [[sources/machine-learning/assets/how-to-choose-your-regression-model.png]]
[^14]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 40.
[^15]: [[sources/machine-learning/assets/Ejemplo-Regresion-Logistica.ipynb]], celda 41.
[^16]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=12]]
