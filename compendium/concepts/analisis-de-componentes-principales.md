---
aliases: [principal component analysis (PCA)]
courses: [big-data-science, algebra-lineal]
tags: [aprendizaje-no-supervisado]
dependencies: [reduccion-de-dimensionalidad, covarianza, vector-propio]
links: [t-sne, varianza, escalado-de-variables, descomposicion-en-valores-singulares]
created: 2026-12-09T00:37-06:00
updated: 2026-12-09T19:03-06:00
---

# Análisis de componentes principales

> Proyectar los datos sobre las direcciones de máxima varianza.

> [!abstract] Definición
> Técnica no supervisada que reduce la dimensionalidad de los datos conservando la mayor variabilidad posible.[^1] Busca la base ortonormal en la que la varianza de los datos es máxima a lo largo de cada componente, y proyecta los datos sobre ella para reducir su dimensionalidad.[^3][^4]

## Intuición

El primer componente principal coincide con la dirección de máxima dispersión de los datos.[^5][^6]

## Formalización

PCA estandariza las variables, calcula la matriz de covarianza y extrae sus autovectores y autovalores ordenados de mayor a menor para proyectar los datos sobre los componentes ortogonales de máxima varianza.[^2]

Centrar los datos $X_c = X - \mu$; calcular $\Sigma = \frac{1}{N} X_c^T X_c$; obtener sus autovalores y autovectores; tomar los $k$ autovectores de mayores autovalores como columnas de $W$ ($d \times k$); proyectar $X_{\text{reducida}} = X_c W$.[^3][^4]

## Notación

PCA es sensible a la escala de las variables, por eso es común estandarizarlas a media 0 y varianza 1 (`StandardScaler`) antes de aplicarlo; en scikit-learn, `PCA(n_components=k).fit_transform(X)`.[^7][^8][^9]

## Casos de uso

- Sirve para visualizar datos de alta dimensión y para acelerar algoritmos de ML conservando la información relevante.[^3]
- En dígitos manuscritos de 784 píxeles, reducir a 50 componentes antes de una regresión logística redujo mucho el tiempo de entrenamiento con una pérdida pequeña de exactitud.[^10][^11][^12]
- Proyectar datos de dos clases sobre el primer componente puede bastar para separarlas por el signo del valor proyectado, aunque no siempre aparecen segmentos claros.[^13][^14][^15]

## Ejemplos

- [[examples/pca_desde_cero_con_autovectores/pca_desde_cero_con_autovectores]]: PCA paso a paso sobre el dataset de vinos: covarianza, autovectores, scree plot, umbral del 95 % y proyección en 2D
- [[examples/pca_antes_de_clasificar_digitos/pca_antes_de_clasificar_digitos]]: exactitud y tiempo de una regresión logística sobre dígitos con todas las características y tras reducirlas con PCA

## Relacionados

- [[concepts/reduccion-de-dimensionalidad]]
- [[concepts/covarianza]]
- [[concepts/vector-propio]]
- [[concepts/t-sne]]
- [[concepts/varianza]]
- [[concepts/escalado-de-variables]]
- [[concepts/descomposicion-en-valores-singulares]]

## Historial

- 2026-12-09: creado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.
- 2026-12-09: actualizado desde `assets/apuntes.pdf`.
- 2026-12-09: actualizado desde `assets/nb1/110-s-algebra-lineal.ipynb`.
- 2026-12-09: actualizado desde `assets/nb2.ipynb`.
- 2026-12-09: actualizado desde `assets/nb3.ipynb`.
- 2026-12-09: actualizado desde `assets/nb4.ipynb`.
- 2026-12-09: actualizado desde `assets/ejemplo-utilidad-de-pca-en-aprendizaje-automatico.ipynb`.

[^1]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=13]]
[^2]: ⚠️ Fuente externa (no provista por el dueño): CMU / IBM, https://vertexaisearch.cloud.google.com/grounding-api-redirect/AUZIYQENubODozTxbIwvMYGtDyxP78tl6i9rqclnhKoJ7paB46Pmb4a5t7PqDdBrGfWSnNGJguI8zFwoOo3HKPZSXU9Oz0l688gaW2G82pzLf1yy1YFqvVN8EhCjlTQTLN5Z6SX_
[^3]: [[sources/algebra-lineal/assets/apuntes.pdf#page=15]]
[^4]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 70.
[^5]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 75.
[^6]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 76.
[^7]: [[sources/algebra-lineal/assets/nb3.ipynb]], celda 12.
[^8]: [[sources/algebra-lineal/assets/nb2.ipynb]], celda 7.
[^9]: [[sources/algebra-lineal/assets/apuntes.pdf#page=16]]
[^10]: [[sources/algebra-lineal/assets/ejemplo-utilidad-de-pca-en-aprendizaje-automatico.ipynb]], celda 13.
[^11]: [[sources/algebra-lineal/assets/ejemplo-utilidad-de-pca-en-aprendizaje-automatico.ipynb]], celda 17.
[^12]: [[sources/algebra-lineal/assets/ejemplo-utilidad-de-pca-en-aprendizaje-automatico.ipynb]], celda 18.
[^13]: [[sources/algebra-lineal/assets/nb1/110-s-algebra-lineal.ipynb]], celda 78.
[^14]: [[sources/algebra-lineal/assets/nb3.ipynb]], celda 20.
[^15]: [[sources/algebra-lineal/assets/nb4.ipynb]], celda 28.
