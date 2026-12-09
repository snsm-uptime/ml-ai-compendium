# Machine Learning

Modelos de aprendizaje supervisado (regresión, clasificación, árboles, ensambles y máquinas de soporte vectorial), su optimización, regularización, evaluación y preprocesamiento, con nociones de álgebra lineal, optimización y redes neuronales.

## Álgebra lineal

**Descomposición en valores singulares** (singular value decomposition (SVD)):
Factorización de una matriz A en el producto UΣVᵀ.
Concepto: [[concepts/descomposicion-en-valores-singulares]]

**Similitud del coseno** (cosine similarity):
Medida de similitud entre dos vectores igual al coseno del ángulo que forman.
Concepto: [[concepts/similitud-del-coseno]]

**Vector propio** (eigenvector):
Vector no nulo v cuya dirección no cambia al aplicarle una matriz A, que solo lo escala por un valor propio λ.
Concepto: [[concepts/vector-propio]]

## Aprendizaje no supervisado

**K-medias** (k-means):
Algoritmo de agrupamiento que reparte los datos en k grupos minimizando la suma de distancias al cuadrado de cada punto al centro de su grupo.
Concepto: [[concepts/k-medias]]

## Aprendizaje supervisado

**Árbol de decisión** (decision tree):
Modelo jerárquico y recursivo que divide el espacio de características en regiones mediante preguntas del tipo ¿xⱼ ≤ t?, eligiendo en cada nodo el corte que más reduce la impureza.
Concepto: [[concepts/arbol-de-decision]]

**Bagging** (bootstrap aggregating (bagging)):
Método de ensamble que entrena un modelo en cada una de varias muestras bootstrap del conjunto de datos y agrega sus predicciones.
Concepto: [[concepts/bagging]]

**Boosting** (boosting):
Estrategia de ensamble que entrena modelos en serie, dando en cada iteración más peso a los ejemplos que el modelo anterior clasificó mal.
Concepto: [[concepts/boosting]]

**Bosque aleatorio** (random forest):
Ensamble de árboles de decisión, cada uno entrenado sobre una muestra aleatoria de las observaciones y con un subconjunto aleatorio de variables en cada nodo, cuyas predicciones se agregan por voto mayoritario o media.
Concepto: [[concepts/bosque-aleatorio]]

**Clasificador bayesiano ingenuo** (naive Bayes):
Clasificador que aplica el teorema de Bayes suponiendo que las variables son independientes dada la clase.
Concepto: [[concepts/clasificador-bayesiano-ingenuo]]

**Elastic Net** (Elastic Net):
Regresión regularizada que combina las penalizaciones L1 y L2 en una sola fórmula, con un parámetro que controla su equilibrio.
Concepto: [[concepts/elastic-net]]

**Error out-of-bag** (out-of-bag error):
Métrica de un ensamble por bagging calculada sobre las observaciones que cada modelo dejó fuera de su muestra bootstrap, evaluadas solo con los modelos que no las vieron.
_Avoid_: OOB score
Concepto: [[concepts/error-out-of-bag]]

**Frontera de decisión** (decision boundary):
Conjunto de puntos que separa las zonas en que un clasificador predice cada clase; en la regresión logística, los puntos con probabilidad exactamente 0,5.
Concepto: [[concepts/frontera-de-decision]]

**Función sigmoide** (sigmoid function):
Función σ(z) = 1/(1 + e^(−z)) que lleva cualquier número real al intervalo (0, 1) sin alterar el orden.
_Avoid_: función logística
Concepto: [[concepts/funcion-sigmoide]]

**Ganancia de información** (information gain):
Diferencia entre la entropía de un conjunto y la suma ponderada de las entropías de los subconjuntos que deja una división por un atributo.
Concepto: [[concepts/ganancia-de-informacion]]

**Gradient Boosting** (gradient boosting):
Implementación más habitual del boosting, en la que cada nuevo árbol intenta corregir los errores cometidos por los anteriores.
Concepto: [[concepts/gradient-boosting]]

**Importancia de variables** (feature importance):
Medida de cuánto pesa cada variable de entrada en las predicciones de un modelo, como la que expone un Random Forest. Permite comprobar si el modelo se apoya en señales con sentido o aprende ruido.
Concepto: [[concepts/importancia-de-variables]]

