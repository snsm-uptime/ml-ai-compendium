---
aliases: [decision tree]
courses: [machine-learning, big-data-science]
tags: [aprendizaje-supervisado]
dependencies: [impureza-de-gini, ganancia-de-informacion]
links: [poda, sobreajuste, bosque-aleatorio, importancia-de-variables, entropia, clasificacion]
created: 2026-12-08T21:13-06:00
updated: 2026-12-09T00:37-06:00
---

# Árbol de decisión

> Modelo que reparte las observaciones con una secuencia de preguntas sí/no sobre una variable.

> [!abstract] Definición
> Los árboles de decisión son estructuras jerárquicas y recursivas que dividen el espacio de características en regiones según la pureza de los datos.[^1][^2][^3] Dividen los datos con preguntas del tipo «¿es xⱼ ≤ t?»: cada nodo interno es una pregunta sobre una variable, cada rama una respuesta y cada hoja una predicción.[^4][^5] Así reparten las observaciones en grupos cada vez más homogéneos.[^6] Es un modelo supervisado que divide los datos en base a características para clasificar instancias.[^30]

## Intuición

Funciona como el juego de las «20 preguntas»: cada pregunta de sí/no descarta parte de las posibilidades; aprender el árbol es descubrir qué preguntas hacer y en qué orden para separar las clases en el menor número de pasos.[^5][^4]

El algoritmo es voraz: elige en cada nodo el mejor corte en ese momento, sin mirar si otro peor permitiría mejores preguntas después.[^7]

Un nodo se convierte en hoja cuando es puro o alcanza un límite fijado, como una profundidad máxima; la hoja predice la clase mayoritaria.[^7][^8]

Cada corte mira una sola variable, así que las regiones de decisión son rectángulos y no hace falta escalar las variables; sin límite de profundidad acierta casi el 100 % del entrenamiento.[^4][^9]

Al agregar decisiones crece el riesgo de sobreajuste; podar el árbol elimina ramas para reducir su profundidad y complejidad.[^10][^11]

A alto nivel, los árboles de decisión se presentan para clasificar, frente a la regresión, que predice un número continuo.[^12]

## Formalización

Se construye de forma voraz: en cada nodo se mide la impureza, se prueban como umbrales los puntos medios entre valores consecutivos de cada variable y se elige el corte de mayor ganancia, hasta que el nodo es puro o alcanza un límite como max_depth.[^13][^6][^14][^15][^16][^17]

## Notación

- DecisionTreeClassifier de scikit-learn usa la impureza de Gini por defecto y resuelve los empates entre cortes según random_state.[^18][^19][^20]
- Con variables categóricas codificadas por LabelEncoder, una condición como Clima <= 0.5 solo separa una categoría del resto.[^21]

## Casos de uso

Son útiles cuando se quiere entender las decisiones del modelo, porque son visualmente interpretables.[^22]

Son buena opción con datos tabulares cuando se quieren explicar fácilmente las decisiones; tienden a memorizar los datos si no se limita su profundidad.[^23][^4]

- Explicar qué características de un cliente (edad, ingresos) determinan si compra un producto.[^24][^25]
- Clasificar tumores como malignos o benignos a partir de características del núcleo celular, eligiendo max_depth por validación cruzada.[^26][^27][^28]
- Regresión con DecisionTreeRegressor: cada hoja predice la media de sus observaciones.[^29]

## Ejemplos

- [[examples/arbol_de_decision_impureza_de_gini/arbol_de_decision_impureza_de_gini]]: árbol de clasificación con numpy: Gini y ganancia de información de cada corte, búsqueda en puntos medios, regiones según la profundidad y comparación con DecisionTreeClassifier
- [[examples/bosque_aleatorio_y_bagging/bosque_aleatorio_y_bagging]]: muestra una muestra bootstrap con puntos repetidos y omitidos, y compara un árbol único con bagging y un bosque aleatorio en test y en sus regiones de decisión.
- [[examples/arbol_de_decision_gini_y_profundidad/arbol_de_decision_gini_y_profundidad]]: calcula a mano la impureza de Gini y la ganancia de información de la raíz, compara Gini y entropía y recorre max_depth de infraajuste a sobreajuste con la importancia de variables.
- [[examples/poda_coste_complejidad/poda_coste_complejidad]]: elige max_depth con validación cruzada y recorre el camino de poda por coste-complejidad, graficando accuracy y número de hojas frente a α

## Relacionados

- [[concepts/impureza-de-gini]]
- [[concepts/ganancia-de-informacion]]
- [[concepts/poda]]
- [[concepts/sobreajuste]]
- [[concepts/bosque-aleatorio]]
- [[concepts/importancia-de-variables]]
- [[concepts/entropia]]
- [[concepts/clasificacion]]

## Historial

- 2026-12-08: creado desde `assets/400-Modelos-de-Machine-Learning.pdf`.
- 2026-12-08: creado desde `resumen-completo.md`.
- 2026-12-08: creado desde `assets/nb2/410.2-s-Modelos-de-ML.ipynb`.
- 2026-12-08: creado desde `assets/Ejemplo-Arbol-Decision.ipynb`.
- 2026-12-09: actualizado desde `assets/Material_Modulo3_Tema1_UNIE_RGM.pdf`.

[^1]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=5]]
[^2]: Referencia oficial: Breiman, L., Friedman, J., Stone, C. J. y Olshen, R. A. (1984). Classification and Regression Trees. CRC Press.
[^3]: Referencia oficial: Quinlan, J. R. (1986). Induction of decision trees. Machine Learning, 1(1), 81-106.
[^4]: [[sources/machine-learning/resumen-completo#Árbol de decisión]]
[^5]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 4.
[^6]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 4.
[^7]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 24.
[^8]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 27.
[^9]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 7.
[^10]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=6]]
[^11]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 32.
[^12]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 5.
[^13]: [[sources/machine-learning/resumen-completo#Construcción del árbol]]
[^14]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 8.
[^15]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 17.
[^16]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 14.
[^17]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 18.
[^18]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 33.
[^19]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 39.
[^20]: [[sources/machine-learning/assets/Ejemplo-Arbol-Decision.ipynb]], celda 41.
[^21]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 17.
[^22]: [[sources/machine-learning/assets/400-Modelos-de-Machine-Learning.pdf#page=7]]
[^23]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 80.
[^24]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 6.
[^25]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 9.
[^26]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 22.
[^27]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 27.
[^28]: [[sources/machine-learning/assets/nb2/410.2-s-Modelos-de-ML.ipynb]], celda 28.
[^29]: [[sources/machine-learning/resumen-completo#5. ¿Los árboles solo clasifican?]]
[^30]: [[sources/big-data-science/assets/Material_Modulo3_Tema1_UNIE_RGM.pdf#page=12]]
