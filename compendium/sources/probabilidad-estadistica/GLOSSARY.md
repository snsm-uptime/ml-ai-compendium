# Probabilidad y Estadística

Probabilidad, estadística descriptiva e inferencial, distribuciones, teoría de la información y métricas de evaluación de clasificadores aplicadas a la IA.

## Estadística

**Correlación** (correlation):
Covarianza normalizada al intervalo [−1, 1], que mide la relación lineal entre dos variables sin depender de sus unidades.
Concepto: [[concepts/correlacion]]

**Desviación estándar** (standard deviation):
Raíz cuadrada positiva de la varianza; mide la dispersión en las mismas unidades que la variable.
Concepto: [[concepts/desviacion-estandar]]

**Gráfico Q-Q** (Q-Q plot):
Gráfico que compara los cuantiles de una muestra con los de una distribución teórica para valorar visualmente el ajuste.
Concepto: [[concepts/grafico-q-q]]

**Prueba A/B** (A/B testing):
Experimento que compara dos variantes (A y B) de un producto para decidir si una diferencia en una métrica, como la tasa de conversión, es estadísticamente significativa.
Concepto: [[concepts/prueba-a-b]]

**Prueba de bondad de ajuste** (goodness-of-fit test):
Contraste que valida si una muestra sigue una distribución teórica concreta, con H₀: X ∼ F frente a H₁: X ≁ F.
Concepto: [[concepts/prueba-de-bondad-de-ajuste]]

**Prueba de hipótesis** (hypothesis test):
Procedimiento de inferencia que evalúa dos afirmaciones mutuamente excluyentes sobre una población, la hipótesis nula y la alternativa, a partir de una muestra.
_Avoid_: test de hipótesis
Concepto: [[concepts/prueba-de-hipotesis]]

**Valor p** (p-value):
Probabilidad de observar un resultado tan extremo como el obtenido, o más, suponiendo cierta la hipótesis nula.
_Avoid_: p-valor
Concepto: [[concepts/valor-p]]

**Z-Score** (z-score):
Transformación que estandariza una variable expresando cada valor como el número de desviaciones estándar que se aleja de la media.
Concepto: [[concepts/z-score]]

## Evaluación de modelos

**Coeficiente de determinación** (coefficient of determination):
Métrica que cuantifica la precisión de un modelo de regresión comparando la suma de errores al cuadrado de sus predicciones con la dispersión de los valores observados respecto a su media.
Concepto: [[concepts/coeficiente-de-determinacion]]

**Especificidad** (specificity):
Proporción de los casos negativos reales que el clasificador identifica como negativos.
_Avoid_: tasa de verdaderos negativos
Concepto: [[concepts/especificidad]]

**Exactitud** (accuracy):
Proporción de predicciones correctas sobre el total de predicciones de un clasificador.
Concepto: [[concepts/exactitud]]

**Fβ-Score** (F-beta score):
Generalización del F1-Score que pondera precisión y sensibilidad según un parámetro β.
Concepto: [[concepts/f-beta-score]]

**F1-Score** (F1 score):
Media armónica de la precisión y la sensibilidad de un clasificador.
Concepto: [[concepts/f1-score]]

**Matriz de confusión** (confusion matrix):
Tabla que resume las predicciones de un modelo de clasificación frente a las clases reales, con verdaderos y falsos positivos y negativos.
Concepto: [[concepts/matriz-de-confusion]]

**Precisión** (precision):
Proporción de las predicciones positivas de un clasificador que son realmente positivas.
_Avoid_: valor predictivo positivo
Concepto: [[concepts/precision]]

**Sensibilidad** (recall):
Proporción de los casos positivos reales que el clasificador detecta como positivos.
_Avoid_: tasa de verdaderos positivos
Concepto: [[concepts/sensibilidad]]

**Valor predictivo negativo** (negative predictive value):
Proporción de las predicciones negativas de un clasificador que son realmente negativas.
Concepto: [[concepts/valor-predictivo-negativo]]

## Probabilidad

**Covarianza** (covariance):
Medida de la relación lineal entre dos variables aleatorias que indica si tienden a crecer juntas (positiva) o en sentido opuesto (negativa).
Concepto: [[concepts/covarianza]]

**Distribución binomial** (binomial distribution):
Distribución discreta del número de éxitos en n ensayos independientes idénticos con dos resultados posibles y probabilidad de éxito p.
Concepto: [[concepts/distribucion-binomial]]

**Distribución de Poisson** (Poisson distribution):
Distribución discreta del número de eventos raros en un intervalo fijo de tiempo o espacio, con tasa media λ conocida.
Concepto: [[concepts/distribucion-de-poisson]]

**Distribución de probabilidad** (probability distribution):
Descripción matemática de los posibles valores que puede tomar una variable aleatoria y las probabilidades asociadas a cada uno.
_Avoid_: distribución estadística
Concepto: [[concepts/distribucion-de-probabilidad]]

**Distribución exponencial** (exponential distribution):
Distribución continua del tiempo entre eventos sucesivos de un proceso de Poisson con tasa λ.
Concepto: [[concepts/distribucion-exponencial]]

**Distribución normal** (normal distribution):
Distribución continua simétrica con forma de campana, caracterizada por su media μ y su desviación estándar σ.
_Avoid_: distribución gaussiana
Concepto: [[concepts/distribucion-normal]]

**Distribución uniforme** (uniform distribution):
Distribución que asigna la misma probabilidad (o densidad) a todos los valores posibles de una variable dentro de un intervalo o conjunto finito.
Concepto: [[concepts/distribucion-uniforme]]

**Incertidumbre** (uncertainty):
Falta de certeza o predictibilidad completa en los resultados de un evento o experimento, consecuencia natural de la variabilidad inherente del mundo real.
Concepto: [[concepts/incertidumbre]]

**Regla de la suma** (sum rule):
Regla que da la probabilidad de la unión de dos sucesos como la suma de sus probabilidades menos la de su intersección.
Concepto: [[concepts/regla-de-la-suma]]

**Regla del producto** (product rule):
Regla que da la probabilidad de la intersección de dos sucesos; para sucesos independientes es el producto de sus probabilidades.
Concepto: [[concepts/regla-del-producto]]

**Teorema central del límite** (central limit theorem):
Resultado según el cual la suma de muchos efectos pequeños, independientes y de tamaño parecido tiende a distribuirse de forma normal.
Concepto: [[concepts/teorema-central-del-limite]]

**Teorema de Bayes** (Bayes' theorem):
Teorema que relaciona la probabilidad posterior de un suceso A dado B con la probabilidad a priori de A, la verosimilitud de B dado A y la probabilidad marginal de B.
Concepto: [[concepts/teorema-de-bayes]]

**Valor esperado** (expected value):
Valor promedio que se espera de una variable aleatoria sobre todos sus posibles resultados, ponderados por sus probabilidades.
_Avoid_: expectativa
Concepto: [[concepts/valor-esperado]]

**Varianza** (variance):
Medida de la dispersión de una variable aleatoria en torno a su valor esperado, definida como la media de las desviaciones al cuadrado respecto a la media.
Concepto: [[concepts/varianza]]

## Teoría de la información

**Entropía** (entropy):
Medida de la cantidad promedio de incertidumbre o sorpresa de una variable aleatoria según su distribución de probabilidad.
Concepto: [[concepts/entropia]]

**Entropía cruzada** (cross-entropy):
Medida de la diferencia entre una distribución de probabilidad real P y una predicha Q.
_Avoid_: divergencia cruzada
Concepto: [[concepts/entropia-cruzada]]