**Impureza de Gini** (Gini impurity):
Medida de lo mezcladas que están las clases en un nodo, G = 1 − Σ p_c²; vale 0 en un nodo puro y es máxima con las clases a partes iguales.
_Avoid_: índice de Gini
Concepto: [[concepts/impureza-de-gini]]

**Infraajuste** (underfitting):
Situación en la que un modelo es demasiado simple para captar los patrones de los datos y rinde mal tanto en entrenamiento como en datos nuevos.
_Avoid_: underfitting
Concepto: [[concepts/infraajuste]]

**Kernel RBF** (RBF kernel):
Kernel cuya similitud entre dos puntos decae con la distancia que los separa; su hiperparámetro γ controla la escala de esa similitud.
_Avoid_: kernel gaussiano
Concepto: [[concepts/kernel-rbf]]

**Máquina de soporte vectorial** (support vector machine (SVM)):
Algoritmo supervisado de clasificación y regresión que busca el hiperplano que separa las clases con el mayor margen posible.
_Avoid_: SVM
Concepto: [[concepts/maquina-de-soporte-vectorial]]

**Margen blando** (soft margin):
Margen de una SVM que tolera puntos del lado equivocado; el parámetro C fija cuánto se penalizan, de modo que un C bajo da un margen ancho y más tolerante.
Concepto: [[concepts/margen-blando]]

**Métodos de ensamble** (ensemble methods):
Paradigma que combina múltiples modelos para resolver un problema con más rendimiento, precisión y robustez.
Concepto: [[concepts/metodos-de-ensamble]]

**Mínimos cuadrados ordinarios** (ordinary least squares (OLS)):
Método que estima los coeficientes de una regresión lineal minimizando la suma de los cuadrados de los residuos, con la solución cerrada β̂ = (XᵀX)⁻¹Xᵀy.
Concepto: [[concepts/minimos-cuadrados-ordinarios]]

**Poda** (pruning):
Control del tamaño de un árbol de decisión, a priori limitando su crecimiento (por ejemplo con max_depth) o a posteriori recortando nodos del árbol entrenado, como la poda por coste-complejidad.
Concepto: [[concepts/poda]]

**Poda por coste-complejidad** (cost-complexity pruning):
Poda a posteriori que recorta un árbol ya entrenado minimizando su error más α veces su número de hojas.
Concepto: [[concepts/poda-por-coste-complejidad]]

**Regresión Lasso** (Lasso regression (L1)):
Regresión lineal con regularización L1, que suma a la función de coste λ veces la suma de los valores absolutos de los coeficientes y puede anular algunos.
Concepto: [[concepts/regresion-lasso]]

**Regresión lineal** (linear regression):
Modelo que relaciona una variable dependiente con una o más variables independientes mediante una función lineal, cuyos coeficientes se estiman minimizando la suma de los cuadrados de los residuos.
Concepto: [[concepts/regresion-lineal]]

**Regresión lineal múltiple** (multiple linear regression):
Modelo de regresión lineal con varias variables de entrada, adecuado cuando las relaciones entre las variables y el objetivo son lineales.
Concepto: [[concepts/regresion-lineal-multiple]]

**Regresión logística** (logistic regression):
Modelo de clasificación binaria que calcula una puntuación lineal y la convierte con la función sigmoide en la probabilidad de la clase positiva.
Concepto: [[concepts/regresion-logistica]]

**Regresión polinomial** (polynomial regression):
Extensión de la regresión lineal que añade como variables las potencias de x hasta un grado d y ajusta una regresión lineal sobre ese espacio ampliado.
Concepto: [[concepts/regresion-polinomial]]

**Regresión Ridge** (Ridge regression (L2)):
Regresión lineal con regularización L2, que suma a la función de coste λ veces la suma de los cuadrados de los coeficientes y los encoge sin anularlos.
Concepto: [[concepts/regresion-ridge]]

**Regularización** (regularization):
Técnica que añade a la función de coste un término de penalización sobre los coeficientes para forzarlos a ser pequeños y combatir el sobreajuste.
Concepto: [[concepts/regularizacion]]

**Sobreajuste** (overfitting):
Situación en la que un modelo aprende el ruido de los datos de entrenamiento en lugar de la tendencia y generaliza mal a datos nuevos.
_Avoid_: overfitting
Concepto: [[concepts/sobreajuste]]

**Stacking** (stacking):
Método de ensamble que entrena varios modelos de tipos distintos y usa sus predicciones como entrada de un metamodelo que aprende a combinarlas.
Concepto: [[concepts/stacking]]

**Truco del kernel** (kernel trick):
Sustitución del producto escalar de una SVM por un kernel K(x, x'), una función de similitud entre observaciones, que permite fronteras curvas sin calcular explícitamente la transformación a un espacio donde los datos son separables.
Concepto: [[concepts/truco-del-kernel]]

**Vector de soporte** (support vector):
Cada uno de los puntos de entrenamiento que delimitan el margen de una máquina de soporte vectorial.
Concepto: [[concepts/vector-de-soporte]]

## Ciencia de datos

**Análisis exploratorio de datos** (exploratory data analysis):
Estudio inicial de un conjunto de datos (estadísticas descriptivas, correlaciones, balance de clases) para entender las relaciones entre las características antes de elegir un modelo.
Concepto: [[concepts/analisis-exploratorio-de-datos]]

**Escalado de variables** (feature scaling):
Transformación de las variables de entrada a una escala común, por ejemplo con StandardScaler, que necesitan modelos como la regresión logística cuando las escalas de las variables son muy distintas.
Concepto: [[concepts/escalado-de-variables]]

## Estadística

**Estimación de máxima verosimilitud** (maximum likelihood estimation (MLE)):
Método que estima los parámetros θ que maximizan la probabilidad de los datos observados.
Concepto: [[concepts/estimacion-de-maxima-verosimilitud]]

**Heterocedasticidad** (heteroscedasticity):
Situación en la que la dispersión de los residuos no es constante y, por ejemplo, crece con la variable independiente.
Concepto: [[concepts/heterocedasticidad]]

**Matriz de correlación** (correlation matrix):
Matriz que organiza el coeficiente de correlación de todos los pares de variables de un conjunto de datos.
Concepto: [[concepts/matriz-de-correlacion]]

**Multicolinealidad** (multicollinearity):
Situación en la que varias variables predictoras están altamente correlacionadas entre sí.
Concepto: [[concepts/multicolinealidad]]

## Evaluación de modelos

**Área bajo la curva** (area under the ROC curve (AUC)):
Área bajo la curva ROC, que resume en un número entre 0 y 1 la capacidad de un clasificador de separar las clases en todos los umbrales.
Concepto: [[concepts/area-bajo-la-curva]]

**Curva de aprendizaje** (learning curve):
Gráfico del rendimiento de un modelo en entrenamiento y en validación en función del tamaño del conjunto de entrenamiento, usado para diagnosticar sesgo o varianza.
Concepto: [[concepts/curva-de-aprendizaje]]

**Curva ROC** (ROC curve):
Curva que dibuja, para cada umbral de decisión posible, la tasa de verdaderos positivos frente a la tasa de falsos positivos.
Concepto: [[concepts/curva-roc]]

**Desbalance de clases** (class imbalance):
Diferencia en el número de muestras de cada clase de un problema de clasificación. Obliga a evaluar con algo más que la exactitud, como la matriz de confusión y la validación cruzada estratificada.
Concepto: [[concepts/desbalance-de-clases]]

**División entrenamiento-prueba** (train-test split):
Partición de los datos en un conjunto de entrenamiento y un conjunto de prueba, por ejemplo 80/20, fijando una semilla para que el resultado sea reproducible.
Concepto: [[concepts/division-entrenamiento-prueba]]

**Error absoluto medio** (mean absolute error (MAE)):
Media de los valores absolutos de las diferencias entre los valores reales y las predicciones.
Concepto: [[concepts/error-absoluto-medio]]

**Error cuadrático medio** (mean squared error (MSE)):
Media de los cuadrados de las diferencias entre los valores reales y los predichos; es la métrica que minimiza la regresión por mínimos cuadrados.
Concepto: [[concepts/error-cuadratico-medio]]

**Error porcentual absoluto medio** (mean absolute percentage error (MAPE)):
Media, en porcentaje, del valor absoluto del error relativo de cada predicción respecto a su valor real.
Concepto: [[concepts/error-porcentual-absoluto-medio]]

**Modelo de referencia** (baseline):
Modelo más sencillo que se entrena para comparar y medir cuánto gana realmente el modelo elegido.
Concepto: [[concepts/modelo-de-referencia]]

**Pérdida logística** (log-loss):
Función de coste de la regresión logística: la entropía cruzada media entre las etiquetas reales y las probabilidades estimadas.
Concepto: [[concepts/perdida-logistica]]

**Raíz del error cuadrático medio** (root mean squared error (RMSE)):
Raíz cuadrada del error cuadrático medio, que expresa el error en las mismas unidades que la variable objetivo.
Concepto: [[concepts/raiz-del-error-cuadratico-medio]]

**Tasa de falsos positivos** (false positive rate (FPR)):
Fracción de los negativos reales que el clasificador marca por error como positivos: FP/(FP + VN).
Concepto: [[concepts/tasa-de-falsos-positivos]]

**Umbral de decisión** (decision threshold):
Valor τ a partir del cual la probabilidad predicha por un clasificador se convierte en la clase positiva.
Concepto: [[concepts/umbral-de-decision]]

**Validación cruzada** (cross-validation):
Técnica que repite el entrenamiento y la evaluación con varias particiones distintas de los datos y promedia el resultado; la variante k-fold divide el dataset en k pliegues.
Concepto: [[concepts/validacion-cruzada]]

## Optimización

**Descenso de gradiente** (gradient descent):
Método iterativo que parte de unos parámetros cualesquiera y los mueve paso a paso en sentido contrario al gradiente de la función de coste para reducirla.
Concepto: [[concepts/descenso-de-gradiente]]

**Ecuación normal** (normal equation):
Fórmula cerrada que da los coeficientes exactos de mínimos cuadrados de una regresión lineal, obtenida al derivar la función de coste, igualarla a cero y despejar.
Concepto: [[concepts/ecuacion-normal]]

**Función de coste** (cost function):
Función que resume en un único número cuánto se equivoca un modelo y que el entrenamiento minimiza.
_Avoid_: función de pérdida
Concepto: [[concepts/funcion-de-coste]]

**Multiplicador de Lagrange** (Lagrange multiplier):
Variable λ que permite optimizar una función f(x) sujeta a una restricción g(x) = 0 mediante el lagrangiano.
Concepto: [[concepts/multiplicador-de-lagrange]]

**Tasa de aprendizaje** (learning rate):
Hiperparámetro que controla el tamaño del paso del descenso de gradiente en cada actualización de los parámetros.
Concepto: [[concepts/tasa-de-aprendizaje]]

## Preprocesamiento

**Imputación** (imputation):
Relleno de los valores faltantes de un dataset con valores estimados (media, mediana, moda, constante o un modelo) en lugar de descartar las filas afectadas.
Concepto: [[concepts/imputacion]]

## Probabilidad

**Divergencia de Kullback-Leibler** (Kullback-Leibler divergence):
Medida de cuánto difiere una distribución de probabilidad Q de otra P.
Concepto: [[concepts/divergencia-de-kullback-leibler]]

## Redes neuronales

**Función softmax** (softmax):
Función que convierte un vector de puntuaciones en probabilidades de K clases que suman 1.
Concepto: [[concepts/funcion-softmax]]

**ReLU** (rectified linear unit (ReLU)):
Función de activación que devuelve el máximo entre 0 y su entrada.
Concepto: [[concepts/relu]]

## Regularización

**Regularización L1** (L1 regularization (Lasso)):
Término λ·Σ|βᵢ| que se suma a la función de coste para penalizar los coeficientes grandes; lleva coeficientes exactamente a cero y actúa como selección de variables.
Concepto: [[concepts/regularizacion-l1]]

**Regularización L2** (L2 regularization (Ridge)):
Término λ·Σβᵢ² que se suma a la función de coste para penalizar los coeficientes grandes; los encoge sin anularlos.
Concepto: [[concepts/regularizacion-l2]]
