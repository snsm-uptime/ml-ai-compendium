# Resumen de modelos de machine learning

Resumen de estudio del apunte *Modelos de Machine Learning* (OBS Business School) y de sus cuatro notebooks: las sesiones 410.1 y 410.2 y los ejemplos de regresión logística y de árbol de decisión. Cada segmento se lee por separado; el orden sugerido va de la regresión a la elección de modelo.

## Orden de lectura

| Orden | Segmento | Prioridad | Contenido |
|-------|----------|-----------|-----------|
| 1 | [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas) | P1 | [Regresión lineal](#regresión-lineal), [función de coste](#función-de-coste), ecuación normal, [descenso de gradiente](#descenso-de-gradiente), métricas de regresión y [correlación de Pearson](#coeficiente-de-correlación-de-pearson-r) |
| 2 | [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar) | P1 | [Validación cruzada](#validación-cruzada-k-fold), regresión polinomial, [sobreajuste](#sobreajuste), [infraajuste](#infraajuste), curvas de aprendizaje y [regularización L1](#regularización-l1-lasso) y [L2](#regularización-l2-ridge) |
| 3 | [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad) | P1 | Sigmoide, log-loss, entrenamiento paso a paso, umbral de decisión, [curva ROC](#curva-roc) y [AUC](#auc) |
| 4 | [04 Árboles de decisión](#árboles-de-decisión-preguntas-que-separan-clases) | P2 | [Impureza de Gini](#impureza-de-gini-1), [ganancia de información](#ganancia-de-información), construcción del árbol y poda |
| 5 | [05 Ensambles](#ensambles-muchos-modelos-mejor-que-uno) | P2 | Random Forest y bagging, error out-of-bag, boosting y stacking, imputación de datos faltantes |
| 6 | [06 Máquinas de vectores de soporte](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) | P2 | Hiperplano y margen, truco del kernel, parámetros $C$ y $\gamma$ |
| 7 | [07 Elección de modelo](#elección-de-modelo) | P3 | Cuándo usar cada modelo |

Material de consulta:

- [Glosario de conceptos](#glosario-de-conceptos): una nota por cada término de la sección *Modelos de machine learning* de GLOSSARY.md.
- [08 Glosario de notación](#glosario-de-notación): cada símbolo de las fórmulas con su nombre en español.
- [09 Discrepancias del material](#discrepancias-del-material): lugares donde el apunte y los notebooks no coinciden con el glosario o entre sí.
- [10 Comprobación final](#comprobación-final): preguntas mixtas de todos los segmentos.

## Cómo está escrito cada segmento

Cada segmento sigue el mismo esquema:

1. **Definición**: qué hace el modelo o qué mide el concepto, en una o dos frases.
2. **Fórmula**: la expresión, leída en palabras, con sus símbolos.
3. **Ejemplo**: un caso numérico del apunte o de los notebooks.
4. **Cuándo usar / cuándo no usar**: el criterio para elegir el concepto.
5. **Preguntas de validación**: con respuesta oculta. Intenta resolverlas antes de abrir la respuesta.

## Convenciones

- **Terminología**: los términos siguen GLOSSARY.md. Se dice [sobreajuste](#sobreajuste) e [infraajuste](#infraajuste) (en el material, *overfitting* y *underfitting*), [impureza de Gini](#impureza-de-gini-1) y **tasa de aciertos** (en el material, *accuracy*).
- **Términos de otros temas**: **precisión**, **sensibilidad**, **F1 Score**, **entropía**, **entropía cruzada**, **covarianza** y **desviación estándar** tienen su nota en el resumen de probabilidad y estadística. Aquí se escriben en negrita, sin enlace.
- **Notación**: $\beta$ son los coeficientes de un modelo lineal, $\hat y$ la predicción, $m$ el número de observaciones, $n$ el número de variables, $\lambda$ la intensidad de la regularización y $\eta$ o $\alpha$ la [tasa de aprendizaje](#tasa-de-aprendizaje). El notebook de regresión logística escribe los coeficientes como $w$ y el término independiente como $b$.
- **Cifras**: los resultados se redondean a tres decimales, salvo que el texto indique otra cosa.
- **Código Python**: los nombres de clases y funciones son de `scikit-learn`. Son referencia para leer el código; no forman parte de la explicación matemática.

## Material de apoyo

Imágenes de la carpeta `assets/` que resumen ideas del tema:

- ![Underfitting and Overfitting](<assets/Underfitting and Overfitting.png>)
  Infraajuste, sobreajuste y buen ajuste: sesgo alto y varianza baja frente a sesgo bajo y varianza alta. Ver [Sobreajuste e infraajuste](#sobreajuste-e-infraajuste).
- ![how-to-choose-your-regression-model](<assets/how-to-choose-your-regression-model.png>)
  Diagrama para elegir el tipo de regresión: lineal, polinomial, Lasso/Ridge o logística. Ver [Elección de modelo](#elección-de-modelo).
- ![ML Basics - Simple Linear Regression Example 1](<assets/ML Basics - Simple Linear Regression Example 1.png>)
  Regresión lineal simple de altura frente a peso, resuelta por descenso de gradiente, por mínimos cuadrados y con `LinearRegression`.
- ![25 Most Important Mathematical Definitions in Data Science](<assets/25 Most Important Mathematical Definitions in Data Science.jpeg>)
  Hoja de fórmulas: descenso de gradiente, sigmoide, correlación, MSE, MSE con L2, log-loss, SVM y regresión lineal, entre otras.

Datasets de los notebooks: `assets/nb1/insurance.csv` (coste de seguros médicos) y `assets/nb2/telecom_churn_dataset.csv` (bajas de clientes de telecomunicaciones).

## Regresión lineal: modelo, ajuste y métricas

**Prioridad: P1.** Es el modelo más simple y el punto de partida de todos los demás: la regresión polinomial, Ridge, Lasso y la logística son variantes suyas.

### Modelo y función de coste

**Definición.** La [regresión lineal](#regresión-lineal) modela la relación entre una variable objetivo $y$ y una o más variables predictoras $x$ mediante una función lineal. Entrenarla es encontrar los coeficientes que minimizan la [función de coste](#función-de-coste): la suma de los cuadrados de los residuos.

**Fórmula** (una variable):

$$
y = \beta_0 + \beta_1 x
$$

$$
J(\beta) = \sum_{i=1}^{m} \bigl(y_i - (\beta_0 + \beta_1 x_i)\bigr)^2
$$

**Lectura en palabras.** La predicción es una recta: $\beta_0$ es el valor cuando $x = 0$ y $\beta_1$ lo que sube $y$ por cada unidad de $x$. El coste suma, para cada observación, la distancia al cuadrado entre el valor real y la recta.

**Símbolos.**

- $y$: variable objetivo (la que se predice).
- $x$: variable predictora.
- $\beta_0$: intercepto.
- $\beta_1$: pendiente.
- $m$: número de observaciones.
- $y_i - (\beta_0 + \beta_1 x_i)$: residuo de la observación $i$.

**Ejemplo del apunte.** Con $x = (1, 2, 3, 4)$ e $y = (2, 4, 5.8, 7.9)$, el ajuste da $\beta_0 = 0.05$ y $\beta_1 = 1.95$. Las predicciones son $(2, 3.95, 5.9, 7.85)$ y los residuos $(0, 0.05, -0.1, 0.05)$, así que $J(\beta) = 0.015$.

**Antes de aplicarla, comprueba** que la relación es lineal, que la varianza de los residuos es constante (sin heterocedasticidad) y que los residuos se distribuyen al azar alrededor de 0 y, en lo posible, de forma aproximadamente normal (Q-Q plot).

**Cuándo usar.** Para predecir un valor numérico continuo cuando la relación con las variables es aproximadamente lineal y se quiere entender el efecto de cada variable: ventas a partir del precio, precio de una vivienda a partir de su tamaño.

**Cuándo no usar.** Si los residuos muestran una curva o se ensanchan al crecer $x$: el modelo lineal no basta. Tampoco para clasificar; para eso está la [regresión logística](#regresión-logística).

### Ecuación normal y descenso de gradiente

**Definición.** Dos caminos para encontrar los $\beta$ que minimizan $J(\beta)$. La ecuación normal da la solución exacta de una vez. El [descenso de gradiente](#descenso-de-gradiente) parte de unos $\beta$ cualesquiera y los mejora paso a paso.

**Fórmula.**

$$
\hat\beta = (X^\top X)^{-1} X^\top y
$$

$$
\beta \leftarrow \beta - \eta \, \nabla J(\beta)
$$

**Lectura en palabras.** La ecuación normal sale de derivar $J(\beta)$, igualar a cero y despejar. El descenso de gradiente mueve los coeficientes en el sentido contrario al gradiente, que es donde el coste más baja, con pasos de tamaño $\eta$.

**Símbolos.**

- $X$: matriz de variables, una fila por observación.
- $X^\top$: traspuesta de $X$.
- $\hat\beta$: coeficientes estimados.
- $\nabla J(\beta)$: gradiente del coste, el vector de sus derivadas respecto a cada $\beta$.
- $\eta$: [tasa de aprendizaje](#tasa-de-aprendizaje).

**Ejemplo.** `LinearRegression` de `scikit-learn` usa la vía exacta (mínimos cuadrados). `SGDRegressor` usa el descenso de gradiente.

**Cuándo usar.** La ecuación normal, con pocas variables: es exacta y no necesita ajustes. El descenso de gradiente, con muchas variables, y como base de modelos más complejos como las redes neuronales.

**Cuándo no usar.** La ecuación normal, cuando hay muchas variables (invertir $X^\top X$ cuesta del orden de $O(n^3)$) o cuando $X^\top X$ no es invertible porque hay variables redundantes.

### Métricas de regresión

**Definición.** Medidas de lo lejos que quedan las predicciones $\hat y$ de los valores reales $y$. El [MSE](#error-cuadrático-medio-mse) es la que minimiza la regresión por mínimos cuadrados, pero no siempre es la más informativa.

**Fórmula.**

$$
\text{MAE} = \frac{1}{m}\sum_{i=1}^{m} \lvert y_i - \hat y_i \rvert \qquad
\text{MSE} = \frac{1}{m}\sum_{i=1}^{m} (y_i - \hat y_i)^2
$$

$$
\text{RMSE} = \sqrt{\text{MSE}} \qquad
\text{MAPE} = \frac{100}{m}\sum_{i=1}^{m} \left\lvert \frac{y_i - \hat y_i}{y_i} \right\rvert
$$

$$
R^2 = 1 - \frac{\sum_i (y_i - \hat y_i)^2}{\sum_i (y_i - \bar y)^2}
$$

**Lectura en palabras.** El [MAE](#error-absoluto-medio-mae) promedia los errores en valor absoluto. El MSE promedia sus cuadrados. El [RMSE](#raíz-del-error-cuadrático-medio-rmse) es la raíz del MSE y vuelve a las unidades de $y$. El [MAPE](#error-porcentual-absoluto-medio-mape) mide el error relativo en porcentaje. El [$R^2$](#coeficiente-de-determinación-r²) es la proporción de la varianza de $y$ que explica el modelo.

**Símbolos.**

- $\hat y_i$: predicción para la observación $i$.
- $\bar y$: media de los valores reales.
- $R^2$: coeficiente de determinación, en $(-\infty, 1]$.

**Ejemplo del apunte.** Con la recta $\hat y = 0.05 + 1.95x$ sobre $y = (2, 4, 5.8, 7.9)$: MAE $= 0.05$, MSE $= 0.00375$, RMSE $\approx 0.061$, MAPE $\approx 0.90\,\%$ y $R^2 \approx 0.999$.

**Cuándo usar.**

- MAE: cuando hay valores atípicos que no deben dominar la evaluación. Crece linealmente con el error.
- MSE o RMSE: cuando los errores grandes son especialmente graves. Crecen cuadráticamente. El RMSE se lee en las unidades de $y$.
- MAPE: cuando importa el error relativo o $y$ varía en órdenes de magnitud.
- $R^2$: para comparar con el modelo que predice siempre la media. $R^2 = 1$ es ajuste perfecto y $R^2 = 0$ equivale a predecir la media.

**Cuándo no usar.** El MAPE, si algún $y_i$ vale 0 o está cerca de 0: la división se dispara. Un $R^2$ alto en entrenamiento no garantiza que el modelo generalice: hay que medirlo con datos no vistos.

### Correlación de Pearson

**Definición.** El [coeficiente de correlación de Pearson](#coeficiente-de-correlación-de-pearson-r) $r$ resume en un número entre $-1$ y $1$ la fuerza y el sentido de la relación lineal entre dos variables. Es la **covarianza** normalizada por la **desviación estándar** de cada variable, así que no depende de la escala.

**Fórmula.**

$$
r = \frac{\sum_{i=1}^{n} (x_i - \bar x)(y_i - \bar y)}{\sqrt{\sum_{i=1}^{n} (x_i - \bar x)^2}\,\sqrt{\sum_{i=1}^{n} (y_i - \bar y)^2}}
$$

**Lectura en palabras.** El numerador mide si $x$ e $y$ se alejan de su media en el mismo sentido. El denominador lo divide por la dispersión de cada variable, para que el resultado no cambie al pasar de centímetros a metros.

**Símbolos.**

- $x_i$, $y_i$: valores de cada variable en la observación $i$.
- $\bar x$, $\bar y$: medias de cada variable.
- $r = 1$: relación lineal positiva perfecta. $r = -1$: negativa perfecta. $r = 0$: sin relación lineal.

**Ejemplo del apunte.** Con $x = (1, 2, 3, 4)$ e $y = (2, 4, 5.8, 7.9)$, $r \approx 0.9996$. En el dataset `insurance.csv`, la variable con mayor correlación con el coste del seguro (`charges`) es `smoker`, con $r \approx 0.79$, muy por encima de la edad o del IMC.

**Usos en machine learning.** Matriz de correlación (un $r$ por cada par de variables) para el análisis exploratorio, selección de variables (quitar una de dos muy correlacionadas) y detección de multicolinealidad.

**Cuándo usar.** Para medir una relación lineal entre dos variables continuas.

**Cuándo no usar.** Si la relación es curva: usa correlaciones de rangos (Spearman o Kendall). Si hay valores atípicos: un solo punto alejado puede mover $r$. Y nunca para concluir causalidad: dos variables pueden correlacionar porque ambas dependen de una tercera.

### Interpretación de coeficientes

**Definición.** En un modelo lineal $\hat y = \beta_0 + \sum_j \beta_j x_j$, el coeficiente $\beta_j$ es el cambio esperado en $\hat y$ cuando $x_j$ aumenta una unidad y el resto de variables se mantienen constantes.

**Fórmula** (estandarización previa):

$$
z_j = \frac{x_j - \bar x_j}{s_j}
$$

**Lectura en palabras.** A cada variable se le resta su media y se divide por su **desviación estándar**. Todas quedan con media 0 y desviación 1, y sus coeficientes pasan a ser comparables.

**Símbolos.**

- $\beta_j$: coeficiente de la variable $j$.
- $\bar x_j$, $s_j$: media y desviación estándar de la variable $j$.
- $z_j$: variable estandarizada.

**Ejemplo del notebook.** En `insurance.csv`, la edad está en años, el IMC en $\text{kg}/\text{m}^2$ y `smoker` es 0 o 1. Sin estandarizar, sus coeficientes no se pueden comparar. Tras estandarizar con `StandardScaler`, domina con diferencia `smoker`; la edad y el IMC suman, pero con mucho menos peso.

**Cuándo usar.** Para saber qué variable influye más en la predicción: estandariza, vuelve a entrenar y compara los $\lvert \beta_j \rvert$.

**Cuándo no usar.** No compares coeficientes en bruto de variables con escalas distintas. Si dos variables están muy correlacionadas (multicolinealidad), sus coeficientes pueden salir grandes y de signo opuesto: la regularización los estabiliza.

### Preguntas de validación

**1. (Aplicar)** Con $x = (1, 2, 3, 4)$, la recta ajustada es $\hat y = 0.05 + 1.95x$ y los valores reales son $y = (2, 4, 5.8, 7.9)$. ¿Cuánto valen el MAE y el MSE?

<details>
<summary>Respuesta</summary>

Las predicciones son $(2, 3.95, 5.9, 7.85)$ y los residuos $(0, 0.05, -0.1, 0.05)$. MAE $= (0 + 0.05 + 0.1 + 0.05)/4 = 0.05$. MSE $= (0 + 0.0025 + 0.01 + 0.0025)/4 = 0.00375$.

</details>

**2. (Conocer)** ¿Por qué el RMSE es más fácil de interpretar que el MSE?

<details>
<summary>Respuesta</summary>

Porque está en las mismas unidades que $y$. El MSE está en unidades al cuadrado: si $y$ son euros, el MSE son euros², y el RMSE vuelve a euros.

</details>

**3. (Elegir)** Tus datos tienen algunos valores atípicos que no quieres que dominen la evaluación. ¿Usas MAE o RMSE?

<details>
<summary>Respuesta</summary>

MAE. Penaliza los errores linealmente, mientras que el RMSE los eleva al cuadrado y un solo error grande pesa mucho más.

</details>

**4. (Elegir)** Tienes 50 000 variables. ¿Ecuación normal o descenso de gradiente?

<details>
<summary>Respuesta</summary>

Descenso de gradiente. La ecuación normal invierte $X^\top X$, que cuesta del orden de $O(n^3)$ con $n$ el número de variables, y se vuelve lenta con muchas variables.

</details>

**5. (Conocer)** Dos variables tienen $r = 0$. ¿Significa que no tienen ninguna relación?

<details>
<summary>Respuesta</summary>

No. Significa que no tienen relación **lineal**. Puede haber una relación curva, por ejemplo cuadrática, que Pearson no detecta.

</details>

## Ajuste y validación: generalizar, no memorizar

**Prioridad: P1.** Antes de elegir un modelo más complejo hay que saber medir si generaliza. Este segmento da las herramientas: validación cruzada, curvas de aprendizaje y regularización.

### Validación cruzada

**Definición.** La [validación cruzada k-fold](#validación-cruzada-k-fold) divide los datos en $k$ pliegues, entrena $k$ veces con $k - 1$ pliegues, valida cada vez con el restante y promedia las $k$ métricas. Sustituye a la partición única de entrenamiento y test, cuyo resultado depende de qué observaciones cayeron en cada lado.

**Fórmula.**

$$
\text{CV}_k(\text{modelo}) = \frac{1}{k}\sum_{i=1}^{k} m_i
$$

**Lectura en palabras.** Cada pliegue hace una vez de conjunto de validación. La métrica final es la media de las $k$ métricas obtenidas.

**Símbolos.**

- $k$: número de pliegues. Valores típicos: 5 o 10.
- $\mathcal{D}_i$: pliegue $i$.
- $m_i$: métrica calculada cuando $\mathcal{D}_i$ es el de validación.

**Ejemplo del notebook.** En el ejercicio del dataset *diabetes*, la validación cruzada con 5 pliegues da $R^2 \approx 0.48 \pm 0.05$, coherente con el $R^2 \approx 0.48$ del test único: la estimación es estable.

**Variantes.** Con $k = m$ (una observación por pliegue) se llama *leave-one-out*: muy costosa, útil con pocos datos. Con clases desbalanceadas se usa la versión estratificada (`StratifiedKFold`), que conserva la proporción de cada clase en cada pliegue.

**Cuándo usar.** Para estimar el rendimiento con datos no vistos y para comparar modelos: si dos tienen medias parecidas, es preferible el de menor dispersión entre pliegues.

**Cuándo no usar.** Con datos ordenados (por ejemplo, por $x$ o por tiempo) sin barajarlos antes: los pliegues serían franjas contiguas y no muestras representativas.

### Regresión polinomial

**Definición.** Extensión de la [regresión lineal](#regresión-lineal) para relaciones curvas: se añaden como nuevas variables las potencias $x^2, \dots, x^d$ y se ajusta una regresión lineal sobre ese espacio ampliado.

**Fórmula.**

$$
\hat y = \beta_0 + \beta_1 x + \beta_2 x^2 + \dots + \beta_d x^d
$$

**Lectura en palabras.** Sigue siendo lineal en los coeficientes $\beta$; lo que cambia son las variables, que ahora incluyen potencias de $x$.

**Símbolos.**

- $d$: grado del polinomio.
- $x^j$: potencia $j$ de la variable original.

**Ejemplo del notebook.** Sobre datos generados con una curva conocida, el grado 1 no capta la curvatura, el grado 4 sigue la tendencia sin perseguir el ruido y el grado 15 oscila entre los puntos. En el ejercicio de *diabetes*, el grado 2 lleva las 10 variables a 65, sube el $R^2$ de entrenamiento a $\approx 0.61$ y baja el de test a $\approx 0.41$.

**Cuándo usar.** Cuando los residuos de la regresión lineal muestran una curva suave.

**Cuándo no usar.** Con grados altos o con muchas variables: el número de términos crece rápido y el modelo cae en [sobreajuste](#sobreajuste).

### Sobreajuste e infraajuste

**Definición.** El [infraajuste](#infraajuste) ocurre cuando el modelo es demasiado simple para captar el patrón: sesgo alto, varianza baja, falla en entrenamiento y en datos nuevos. El [sobreajuste](#sobreajuste) ocurre cuando el modelo memoriza el ruido del entrenamiento: sesgo bajo, varianza alta, acierta en entrenamiento y falla en datos nuevos. Entre ambos está el buen ajuste, que generaliza.

**Lectura en palabras.** La analogía del notebook es un estudiante ante un examen. Infraajuste: apenas estudia y falla en todo. Sobreajuste: memoriza los ejercicios resueltos palabra por palabra y se hunde en cuanto el examen los cambia. Buen ajuste: entiende el concepto y resuelve también lo nuevo.

**Ejemplo del notebook.** Con los mismos datos ruidosos: el polinomio de grado 1 infraajusta, el de grado 4 equilibra y el de grado 15 sobreajusta, con un $R^2$ de entrenamiento altísimo y una curva que se aleja de la función real entre los puntos.

**Cómo se detecta.** Compara la métrica en entrenamiento y en datos no vistos:

- Entrenamiento alto y test bajo: sobreajuste.
- Los dos bajos: infraajuste.
- Los dos altos y próximos: buen ajuste.

**Cuándo usar.** Este diagnóstico, siempre que un modelo se va a entregar: una métrica de entrenamiento alta no garantiza que generalice.

**Cuándo no usar.** No diagnostiques con una sola partición afortunada: usa [validación cruzada](#validación-cruzada-k-fold) o curvas de aprendizaje.

### Curvas de aprendizaje

**Definición.** Gráfica de la métrica en entrenamiento y en validación a medida que crece el tamaño del conjunto de entrenamiento. Diagnostica [infraajuste](#infraajuste) o [sobreajuste](#sobreajuste) aunque no se pueda dibujar el ajuste.

**Fórmula.** Para tamaños $m_1 < m_2 < \dots < m_T$ se entrena con los primeros $m_t$ ejemplos y se calculan dos valores:

$$
\text{score}_{\text{train}}(m_t) \qquad \text{score}_{\text{val}}(m_t)
$$

**Lectura en palabras.** Se dibujan las dos métricas en función del tamaño $m_t$ y se mira hacia dónde convergen y cuánta distancia queda entre ellas.

**Símbolos.**

- $m_t$: tamaño del conjunto de entrenamiento en el paso $t$.
- $\text{score}_{\text{train}}$, $\text{score}_{\text{val}}$: métrica en entrenamiento y en validación.

**Ejemplo del notebook.** Con grado 1, las dos curvas convergen pronto a un $R^2$ bajo: sesgo alto. Con grado 15, el entrenamiento queda muy alto y la validación bastante por debajo, y la brecha se cierra al añadir datos: varianza alta.

**Cuándo usar.** Para decidir dónde invertir el siguiente esfuerzo. Si hay sesgo alto, más datos no ayudan: hace falta un modelo más expresivo (más variables, mayor grado, menos regularización). Si hay varianza alta, más datos sí ayudan, igual que más regularización o un modelo más simple. En `scikit-learn`: `learning_curve`.

**Cuándo no usar.** Con muy pocos datos: cada punto de la curva se entrena con un subconjunto aún más pequeño y la gráfica es ruido.

### Regularización L1 y L2

**Definición.** Se suma a la [función de coste](#función-de-coste) un término que penaliza los coeficientes grandes, para combatir el [sobreajuste](#sobreajuste). La [regularización L1 (Lasso)](#regularización-l1-lasso) penaliza el valor absoluto y pone coeficientes exactamente a cero. La [regularización L2 (Ridge)](#regularización-l2-ridge) penaliza el cuadrado y encoge los coeficientes sin anularlos.

**Fórmula.**

$$
J_{L1}(\beta) = J(\beta) + \lambda \sum_{i=1}^{n} \lvert \beta_i \rvert
$$

$$
J_{L2}(\beta) = J(\beta) + \lambda \sum_{i=1}^{n} \beta_i^2
$$

**Lectura en palabras.** El coste original más $\lambda$ veces el tamaño de los coeficientes. Cuanto mayor es $\lambda$, más caro sale tener coeficientes grandes.

**Símbolos.**

- $\lambda$: intensidad de la regularización. En `scikit-learn` se llama `alpha` en `Lasso` y `Ridge`, y `C` $\approx 1/\lambda$ en `LogisticRegression`.
- $n$: número de coeficientes penalizados. El intercepto no se penaliza.

**Ejemplo.** Con los datos del apunte, $x = (1, 2, 3, 4)$ e $y = (2, 4, 5.8, 7.9)$, y `alpha = 0.1`: la regresión lineal da $\beta_1 = 1.95$, Ridge $\approx 1.912$ y Lasso $= 1.87$. En la trayectoria de coeficientes del notebook, al barrer $\lambda$ de $10^{-2}$ a $10^{3}$, Ridge encoge todos suavemente y Lasso los va llevando a cero uno a uno.

**ElasticNet** combina las dos penalizaciones. Su parámetro `l1_ratio` va de 0 (como Ridge) a 1 (como Lasso). Es útil con grupos de variables correlacionadas: Lasso se queda con una y descarta las demás, ElasticNet las trata como grupo.

**Cuándo usar.** L1, cuando sospechas que muchas variables sobran y quieres una selección automática. L2, cuando todas aportan algo o hay multicolinealidad. En ambos casos, cuando hay muchas variables y el modelo sobreajusta.

**Cuándo no usar.** Cuando el modelo no sobreajusta: en el ejercicio de *diabetes*, con `alpha = 1.0` Ridge y Lasso **empeoran** el $R^2$ de test, porque la regresión lineal ya generalizaba y la penalización le quita capacidad. Tampoco sin estandarizar antes: la penalización trataría distinto a variables con escalas distintas.

### Preguntas de validación

**1. (Elegir)** Un polinomio de grado 2 sube el $R^2$ de entrenamiento a 0.61 y baja el de test de 0.48 a 0.41. ¿Qué diagnóstico das y qué modelo entregas?

<details>
<summary>Respuesta</summary>

[Sobreajuste](#sobreajuste): entrenamiento sube y test baja. Entregas el modelo lineal, que generaliza mejor con menos complejidad.

</details>

**2. (Conocer)** En una curva de aprendizaje, las dos curvas convergen pronto a un valor bajo. ¿Conseguir más datos ayudará?

<details>
<summary>Respuesta</summary>

No. Es sesgo alto ([infraajuste](#infraajuste)): el modelo es demasiado simple. Hace falta un modelo más expresivo o menos regularización.

</details>

**3. (Elegir)** Tienes 200 variables y sospechas que solo 15 son útiles. ¿Lasso o Ridge?

<details>
<summary>Respuesta</summary>

Lasso. La penalización $\lambda \sum \lvert \beta_i \rvert$ lleva coeficientes exactamente a cero y actúa como selección automática de variables. Ridge los encoge pero los conserva todos.

</details>

**4. (Aplicar)** Validación cruzada con $k = 5$ da los $R^2$ $(0.42, 0.50, 0.47, 0.53, 0.48)$. ¿Cuál es $\text{CV}_5$?

<details>
<summary>Respuesta</summary>

$(0.42 + 0.50 + 0.47 + 0.53 + 0.48)/5 = 2.40/5 = 0.48$.

</details>

**5. (Conocer)** ¿Qué ventaja tiene la validación cruzada frente a un único reparto entre entrenamiento y test?

<details>
<summary>Respuesta</summary>

La estimación es más estable, porque no depende de una sola partición, y aprovecha todos los datos: cada observación se usa para entrenar y, exactamente una vez, para validar.

</details>

## Regresión logística: de una puntuación a una probabilidad

**Prioridad: P1.** Es el primer modelo de clasificación del tema y reutiliza todo lo anterior: combinación lineal, función de coste, descenso de gradiente y regularización.

### Sigmoide y probabilidad

**Definición.** La [regresión logística](#regresión-logística) estima la probabilidad $p(x)$ de que una observación pertenezca a la clase positiva. Calcula una puntuación lineal $z$ y la convierte en probabilidad con la función sigmoide.

**Fórmula.**

$$
z = \beta_0 + \beta_1 x \qquad p(x) = \sigma(z) = \frac{1}{1 + e^{-z}}
$$

**Lectura en palabras.** Cada variable suma o resta puntos a favor de la clase 1 según su coeficiente. La sigmoide aplasta esa puntuación, que puede valer $-7$ o $+12$, al intervalo $(0, 1)$ sin alterar el orden.

**Símbolos.**

- $z$: puntuación lineal. En el notebook de ejemplo, $z = Xw + b$.
- $\sigma$: función sigmoide (logística).
- $p(x)$: probabilidad estimada de la clase positiva.

**Ejemplo del notebook.** Con coeficientes inventados $w = (1, 0.5)$ y $b = 0$, la primera observación da $z = -0.592$ y $p = 0.356$. Propiedades: $z = 0$ da $p = 0.5$; pasar de $z = 0$ a $z = 1$ sube la probabilidad $\approx 0.231$; a partir de $z \approx 4$ la curva se satura.

**Cuándo usar.** Clasificación binaria donde interesa la probabilidad además de la clase: riesgo de crédito, probabilidad de enfermedad, clic o compra, fraude.

**Cuándo no usar.** Cuando la frontera entre clases es claramente curva: la frontera de la regresión logística es lineal, salvo que se añadan variables transformadas.

### Log-loss

**Definición.** [Función de coste](#función-de-coste) de la regresión logística: la **entropía cruzada** media entre las etiquetas y las probabilidades estimadas, también llamada pérdida logística o *log-loss*.

**Fórmula.**

$$
J(\beta) = -\frac{1}{m}\sum_{i=1}^{m}\Bigl[y_i \log p(x_i) + (1 - y_i)\log\bigl(1 - p(x_i)\bigr)\Bigr]
$$

**Lectura en palabras.** La etiqueta actúa como interruptor. Si $y_i = 1$ solo queda $-\log p$: se quiere $p$ alta. Si $y_i = 0$ solo queda $-\log(1 - p)$: se quiere $p$ baja.

**Símbolos.**

- $y_i \in \{0, 1\}$: etiqueta real.
- $p(x_i)$: probabilidad estimada de la clase 1.
- $\log$: logaritmo natural.

**Ejemplo del notebook.** Para un caso positivo, predecir 0.9 cuesta $0.105$, predecir 0.6 cuesta $0.511$ y predecir 0.01 cuesta $4.605$. Un modelo que responde 0.5 a todo tiene pérdida $\ln 2 \approx 0.693$: es la referencia a batir.

**Cuándo usar.** Para entrenar y comparar modelos que dan probabilidades. Perdona las dudas y castiga con dureza los errores cometidos con mucha confianza.

**Cuándo no usar.** Para comunicar el rendimiento a negocio: no se lee como un porcentaje de aciertos. Úsala junto a la matriz de confusión o la [AUC](#auc).

### Entrenamiento paso a paso

**Definición.** La regresión logística no tiene solución cerrada: se entrena con [descenso de gradiente](#descenso-de-gradiente), repitiendo cuatro pasos: predicción, pérdida, gradiente y actualización.

**Fórmula.**

$$
\nabla_w L = \frac{X^\top (p - y)}{n} \qquad \frac{\partial L}{\partial b} = \frac{1}{n}\sum_{i=1}^{n} (p_i - y_i)
$$

$$
w \leftarrow w - \alpha \, \nabla_w L \qquad b \leftarrow b - \alpha \, \frac{\partial L}{\partial b}
$$

**Lectura en palabras.** El error de cada observación es $p - y$. El gradiente de cada coeficiente es la media del error multiplicado por su variable; el del término independiente, la media del error. Cada parámetro se mueve un paso $\alpha$ en sentido contrario a su gradiente.

**Símbolos.**

- $w$: coeficientes; $b$: término independiente.
- $n$: número de observaciones.
- $\alpha$: [tasa de aprendizaje](#tasa-de-aprendizaje).

**Ejemplo del notebook.** Con $w = 0$ y $b = 0$, la pérdida es $0.693$. Una sola actualización con $\alpha = 0.1$ la baja a $0.670$, y 500 iteraciones a $0.212$. Con 300 iteraciones: $\alpha = 0.01$ deja la pérdida en $0.379$, $\alpha = 0.1$ en $0.220$ y $\alpha = 1$ se estabiliza en $\approx 0.208$ en menos de 100 iteraciones.

**Regularización L2 en el bucle.** Basta con sumar $\lambda w$ al gradiente de $w$; $b$ no se penaliza. `LogisticRegression` aplica L2 por defecto con `C = 1`, que equivale a $\lambda = 1/(C \cdot n)$: con $n = 200$, $\lambda = 0.005$.

**Cuándo usar.** Para entender qué hace `fit` y para comprobar un gradiente con diferencias finitas antes de fiarse de él.

**Cuándo no usar.** No juzgues la convergencia solo por la pérdida: entre 500 y 2000 iteraciones la pérdida apenas cambia y los coeficientes sí. Con clases perfectamente separables y sin regularización, los coeficientes crecen sin límite.

### Umbral de decisión

**Definición.** El umbral $\tau$ convierte la probabilidad en clase: positivo si $p(x) \ge \tau$, negativo si no. `scikit-learn` usa $\tau = 0.5$ por defecto.

**Fórmula.**

$$
\hat y = \begin{cases} 1 & \text{si } p(x) \ge \tau \\ 0 & \text{si } p(x) < \tau \end{cases}
$$

**Lectura en palabras.** Un umbral alto exige más confianza para decir "positivo"; uno bajo es más generoso.

**Símbolos.**

- $\tau$: umbral de decisión.
- $\hat y$: clase predicha.

**Ejemplo del notebook.** Con $\tau$ alto sube la **precisión** y baja la **sensibilidad**; con $\tau$ bajo ocurre lo contrario. En detección de cáncer un **falso negativo** es mucho más grave que un **falso positivo**, así que conviene un umbral bajo. En un filtro antispam molesta más un falso positivo, así que conviene uno alto.

**Cuándo usar.** El **F1 Score** ayuda a elegir el umbral que equilibra precisión y sensibilidad, si ese equilibrio es lo que se busca.

**Cuándo no usar.** No dejes 0.5 por defecto cuando los dos errores tienen costes distintos: el umbral se elige con criterios de negocio, no con métricas neutras.

### Curva ROC y AUC

**Definición.** La [curva ROC](#curva-roc) dibuja, para cada umbral posible, la tasa de verdaderos positivos frente a la tasa de falsos positivos. La [AUC](#auc) es el área bajo esa curva y la resume en un número.

**Fórmula.**

$$
\text{TPR} = \frac{\text{VP}}{\text{VP} + \text{FN}} \qquad \text{FPR} = \frac{\text{FP}}{\text{FP} + \text{VN}}
$$

**Lectura en palabras.** TPR es la fracción de positivos reales que el modelo detecta (la **sensibilidad**). FPR es la fracción de negativos reales que marca por error como positivos. Cada umbral da un punto (FPR, TPR); unidos forman la curva.

**Símbolos.**

- VP, FN, FP, VN: verdaderos positivos, falsos negativos, falsos positivos y verdaderos negativos.
- TPR: tasa de verdaderos positivos. FPR: tasa de falsos positivos.

**Ejemplo.** Un umbral muy alto deja el punto en $(0, 0)$; uno muy bajo, en $(1, 1)$. El modelo ideal pasa por $(0, 1)$. La diagonal es un clasificador al azar. AUC $= 1$: perfecto. AUC $= 0.5$: azar. AUC $< 0.5$: peor que el azar, a menudo porque las clases están invertidas.

**Cuándo usar.** Para comparar modelos de forma global, antes de decidir el umbral de operación: la AUC no depende del umbral elegido.

**Cuándo no usar.** Para fijar el umbral final: la AUC resume todos los umbrales y no dice cuál usar.

### Preguntas de validación

**1. (Aplicar)** Una observación tiene $z = 0$. ¿Qué probabilidad le asigna la regresión logística y qué clase predice con $\tau = 0.5$?

<details>
<summary>Respuesta</summary>

$p = 1/(1 + e^{0}) = 0.5$. Como $0.5 \ge 0.5$, predice la clase positiva. El modelo no se decanta: está en la frontera de decisión.

</details>

**2. (Aplicar)** Para un caso positivo ($y = 1$), el modelo predice $p = 0.6$. ¿Cuánto vale su log-loss?

<details>
<summary>Respuesta</summary>

$-\ln(0.6) \approx 0.511$.

</details>

**3. (Elegir)** En un cribado de cáncer, ¿subes o bajas el umbral respecto a 0.5?

<details>
<summary>Respuesta</summary>

Lo bajas. Un falso negativo (no detectar la enfermedad) es mucho más grave que un falso positivo. Bajar el umbral sube la sensibilidad a costa de la precisión.

</details>

**4. (Conocer)** Un modelo tiene AUC $= 0.45$. ¿Qué indica?

<details>
<summary>Respuesta</summary>

Que es peor que el azar. Suele indicar que las clases están invertidas: invertir sus predicciones daría AUC $= 0.55$.

</details>

**5. (Aplicar)** `LogisticRegression` con `C = 1` se entrena sobre 200 observaciones. ¿A qué $\lambda$ de la regularización L2 media equivale?

<details>
<summary>Respuesta</summary>

$\lambda = 1/(C \cdot n) = 1/(1 \cdot 200) = 0.005$.

</details>

## Árboles de decisión: preguntas que separan clases

**Prioridad: P2.** Primer modelo no lineal del tema. Es la pieza con la que se construyen Random Forest y Gradient Boosting.

### Árbol de decisión

**Definición.** Un [árbol de decisión](#árbol-de-decisión-1) divide los datos con preguntas del tipo "¿es $x_j \le t$?". Cada nodo interno es una pregunta sobre una variable, cada rama una respuesta y cada hoja una predicción. Aprender el árbol es descubrir qué preguntas hacer y en qué orden.

**Lectura en palabras.** Como el juego de las "20 preguntas" o el "¿Quién es quién?": cada respuesta descarta parte de las posibilidades hasta quedarse con una.

**Ejemplo del notebook.** Con clientes descritos por edad e ingresos, el árbol muestra qué variables deciden antes la compra. `scikit-learn` calcula una importancia por variable según cuánto reduce la impureza cuando se usa para dividir.

**Propiedades.**

- Cada corte mira una sola variable, así que las regiones de decisión son rectángulos.
- No hace falta escalar las variables: la respuesta a "¿es $x_1 \le t$?" depende solo del orden de los valores.
- Sin límite de profundidad acierta casi el 100 % del entrenamiento, salvo observaciones idénticas con etiquetas distintas.

**Cuándo usar.** Datos tabulares, sobre todo cuando hay que explicar las decisiones del modelo con reglas "si ocurre esto, entonces…".

**Cuándo no usar.** Sin limitar su crecimiento: tiende al [sobreajuste](#sobreajuste). Si el problema es complejo, un solo árbol no capta todos los matices: usa un ensamble.

### Impureza de Gini

**Definición.** La [impureza de Gini](#impureza-de-gini-1) mide lo mezcladas que están las clases en un nodo. Vale 0 si todas las observaciones son de la misma clase y es máxima cuando las clases están a partes iguales.

**Fórmula.**

$$
G = 1 - \sum_{c} p_c^2
$$

En un problema binario, con $p$ la proporción de la clase 1:

$$
G = 1 - \bigl[p^2 + (1 - p)^2\bigr] = 2\,p\,(1 - p)
$$

**Lectura en palabras.** Uno menos la suma de las proporciones de cada clase al cuadrado. Es la probabilidad de equivocarse si se etiqueta al azar una observación del nodo respetando sus proporciones.

**Símbolos.**

- $p_c$: proporción de la clase $c$ en el nodo.
- $p$: proporción de la clase 1 (problema binario).

**Ejemplo del notebook.** En el nodo raíz hay 6 "Sí" y 4 "No": $G = 1 - (0.6^2 + 0.4^2) = 1 - 0.52 = 0.48$. Un nodo con el 50 % de cada clase tiene $G = 0.5$, el máximo en un problema binario. La curva es simétrica: un 10 % de la clase 1 está igual de mezclado que un 90 %.

**Cuándo usar.** Es el criterio por defecto de `DecisionTreeClassifier`. Es algo más rápido que la entropía porque no usa logaritmos.

**Cuándo no usar.** Para regresión: los árboles de regresión miden la calidad de un corte con el error cuadrático, no con la impureza de clases.

### Entropía y ganancia de información

**Definición.** La **entropía** es otra medida de impureza, basada en la teoría de la información. La [ganancia de información](#ganancia-de-información) de un corte es cuánto baja la impureza: la impureza del padre menos la media de las impurezas de los hijos, ponderada por su número de observaciones.

**Fórmula** (con entropía, como en el apunte):

$$
IG(S, A) = H(S) - \sum_{v \in \text{Valores}(A)} \frac{\lvert S_v \rvert}{\lvert S \rvert}\, H(S_v)
$$

**Lectura en palabras.** A la entropía del conjunto original se le resta la entropía de cada subconjunto que deja el atributo, pesada por su tamaño. El atributo con mayor ganancia es el elegido para dividir el nodo.

**Símbolos.**

- $S$: conjunto de observaciones del nodo.
- $A$: atributo con el que se divide.
- $\text{Valores}(A)$: valores posibles de $A$.
- $S_v$: subconjunto de $S$ en el que $A$ vale $v$.
- $H$: entropía.

**Ejemplo del notebook.** Comparando el criterio Gini y el criterio entropía con validación cruzada sobre varios datasets, las diferencias son marginales. La entropía tiende a dar divisiones algo más balanceadas.

**Cuándo usar.** `criterion="entropy"` en `DecisionTreeClassifier`, si hay un motivo teórico. En la práctica, Gini y entropía dan árboles muy parecidos.

**Cuándo no usar.** Con atributos de muchos valores distintos: la ganancia de información los favorece indebidamente. Por eso se usan a menudo la impureza de Gini o la razón de ganancia.

### Construcción del árbol

**Definición.** Construir un árbol es repetir cuatro pasos en cada nodo hasta que todos sean hojas: medir la impureza, evaluar una pregunta, buscar la mejor pregunta y dividir.

**Fórmula.**

$$
G_{\text{corte}} = \frac{n_{\text{izq}}}{n}\,G_{\text{izq}} + \frac{n_{\text{der}}}{n}\,G_{\text{der}} \qquad \text{ganancia} = G_{\text{padre}} - G_{\text{corte}}
$$

**Lectura en palabras.** La impureza de un corte es la media de la impureza de sus dos hijos, ponderada por cuántas observaciones recibe cada uno. Un hijo muy puro con 3 observaciones no compensa otro muy mezclado con 197.

**Símbolos.**

- $n$: observaciones del nodo; $n_{\text{izq}}$, $n_{\text{der}}$: las que van a cada hijo.
- $G_{\text{izq}}$, $G_{\text{der}}$: impureza de Gini de cada hijo.

**Ejemplo del notebook (200 observaciones, dos clases a partes iguales).**

1. **Impureza.** El nodo raíz tiene $G = 0.5$.
2. **Evaluar una pregunta.** El corte inventado $x_1 \le 0$ deja 84 frente a 10 a la izquierda y 16 frente a 90 a la derecha: $G_{\text{corte}} = 0.225$.
3. **Mejor pregunta.** Se prueban todos los puntos medios entre valores consecutivos: 199 por variable, 398 en total. El mejor es $x_1 \le 0.191$, con $G_{\text{corte}} = 0.180$ y ganancia $0.5 - 0.18 = 0.32$.
4. **Dividir.** Quedan dos hijos de 100 observaciones, con 90 de una clase y 10 de la otra: $G = 2 \cdot 0.9 \cdot 0.1 = 0.18$ cada uno. Cada hijo repite el proceso.

**Propiedades.** El algoritmo es voraz: elige el mejor corte en cada nodo sin mirar más adelante. Es determinista, así que dos implementaciones correctas dan el mismo árbol salvo empates; `scikit-learn` resuelve los empates con `random_state`, que conviene fijar. Un nodo se convierte en hoja cuando es puro o cuando alcanza un límite, como `max_depth`.

**Cuándo usar.** Para entender qué hace `fit` de `DecisionTreeClassifier`.

**Cuándo no usar.** No busques un gradiente: la impureza en función del umbral tiene forma de dientes de sierra y no hay pendiente suave que seguir.

### Poda

**Definición.** Formas de evitar árboles demasiado complejos. La poda a priori (*pre-pruning*) limita el crecimiento con `max_depth`. La poda a posteriori por coste-complejidad (*cost-complexity pruning*) recorta un árbol ya entrenado penalizando su número de hojas.

**Fórmula.**

$$
R_\alpha(T) = R(T) + \alpha\,\lvert T \rvert
$$

**Lectura en palabras.** El coste de un árbol es su error más $\alpha$ por cada hoja. Cuanto mayor es $\alpha$, más se castiga la complejidad y más pequeño queda el árbol.

**Símbolos.**

- $T$: árbol.
- $R(T)$: error del árbol.
- $\lvert T \rvert$: número de hojas.
- $\alpha$: parámetro de complejidad (`ccp_alpha` en `scikit-learn`).

**Ejemplo del notebook (breast cancer).** Con validación cruzada sobre `max_depth`: profundidad 1 da una tasa de aciertos $\approx 0.90$ ([infraajuste](#infraajuste)), profundidad 2 la mejor, $\approx 0.93$, y a partir de ahí no mejora. Se elige `max_depth=2`: el mismo rendimiento con un árbol más pequeño. Con la poda a posteriori, la tasa de aciertos de entrenamiento baja al aumentar $\alpha$ y la de test mejora hasta un $\alpha$ óptimo.

**Cuándo usar.** Siempre que el árbol vaya a usarse con datos nuevos. Elige la profundidad más pequeña a partir de la cual la métrica deja de mejorar.

**Cuándo no usar.** Con $\alpha$ o una profundidad tan restrictivos que el árbol pierda los cortes útiles: vuelve al infraajuste.

### Preguntas de validación

**1. (Aplicar)** Un nodo tiene 6 observaciones de la clase "Sí" y 4 de la clase "No". ¿Cuál es su impureza de Gini?

<details>
<summary>Respuesta</summary>

$G = 1 - (0.6^2 + 0.4^2) = 1 - 0.52 = 0.48$. Con la forma binaria: $2 \cdot 0.6 \cdot 0.4 = 0.48$.

</details>

**2. (Aplicar)** Un nodo de 200 observaciones ($G = 0.5$) se divide en dos hijos de 100, cada uno con 90 de una clase y 10 de la otra. ¿Cuánto vale la ganancia del corte?

<details>
<summary>Respuesta</summary>

Cada hijo: $G = 2 \cdot 0.9 \cdot 0.1 = 0.18$. Corte: $\frac{100}{200} \cdot 0.18 + \frac{100}{200} \cdot 0.18 = 0.18$. Ganancia: $0.5 - 0.18 = 0.32$.

</details>

**3. (Conocer)** ¿Por qué un árbol de decisión no necesita escalar las variables?

<details>
<summary>Respuesta</summary>

Porque cada pregunta "¿es $x_j \le t$?" depende solo del orden de los valores de una variable. Si se multiplica $x_j$ por 1000, el umbral también se multiplica, pero las observaciones de cada lado son las mismas.

</details>

**4. (Elegir)** La tasa de aciertos con validación cruzada es 0.90 con profundidad 1, 0.93 con profundidad 2 y se mantiene en torno a 0.93 hasta profundidad 10. ¿Qué profundidad eliges?

<details>
<summary>Respuesta</summary>

Profundidad 2: la más pequeña con el mejor rendimiento. Más profundidad no mejora y solo añade riesgo de [sobreajuste](#sobreajuste) y un árbol más difícil de interpretar.

</details>

**5. (Conocer)** ¿Qué hace el parámetro $\alpha$ en $R_\alpha(T) = R(T) + \alpha \lvert T \rvert$?

<details>
<summary>Respuesta</summary>

Castiga cada hoja del árbol. Al aumentarlo, la poda elimina más nodos y el árbol queda más pequeño y más fácil de interpretar.

</details>

## Ensambles: muchos modelos mejor que uno

**Prioridad: P2.** Combinar árboles da los modelos más potentes para datos tabulares. El segmento cierra con un problema práctico: los datos faltantes.

### Random Forest y bagging

**Definición.** Random Forest es un ensamble de [árboles de decisión](#árbol-de-decisión-1). Cada árbol se entrena sobre una muestra bootstrap de las observaciones y, en cada nodo, considera solo un subconjunto aleatorio de las variables. La predicción final agrega la de todos los árboles: voto mayoritario en clasificación, media en regresión.

**Fórmula** (agregación en regresión):

$$
\hat y = \frac{1}{B}\sum_{b=1}^{B} \hat y_b
$$

**Lectura en palabras.** *Bagging* (*Bootstrap Aggregating*) tiene dos pasos. Bootstrap: de un conjunto $D$ con $N$ puntos se toman $N$ muestras con reemplazo, así que $D'$ puede repetir puntos y omitir otros. Agregación: se promedian (o se votan) las predicciones de los $B$ árboles.

**Símbolos.**

- $B$: número de árboles (`n_estimators`).
- $\hat y_b$: predicción del árbol $b$.
- $D'$: muestra bootstrap de $D$.

**Ejemplo del notebook.** En un dataset simple (Iris), el bosque apenas mejora al árbol. En uno complejo (Wine), con más variables y clases que se solapan, la ventaja se nota. La importancia de variables del bosque es más estable que la de un árbol, porque promedia la de 200 árboles.

**Cuándo usar.** Problemas tabulares complejos donde se busca buen rendimiento sin mucho ajuste manual.

**Cuándo no usar.** Cuando hay que explicar cada decisión: el bosque es menos interpretable que un solo árbol. En problemas simples, un árbol basta.

### Error out-of-bag

**Definición.** Cada árbol de un Random Forest deja fuera de su muestra bootstrap cerca del 36.8 % de las observaciones. Esas observaciones *out-of-bag* (OOB) se evalúan solo con los árboles que no las vieron, y forman un conjunto de validación gratuito.

**Fórmula.**

$$
\left(1 - \frac{1}{N}\right)^{N} \xrightarrow[N \to \infty]{} e^{-1} \approx 0.368
$$

**Lectura en palabras.** La probabilidad de que una observación no salga en ninguna de las $N$ extracciones con reemplazo tiende a $e^{-1}$.

**Símbolos.**

- $N$: número de observaciones.
- OOB score: métrica calculada sobre las observaciones out-of-bag (`oob_score=True`).

**Ejemplo del notebook.** Al aumentar el número de árboles, el OOB score y la tasa de aciertos de test crecen rápido y se estabilizan hacia los 100 árboles. El OOB score sigue muy de cerca a la de test.

**Cuándo usar.** Para estimar el error de generalización de un Random Forest sin reservar datos, y para elegir cuántos árboles bastan.

**Cuándo no usar.** Con modelos que no usan bootstrap: un árbol solo o el boosting no tienen observaciones out-of-bag.

### Boosting y stacking

**Definición.** Las otras dos familias de ensambles. El boosting entrena modelos en serie y da más peso en cada iteración a las observaciones que el modelo anterior clasificó mal. El stacking entrena modelos de tipos distintos y un metamodelo que aprende a combinar sus predicciones.

**Lectura en palabras.** Bagging promedia modelos independientes entrenados en paralelo. Boosting construye cada árbol para corregir los errores de los anteriores.

**Ejemplo del notebook.** Sobre dígitos manuscritos (`load_digits`), Gradient Boosting y Random Forest dan resultados muy parecidos y superan claramente a un árbol simple. Algoritmos de boosting: AdaBoost, Gradient Boosting Machines (GBM), XGBoost y LightGBM.

**Cuándo usar.** Gradient Boosting, cuando se busca la mayor precisión posible en datos tabulares.

**Cuándo no usar.** Sin tiempo para ajustar hiperparámetros: el boosting es más sensible que Random Forest a `learning_rate`, `n_estimators` y `max_depth`, y tarda más en entrenar.

### Imputación de datos faltantes

**Definición.** Imputar es rellenar los valores faltantes (`NaN`) con un valor estimado. Los modelos de `scikit-learn` no aceptan `NaN`, y descartar filas casi siempre pierde demasiados datos.

**Mecanismos de ausencia.**

- **MCAR** (*Missing Completely At Random*): falta con la misma probabilidad en cualquier observación.
- **MAR** (*Missing At Random*): la probabilidad de que falte depende de otras variables observadas.
- **MNAR** (*Missing Not At Random*): depende del propio valor faltante, como los ingresos altos que no se declaran. Es el caso más difícil.

**Estrategias.**

- Media: datos numéricos MCAR; sensible a valores atípicos.
- Mediana: más robusta a valores atípicos y a distribuciones sesgadas.
- Moda: variables categóricas.
- Valor constante (`"Desconocido"`, $-1$): cuando la ausencia tiene significado propio.
- Modelos (k-NN, regresión, árboles): recomendados para MAR o MNAR, con mayor coste.

**Ejemplo del notebook (churn de telecomunicaciones).** Los `NaN` se concentran en `Feature_12` y se reparten por todo el dataset. Un pipeline con imputación por mediana y Random Forest da una tasa de aciertos alta; la matriz de confusión muestra después qué errores comete, porque no cuesta lo mismo perder a un cliente que se iba a ir que marcar a uno fiel.

**Cuándo usar.** `SimpleImputer` o `KNNImputer` dentro de un `Pipeline`, para aplicar la misma imputación en entrenamiento y en predicción. Trata la estrategia como un hiperparámetro y elígela con validación cruzada.

**Cuándo no usar.** Si una columna tiene más del 40-50 % de `NaN`: suele ser mejor eliminarla. Con datos MNAR, una imputación ingenua sesga el modelo.

### Preguntas de validación

**1. (Conocer)** ¿Qué dos fuentes de azar usa un Random Forest al entrenar cada árbol?

<details>
<summary>Respuesta</summary>

Una muestra bootstrap de las observaciones (con reemplazo) y un subconjunto aleatorio de variables en cada nodo.

</details>

**2. (Aplicar)** ¿Qué fracción de las observaciones queda fuera de una muestra bootstrap cuando $N$ es grande?

<details>
<summary>Respuesta</summary>

$(1 - 1/N)^N \to e^{-1} \approx 0.368$, es decir, cerca del 36.8 %. Con $N = 200$ ya da $0.367$.

</details>

**3. (Elegir)** Quieres la mayor precisión posible en datos tabulares y tienes tiempo para ajustar hiperparámetros. ¿Random Forest o Gradient Boosting?

<details>
<summary>Respuesta</summary>

Gradient Boosting. Corrige en serie los errores de los árboles anteriores y suele ser más potente, a cambio de ser más sensible a los hiperparámetros.

</details>

**4. (Elegir)** Una variable de ingresos tiene valores atípicos y un 8 % de `NaN` que parecen MCAR. ¿Media o mediana?

<details>
<summary>Respuesta</summary>

Mediana: es robusta a los valores atípicos, que desplazarían la media.

</details>

**5. (Conocer)** ¿Por qué no basta la tasa de aciertos para evaluar un modelo de churn?

<details>
<summary>Respuesta</summary>

Porque no dice qué errores comete. Un **falso negativo** (no detectar a un cliente que se va) no cuesta lo mismo que un **falso positivo**. La matriz de confusión separa los dos.

</details>

## Máquinas de vectores de soporte: el margen más ancho

**Prioridad: P2.** Un clasificador geométrico: busca la frontera con el mayor margen y, con un kernel, la curva.

### Hiperplano y margen

**Definición.** Una [máquina de vectores de soporte (SVM)](#máquina-de-vectores-de-soporte-svm) busca, entre todos los hiperplanos que separan dos clases, el que maximiza el margen: la distancia a los puntos más cercanos de cada clase. Esos puntos son los vectores de soporte.

**Fórmula.**

$$
f(\mathbf{x}) = \mathbf{w}^\top \mathbf{x} + b = 0
$$

$$
\min_{\mathbf{w},\, b} \; \frac{1}{2}\lVert \mathbf{w} \rVert^2 \quad \text{s.a.} \quad y_i\,(\mathbf{w}^\top \mathbf{x}_i + b) \ge 1 \;\; \forall i
$$

**Lectura en palabras.** El hiperplano es el conjunto de puntos donde $f$ vale 0. Exigir $y_i f(\mathbf{x}_i) \ge 1$ obliga a cada punto a quedar en su lado y fuera del margen. El margen mide $2/\lVert \mathbf{w} \rVert$, así que maximizarlo equivale a minimizar $\lVert \mathbf{w} \rVert$.

**Símbolos.**

- $\mathbf{w}$: vector normal al hiperplano; $b$: término independiente.
- $y_i \in \{-1, +1\}$: etiqueta de la observación $i$.
- $2/\lVert \mathbf{w} \rVert$: anchura del margen.

**Ejemplo del notebook.** Con las dos primeras clases de Iris y dos variables (largo y ancho del sépalo), la SVM lineal separa bien las clases, y el gráfico marca el hiperplano, los márgenes y los vectores de soporte. Otro ejemplo separa tumores malignos y benignos de *breast cancer* con el radio medio y la textura media.

**Cuándo usar.** Clases con separación aproximadamente lineal, datasets pequeños o medianos.

**Cuándo no usar.** Con datasets muy grandes: pierde eficiencia. Sin estandarizar: se basa en distancias.

### Truco del kernel

**Definición.** Un kernel $K(\mathbf{x}, \mathbf{x}')$ mide la similitud entre dos observaciones. Al sustituir el producto escalar de la SVM por un kernel, el modelo traza fronteras curvas sin cambiar el algoritmo: funciona como si llevara los datos a un espacio donde sí son separables por un hiperplano, sin calcular esa transformación.

**Fórmula** (ejemplo del apunte):

$$
x \mapsto (x, x^2)
$$

**Lectura en palabras.** En el apunte, dos puntos en una recta, $x = 2$ (azul) y $x = 3$ (rojo), pasan a $(2, 4)$ y $(3, 9)$: en el plano transformado se separan con una recta. El kernel consigue ese efecto sin construir las nuevas coordenadas.

**Símbolos.**

- $K(\mathbf{x}, \mathbf{x}')$: kernel, similitud entre $\mathbf{x}$ y $\mathbf{x}'$.

**Kernels habituales.**

| Kernel | Frontera | Cuándo usarlo |
|--------|----------|---------------|
| Lineal | Recta | Muchas variables y clases bien separadas |
| Polinómico | Curva polinómica | Se intuye una relación polinómica |
| RBF (gaussiano) | Curva flexible y local | Por defecto, cuando no se conoce la forma de la frontera |

**Ejemplo del notebook.** Sobre datos con forma de dos lunas, el kernel lineal no separa las clases, el polinómico lo consigue de forma forzada y el RBF se adapta a la curva con una tasa de aciertos muy superior.

**Cuándo usar.** El RBF, cuando la frontera es curva y no se conoce su forma. Es el kernel por defecto de `SVC`.

**Cuándo no usar.** Con datasets grandes: el coste computacional crece mucho con el número de observaciones.

### Parámetros C y gamma

**Definición.** $C$ controla cuánto se penalizan los puntos del lado equivocado del margen. $\gamma$ controla la escala de la similitud en el kernel RBF (o polinómico): lo lejos que llega la influencia de cada vector de soporte.

**Lectura en palabras.**

- $C$ alto: margen estrecho que tolera pocos errores; riesgo de [sobreajuste](#sobreajuste).
- $C$ bajo: margen ancho que tolera más errores; mejor generalización, peor clasificación cerca de la frontera.
- $\gamma$ pequeño: cada vector de soporte influye lejos; frontera suave, riesgo de [infraajuste](#infraajuste).
- $\gamma$ grande: cada vector influye solo en su entorno; frontera que se retuerce, riesgo de sobreajuste.

**Símbolos.**

- $C$: penalización de los errores de margen (parámetro `C`).
- $\gamma$: escala del kernel RBF (parámetro `gamma`).

**Ejemplo del notebook (dos lunas, kernel RBF).** $C = 0.1$: frontera suave con varios puntos mal clasificados. $C = 1$: equilibrio. $C = 100$: frontera muy compleja que se ajusta a cada punto. Con $C = 1$ fijo: $\gamma = 0.1$ da una frontera casi lineal, $\gamma = 1$ se adapta a la luna y $\gamma = 10$ dibuja "burbujas" alrededor de los puntos.

**Cuándo usar.** Ajusta $C$ y $\gamma$ juntos con `GridSearchCV`, que prueba combinaciones con validación cruzada: interactúan fuertemente. Estandariza antes con `StandardScaler`.

**Cuándo no usar.** No los ajustes por separado ni mirando solo la tasa de aciertos de entrenamiento.

**Otros aspectos.** La SVM es binaria por definición; `scikit-learn` la extiende a varias clases con esquemas *One-vs-One* o *One-vs-Rest*. Para regresión existe `SVR`.

### Preguntas de validación

**1. (Aplicar)** Un hiperplano tiene $\lVert \mathbf{w} \rVert = 4$. ¿Cuánto mide el margen?

<details>
<summary>Respuesta</summary>

$2/\lVert \mathbf{w} \rVert = 2/4 = 0.5$.

</details>

**2. (Conocer)** ¿Por qué maximizar el margen equivale a minimizar $\frac{1}{2}\lVert \mathbf{w} \rVert^2$?

<details>
<summary>Respuesta</summary>

Porque el margen mide $2/\lVert \mathbf{w} \rVert$: crece cuando $\lVert \mathbf{w} \rVert$ decrece. Minimizar el cuadrado (con el factor $\tfrac12$) da el mismo $\mathbf{w}$ y es más cómodo de derivar.

</details>

**3. (Elegir)** Las clases tienen forma de lunas entrelazadas y no conoces la forma de la frontera. ¿Qué kernel usas?

<details>
<summary>Respuesta</summary>

RBF. Crea fronteras curvas, flexibles y locales, y es la opción por defecto cuando no se conoce la forma de la frontera.

</details>

**4. (Elegir)** Con kernel RBF, la frontera dibuja burbujas alrededor de cada punto. ¿Subes o bajas $\gamma$?

<details>
<summary>Respuesta</summary>

Lo bajas. Un $\gamma$ grande hace que cada vector de soporte influya solo en su entorno, y el modelo sobreajusta.

</details>

## Elección de modelo

**Prioridad: P3.** Cierra las dos sesiones: no hay un algoritmo óptimo para todo, y la elección depende de la relación entre variables, el tamaño de los datos, la interpretabilidad y las restricciones de cómputo.

### Cuándo usar cada modelo

**Definición.** Guía para elegir entre los modelos del tema según el tipo de problema y los datos.

**Primero, el tipo de problema** (diagrama de `assets/how-to-choose-your-regression-model.png`):

1. ¿El objetivo es una clase binaria? [Regresión logística](#regresión-logística).
2. ¿Es un número y la relación es lineal? [Regresión lineal](#regresión-lineal).
3. ¿La relación es curva? Regresión polinomial.
4. ¿Hay muchas variables o multicolinealidad? Lasso o Ridge.

**Después, el modelo** (tabla del notebook 410.2):

| Modelo | Idea | Cuándo usar | Limitación |
|--------|------|-------------|------------|
| Regresión lineal, Ridge, Lasso | Combinación lineal de las variables | Relación aproximadamente lineal; interesa el efecto de cada variable | No capta relaciones muy no lineales |
| Regresión polinomial | Lineal con potencias de $x$ | Curvatura suave | Sobreajusta al subir el grado |
| Regresión logística | Probabilidad con una sigmoide | Clasificación binaria con probabilidad | Frontera lineal |
| Árbol de decisión | Reglas "si…, entonces…" | Datos tabulares; decisiones explicables | Memoriza si no se limita la profundidad |
| Random Forest | Muchos árboles en paralelo | Problemas tabulares complejos con poco ajuste | Menos interpretable |
| Gradient Boosting | Árboles en serie que corrigen errores | Máxima precisión en datos tabulares | Más hiperparámetros y entrenamiento más lento |
| SVM lineal | Frontera lineal de margen máximo | Separación casi lineal; datos pequeños o medianos | Pierde eficiencia con muchos datos |
| SVM con kernel RBF | Fronteras curvas y flexibles | Clases con formas complejas | Coste alto en datos grandes |

**Ejemplo del notebook (diabetes).** Regresión lineal, Ridge y Lasso con `alpha = 0.1` dan $R^2 \approx 0.48$; con `alpha = 1.0` empeoran; el polinomio de grado 2 sobreajusta. Se entrega la regresión lineal (o una Ridge o Lasso suave): rinde igual, generaliza y se interpreta fácil.

**Cuándo usar.** Empieza siempre por un modelo de referencia sencillo, evaluado con datos no vistos, y pasa a uno más complejo solo si mejora en validación.

**Cuándo no usar.** No elijas por la métrica de entrenamiento: el mejor modelo equilibra ajuste, complejidad y capacidad de generalización.

### Preguntas de validación

**1. (Elegir)** Debes explicar a un comité por qué se rechaza cada solicitud de crédito. ¿Árbol de decisión o Random Forest?

<details>
<summary>Respuesta</summary>

Árbol de decisión: sus reglas se leen directamente. Random Forest suele rendir más, pero combina cientos de árboles y no da una regla única.

</details>

**2. (Elegir)** Quieres predecir el precio de una vivienda y la relación con el tamaño es aproximadamente lineal. ¿Qué modelo pruebas primero?

<details>
<summary>Respuesta</summary>

Regresión lineal. Es el modelo de referencia; solo si los residuos muestran una curva pasas a la polinomial.

</details>

**3. (Elegir)** Dos modelos dan el mismo $R^2$ en validación cruzada; uno es una regresión lineal y otro un polinomio de grado 2. ¿Cuál entregas?

<details>
<summary>Respuesta</summary>

La regresión lineal: el mismo rendimiento con menos complejidad, menos riesgo de [sobreajuste](#sobreajuste) y una interpretación más sencilla.

</details>

## Glosario de conceptos

Una nota por cada término de GLOSSARY.md que usa este tema, con su definición, fórmula, ejemplo y criterio de uso. Cada término del resumen enlaza a su nota.

### Modelos de machine learning

- [Impureza de Gini](#impureza-de-gini-1)
- [Ganancia de información](#ganancia-de-información)
- [Árbol de decisión](#árbol-de-decisión-1)
- [Regresión lineal](#regresión-lineal)
- [Regresión logística](#regresión-logística)
- [Descenso de gradiente](#descenso-de-gradiente)
- [Tasa de aprendizaje](#tasa-de-aprendizaje)
- [Función de coste](#función-de-coste)
- [Sobreajuste](#sobreajuste)
- [Infraajuste](#infraajuste)
- [Regularización L1 (Lasso)](#regularización-l1-lasso)
- [Regularización L2 (Ridge)](#regularización-l2-ridge)
- [Error absoluto medio (MAE)](#error-absoluto-medio-mae)
- [Error cuadrático medio (MSE)](#error-cuadrático-medio-mse)
- [Raíz del error cuadrático medio (RMSE)](#raíz-del-error-cuadrático-medio-rmse)
- [Error porcentual absoluto medio (MAPE)](#error-porcentual-absoluto-medio-mape)
- [Coeficiente de determinación (R²)](#coeficiente-de-determinación-r²)
- [Coeficiente de correlación de Pearson (r)](#coeficiente-de-correlación-de-pearson-r)
- [Validación cruzada k-fold](#validación-cruzada-k-fold)
- [Máquina de vectores de soporte (SVM)](#máquina-de-vectores-de-soporte-svm)
- [Curva ROC](#curva-roc)
- [AUC](#auc)

### Impureza de Gini

**Categoría:** Modelos de machine learning

#### Definición

Medida de la mezcla de clases en un nodo: G = 1 − Σ p_c². En problemas binarios, G = 2p(1 − p).

#### Fórmula

$$
G = 1 - \sum_{c} p_c^2 \qquad \text{(binario: } G = 2\,p\,(1 - p)\text{)}
$$

Símbolos:

- $p_c$: proporción de la clase $c$ en el nodo.
- $p$: proporción de la clase 1 en un problema binario.

#### Cómo se lee

Uno menos la suma de las proporciones al cuadrado. Es la probabilidad de equivocarse al etiquetar al azar una observación del nodo respetando sus proporciones: 0 en un nodo puro, 0.5 como máximo con dos clases.

#### Ejemplo

Nodo con 6 "Sí" y 4 "No": $G = 1 - (0.6^2 + 0.4^2) = 0.48$.

#### Cuándo usar

Para medir la calidad de los cortes de un árbol de clasificación. Es el criterio por defecto de `DecisionTreeClassifier`.

#### Cuándo no usar

En árboles de regresión, que miden los cortes con el error cuadrático.

#### Ver también

- [Ganancia de información](#ganancia-de-información)
- [Árbol de decisión](#árbol-de-decisión-1)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [04 Árboles de decisión](#árboles-de-decisión-preguntas-que-separan-clases)
- [08 Glosario de notación](#glosario-de-notación)
- [09 Discrepancias del material](#discrepancias-del-material)

### Ganancia de información

**Categoría:** Modelos de machine learning

#### Definición

Reducción de la impureza que produce un corte: G_padre − G_corte, donde G_corte es la media de las impurezas de los hijos ponderada por el número de observaciones de cada uno.

#### Fórmula

$$
\text{ganancia} = G_{\text{padre}} - \Bigl(\frac{n_{\text{izq}}}{n} G_{\text{izq}} + \frac{n_{\text{der}}}{n} G_{\text{der}}\Bigr)
$$

Con entropía, como en el apunte: $IG(S, A) = H(S) - \sum_{v} \frac{\lvert S_v \rvert}{\lvert S \rvert} H(S_v)$.

#### Cómo se lee

La impureza del nodo padre menos la media de la impureza de los hijos, ponderada por el número de observaciones de cada hijo.

#### Ejemplo

Nodo raíz con $G = 0.5$ dividido en dos hijos de 100 observaciones con $G = 0.18$ cada uno: ganancia $= 0.5 - 0.18 = 0.32$.

#### Cuándo usar

Para elegir, en cada nodo, el corte que más reduce la impureza.

#### Cuándo no usar

Con atributos de muchos valores distintos: la ganancia con entropía los favorece indebidamente.

#### Ver también

- [Impureza de Gini](#impureza-de-gini-1)
- [Árbol de decisión](#árbol-de-decisión-1)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [04 Árboles de decisión](#árboles-de-decisión-preguntas-que-separan-clases)
- [08 Glosario de notación](#glosario-de-notación)

### Árbol de decisión

**Categoría:** Modelos de machine learning

#### Definición

Modelo que divide los datos con cortes sobre una variable y un umbral hasta llegar a las hojas.

#### Fórmula

No tiene una fórmula cerrada. Cada nodo aplica un corte $x_j \le t$ elegido por la mayor [ganancia de información](#ganancia-de-información).

#### Cómo se lee

Una cadena de preguntas de sí o no sobre una variable cada vez, hasta llegar a una hoja con la predicción.

#### Ejemplo

Con 200 observaciones, la primera pregunta es "¿es $x_1 \le 0.191$?" y baja la impureza de 0.5 a 0.18. Con profundidad 3, el árbol acierta el 94.5 % del entrenamiento.

#### Cuándo usar

Datos tabulares cuando hay que explicar las decisiones con reglas.

#### Cuándo no usar

Sin limitar su profundidad o sin poda: tiende al [sobreajuste](#sobreajuste).

#### Ver también

- [Impureza de Gini](#impureza-de-gini-1)
- [Ganancia de información](#ganancia-de-información)

#### Aparece en

- [04 Árboles de decisión](#árboles-de-decisión-preguntas-que-separan-clases)
- [05 Ensambles](#ensambles-muchos-modelos-mejor-que-uno)

### Regresión lineal

**Categoría:** Modelos de machine learning

#### Definición

Modelo y = β0 + β1·x que estima los parámetros que minimizan la suma de los cuadrados de los residuos.

#### Fórmula

$$
y = \beta_0 + \beta_1 x \qquad J(\beta) = \sum_{i=1}^{m} \bigl(y_i - (\beta_0 + \beta_1 x_i)\bigr)^2
$$

#### Cómo se lee

Una recta con intercepto $\beta_0$ y pendiente $\beta_1$, elegida para que la suma de los residuos al cuadrado sea mínima.

#### Ejemplo

Con $x = (1, 2, 3, 4)$ e $y = (2, 4, 5.8, 7.9)$: $\hat y = 0.05 + 1.95x$.

#### Cuándo usar

Predecir un número cuando la relación es aproximadamente lineal y se quiere interpretar el efecto de cada variable.

#### Cuándo no usar

Relaciones curvas, residuos con patrón o clasificación.

#### Ver también

- [Función de coste](#función-de-coste)
- [Error cuadrático medio (MSE)](#error-cuadrático-medio-mse)
- [Coeficiente de determinación (R²)](#coeficiente-de-determinación-r²)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)
- [07 Elección de modelo](#elección-de-modelo)

### Regresión logística

**Categoría:** Modelos de machine learning

#### Definición

Modelo para clasificación binaria que estima p(x) = 1 / (1 + e^−(β0 + β1·x)) y se entrena con coste de entropía cruzada.

#### Fórmula

$$
p(x) = \frac{1}{1 + e^{-(\beta_0 + \beta_1 x)}}
$$

#### Cómo se lee

La sigmoide convierte la puntuación lineal $\beta_0 + \beta_1 x$ en una probabilidad entre 0 y 1. Se entrena minimizando la log-loss.

#### Ejemplo

Con $z = -0.592$, $p = 0.356$: con umbral 0.5 predice la clase 0.

#### Cuándo usar

Clasificación binaria cuando interesa la probabilidad además de la clase.

#### Cuándo no usar

Fronteras claramente curvas, salvo que se añadan variables transformadas.

#### Ver también

- [Descenso de gradiente](#descenso-de-gradiente)
- [Curva ROC](#curva-roc)
- [AUC](#auc)

#### Aparece en

- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad)
- [07 Elección de modelo](#elección-de-modelo)

### Descenso de gradiente

**Categoría:** Modelos de machine learning

#### Definición

Método iterativo que mueve los parámetros en sentido contrario al gradiente del coste: β ← β − η∇J(β).

#### Fórmula

$$
\beta \leftarrow \beta - \eta\, \nabla J(\beta)
$$

#### Cómo se lee

Mueve los parámetros un paso de tamaño $\eta$ en el sentido contrario al gradiente, que es donde el coste baja más.

#### Ejemplo

En la regresión logística del notebook, una actualización con $\eta = 0.1$ baja la pérdida de 0.693 a 0.670.

#### Cuándo usar

Cuando no hay solución cerrada (regresión logística) o hay demasiadas variables para la ecuación normal.

#### Cuándo no usar

Con pocas variables en una regresión lineal: la ecuación normal da la solución exacta sin elegir $\eta$.

#### Ver también

- [Tasa de aprendizaje](#tasa-de-aprendizaje)
- [Función de coste](#función-de-coste)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad)

### Tasa de aprendizaje

**Categoría:** Modelos de machine learning

#### Definición

Tamaño η del paso que da el descenso de gradiente en cada iteración.

#### Fórmula

$\eta$ (o $\alpha$) en $\beta \leftarrow \beta - \eta\, \nabla J(\beta)$.

#### Cómo se lee

El tamaño de cada paso del descenso de gradiente.

#### Ejemplo

Tras 300 iteraciones: $\eta = 0.01$ deja la pérdida en 0.379, $\eta = 0.1$ en 0.220 y $\eta = 1$ la estabiliza en ≈ 0.208.

#### Cuándo usar

Ajústala viendo la pérdida por iteración: debe bajar de forma estable.

#### Cuándo no usar

Valores demasiado grandes: la pérdida oscila o sube.

#### Ver también

- [Descenso de gradiente](#descenso-de-gradiente)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad)
- [08 Glosario de notación](#glosario-de-notación)

### Función de coste

**Categoría:** Modelos de machine learning

#### Definición

Función que mide el error del modelo y que el entrenamiento busca minimizar.

#### Fórmula

Regresión lineal: $J(\beta) = \sum_i (y_i - \hat y_i)^2$. Regresión logística: $J(\beta) = -\frac{1}{m}\sum_i \bigl[y_i \log p_i + (1 - y_i)\log(1 - p_i)\bigr]$.

#### Cómo se lee

Un único número que mide cuánto se equivoca el modelo. Entrenar es minimizarlo.

#### Ejemplo

Un clasificador que responde 0.5 a todo tiene log-loss $\ln 2 \approx 0.693$.

#### Cuándo usar

Para entrenar. La regularización le suma un término de penalización.

#### Cuándo no usar

Como métrica final para negocio: elige una métrica interpretable (RMSE, tasa de aciertos, AUC).

#### Ver también

- [Descenso de gradiente](#descenso-de-gradiente)
- [Regularización L1 (Lasso)](#regularización-l1-lasso)
- [Regularización L2 (Ridge)](#regularización-l2-ridge)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)
- [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad)
- [08 Glosario de notación](#glosario-de-notación)

### Sobreajuste

**Categoría:** Modelos de machine learning

#### Definición

Situación en la que el modelo memoriza el ruido de los datos de entrenamiento: sesgo bajo, varianza alta y mal desempeño en datos nuevos.

#### Fórmula

No tiene fórmula propia. Se detecta por la diferencia entre la métrica de entrenamiento (alta) y la de validación (baja).

#### Cómo se lee

El modelo memoriza los ejercicios resueltos en lugar de entender el concepto.

#### Ejemplo

Polinomio de grado 2 en *diabetes*: $R^2$ de entrenamiento ≈ 0.61 y de test ≈ 0.41.

#### Cuándo usar

Este diagnóstico, antes de entregar cualquier modelo.

#### Cuándo no usar

No lo confundas con un problema difícil: si entrenamiento y validación son bajos, es [infraajuste](#infraajuste).

#### Ver también

- [Infraajuste](#infraajuste)
- [Validación cruzada k-fold](#validación-cruzada-k-fold)
- [Regularización L2 (Ridge)](#regularización-l2-ridge)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)
- [04 Árboles de decisión](#árboles-de-decisión-preguntas-que-separan-clases)
- [06 Máquinas de vectores de soporte](#máquinas-de-vectores-de-soporte-el-margen-más-ancho)
- [07 Elección de modelo](#elección-de-modelo)
- [09 Discrepancias del material](#discrepancias-del-material)
- [10 Comprobación final](#comprobación-final)

### Infraajuste

**Categoría:** Modelos de machine learning

#### Definición

Situación en la que el modelo es demasiado simple para capturar el patrón: sesgo alto, varianza baja y mal desempeño tanto en entrenamiento como en datos nuevos.

#### Fórmula

No tiene fórmula propia. Se detecta porque la métrica es baja tanto en entrenamiento como en validación.

#### Cómo se lee

El modelo es demasiado simple para captar el patrón: sesgo alto, varianza baja.

#### Ejemplo

Regresión de grado 1 sobre datos curvos; árbol de profundidad 1 en *breast cancer* (tasa de aciertos ≈ 0.90).

#### Cuándo usar

Este diagnóstico cuando más datos no mejoran la curva de aprendizaje.

#### Cuándo no usar

No lo corrijas con más datos: hace falta un modelo más expresivo o menos regularización.

#### Ver también

- [Sobreajuste](#sobreajuste)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)
- [04 Árboles de decisión](#árboles-de-decisión-preguntas-que-separan-clases)
- [06 Máquinas de vectores de soporte](#máquinas-de-vectores-de-soporte-el-margen-más-ancho)
- [09 Discrepancias del material](#discrepancias-del-material)

### Regularización L1 (Lasso)

**Categoría:** Modelos de machine learning

#### Definición

Término λ·Σ|β_i| que se suma al coste y tiende a poner coeficientes exactamente a cero, como selección automática de variables.

#### Fórmula

$$
J_{L1}(\beta) = J(\beta) + \lambda \sum_{i=1}^{n} \lvert \beta_i \rvert
$$

#### Cómo se lee

El coste más $\lambda$ veces la suma de los valores absolutos de los coeficientes.

#### Ejemplo

Con `alpha = 0.1` sobre los datos del apunte, Lasso da $\beta_1 = 1.87$ frente a 1.95 sin regularizar. Con $\lambda$ creciente, los coeficientes llegan a cero uno a uno.

#### Cuándo usar

Cuando muchas variables sobran: actúa como selección automática de variables.

#### Cuándo no usar

Con grupos de variables correlacionadas: se queda con una y descarta las demás. Usa ElasticNet.

#### Ver también

- [Regularización L2 (Ridge)](#regularización-l2-ridge)
- [Sobreajuste](#sobreajuste)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)

### Regularización L2 (Ridge)

**Categoría:** Modelos de machine learning

#### Definición

Término λ·Σβ_i² que se suma al coste y encoge los coeficientes sin anularlos.

#### Fórmula

$$
J_{L2}(\beta) = J(\beta) + \lambda \sum_{i=1}^{n} \beta_i^2
$$

#### Cómo se lee

El coste más $\lambda$ veces la suma de los coeficientes al cuadrado.

#### Ejemplo

Con `alpha = 0.1` sobre los datos del apunte, Ridge da $\beta_1 \approx 1.912$. `LogisticRegression` aplica L2 por defecto con `C = 1`.

#### Cuándo usar

Cuando todas las variables aportan algo o hay multicolinealidad.

#### Cuándo no usar

Si necesitas descartar variables: Ridge no anula ningún coeficiente.

#### Ver también

- [Regularización L1 (Lasso)](#regularización-l1-lasso)
- [Sobreajuste](#sobreajuste)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)
- [09 Discrepancias del material](#discrepancias-del-material)

### Error absoluto medio (MAE)

**Categoría:** Modelos de machine learning

#### Definición

Media de |y − ŷ|. Penaliza todos los residuos por igual.

#### Fórmula

$$
\text{MAE} = \frac{1}{m}\sum_{i=1}^{m} \lvert y_i - \hat y_i \rvert
$$

#### Cómo se lee

La media de los errores en valor absoluto.

#### Ejemplo

Residuos $(0, 0.05, -0.1, 0.05)$: MAE $= 0.05$.

#### Cuándo usar

Con valores atípicos que no deben dominar la evaluación.

#### Cuándo no usar

Si los errores grandes son especialmente graves: usa MSE o RMSE.

#### Ver también

- [Error cuadrático medio (MSE)](#error-cuadrático-medio-mse)
- [Raíz del error cuadrático medio (RMSE)](#raíz-del-error-cuadrático-medio-rmse)

#### Aparece en

- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)

### Error cuadrático medio (MSE)

**Categoría:** Modelos de machine learning

#### Definición

Media de (y − ŷ)².

#### Fórmula

$$
\text{MSE} = \frac{1}{m}\sum_{i=1}^{m} (y_i - \hat y_i)^2
$$

#### Cómo se lee

La media de los errores al cuadrado. Es lo que minimiza la regresión por mínimos cuadrados.

#### Ejemplo

Residuos $(0, 0.05, -0.1, 0.05)$: MSE $= 0.00375$.

#### Cuándo usar

Cuando los errores grandes deben pesar mucho más que los pequeños.

#### Cuándo no usar

Con valores atípicos, o para comunicar el error: está en unidades al cuadrado.

#### Ver también

- [Raíz del error cuadrático medio (RMSE)](#raíz-del-error-cuadrático-medio-rmse)
- [Error absoluto medio (MAE)](#error-absoluto-medio-mae)

#### Aparece en

- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)

### Raíz del error cuadrático medio (RMSE)

**Categoría:** Modelos de machine learning

#### Definición

Raíz cuadrada del MSE. Conserva las unidades de y.

#### Fórmula

$$
\text{RMSE} = \sqrt{\frac{1}{m}\sum_{i=1}^{m} (y_i - \hat y_i)^2}
$$

#### Cómo se lee

La raíz del MSE: el error típico en las unidades de $y$.

#### Ejemplo

MSE $= 0.00375$: RMSE $\approx 0.061$.

#### Cuándo usar

Para comunicar el error en las unidades de la variable.

#### Cuándo no usar

Con valores atípicos: hereda la sensibilidad del MSE.

#### Ver también

- [Error cuadrático medio (MSE)](#error-cuadrático-medio-mse)

#### Aparece en

- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)

### Error porcentual absoluto medio (MAPE)

**Categoría:** Modelos de machine learning

#### Definición

100/m · Σ |(y − ŷ)/y|. Mide el error relativo.

#### Fórmula

$$
\text{MAPE} = \frac{100}{m}\sum_{i=1}^{m} \left\lvert \frac{y_i - \hat y_i}{y_i} \right\rvert
$$

#### Cómo se lee

El error medio en proporción al valor real, en porcentaje.

#### Ejemplo

Con los datos del apunte: MAPE $\approx 0.90\,\%$.

#### Cuándo usar

Cuando importa el error relativo o $y$ varía en órdenes de magnitud.

#### Cuándo no usar

Si algún $y_i$ vale 0 o está cerca de 0.

#### Ver también

- [Error absoluto medio (MAE)](#error-absoluto-medio-mae)

#### Aparece en

- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)

### Coeficiente de determinación (R²)

**Categoría:** Modelos de machine learning

#### Definición

Proporción de la varianza de y que explica el modelo.

#### Fórmula

$$
R^2 = 1 - \frac{\sum_i (y_i - \hat y_i)^2}{\sum_i (y_i - \bar y)^2}
$$

#### Cómo se lee

Uno menos el error del modelo dividido por el error de predecir siempre la media. Vale 1 con ajuste perfecto, 0 si equivale a la media y puede ser negativo.

#### Ejemplo

Con los datos del apunte: $R^2 \approx 0.999$. En *diabetes*, la regresión lineal da $R^2 \approx 0.48$ en test.

#### Cuándo usar

Para comparar el modelo con la referencia de predecir la media.

#### Cuándo no usar

Medido solo en entrenamiento: un $R^2$ alto no garantiza que el modelo generalice.

#### Ver también

- [Regresión lineal](#regresión-lineal)
- [Validación cruzada k-fold](#validación-cruzada-k-fold)

#### Aparece en

- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [08 Glosario de notación](#glosario-de-notación)

### Coeficiente de correlación de Pearson (r)

**Categoría:** Modelos de machine learning

#### Definición

Covarianza normalizada por las desviaciones estándar de ambas variables. r = 1 o −1 indica relación lineal perfecta; r = 0 indica ausencia de relación lineal.

#### Fórmula

$$
r = \frac{\sum_i (x_i - \bar x)(y_i - \bar y)}{\sqrt{\sum_i (x_i - \bar x)^2}\,\sqrt{\sum_i (y_i - \bar y)^2}}
$$

#### Cómo se lee

La covarianza de $x$ e $y$ dividida por el producto de sus desviaciones estándar. Va de $-1$ a $1$.

#### Ejemplo

En `insurance.csv`, `smoker` correlaciona con el coste del seguro con $r \approx 0.79$.

#### Cuándo usar

Para medir relaciones lineales, construir la matriz de correlación y detectar multicolinealidad.

#### Cuándo no usar

Relaciones curvas (usa Spearman o Kendall), datos con valores atípicos o para concluir causalidad.

#### Ver también

- [Regresión lineal](#regresión-lineal)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [01 Regresión lineal](#regresión-lineal-modelo-ajuste-y-métricas)
- [08 Glosario de notación](#glosario-de-notación)

### Validación cruzada k-fold

**Categoría:** Modelos de machine learning

#### Definición

Promedio de k métricas obtenidas al entrenar con k − 1 particiones y validar con la restante.

#### Fórmula

$$
\text{CV}_k = \frac{1}{k}\sum_{i=1}^{k} m_i
$$

#### Cómo se lee

La media de las $k$ métricas obtenidas al validar con cada pliegue tras entrenar con los otros $k - 1$.

#### Ejemplo

En *diabetes*, con $k = 5$: $R^2 \approx 0.48 \pm 0.05$.

#### Cuándo usar

Para estimar el rendimiento con datos no vistos y elegir hiperparámetros (`max_depth`, $\lambda$, $C$, $\gamma$).

#### Cuándo no usar

Con datos ordenados sin barajar, o con clases desbalanceadas sin estratificar.

#### Ver también

- [Sobreajuste](#sobreajuste)
- [Coeficiente de determinación (R²)](#coeficiente-de-determinación-r²)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [02 Ajuste y validación](#ajuste-y-validación-generalizar-no-memorizar)
- [08 Glosario de notación](#glosario-de-notación)

### Máquina de vectores de soporte (SVM)

**Categoría:** Modelos de machine learning

#### Definición

Clasificador que maximiza el margen entre clases. El margen es la distancia entre el hiperplano y los vectores de soporte, los puntos que lo delimitan.

#### Fórmula

$$
\min_{\mathbf{w},\, b} \; \frac{1}{2}\lVert \mathbf{w} \rVert^2 \quad \text{s.a.} \quad y_i\,(\mathbf{w}^\top \mathbf{x}_i + b) \ge 1
$$

#### Cómo se lee

Busca el hiperplano $\mathbf{w}^\top \mathbf{x} + b = 0$ con el mayor margen, $2/\lVert \mathbf{w} \rVert$, dejando cada punto en su lado.

#### Ejemplo

Con $\lVert \mathbf{w} \rVert = 4$, el margen mide 0.5.

#### Cuándo usar

Separación casi lineal (kernel lineal) o fronteras curvas (kernel RBF) en datasets pequeños o medianos.

#### Cuándo no usar

Con datasets muy grandes, o sin estandarizar las variables.

#### Ver también

- [Sobreajuste](#sobreajuste)

#### Aparece en

- [06 Máquinas de vectores de soporte](#máquinas-de-vectores-de-soporte-el-margen-más-ancho)

### Curva ROC

**Categoría:** Modelos de machine learning

#### Definición

Curva de la tasa de verdaderos positivos frente a la tasa de falsos positivos al variar el umbral de decisión.

#### Fórmula

Un punto por umbral: $\bigl(\text{FPR}, \text{TPR}\bigr) = \Bigl(\frac{\text{FP}}{\text{FP} + \text{VN}}, \frac{\text{VP}}{\text{VP} + \text{FN}}\Bigr)$.

#### Cómo se lee

Al bajar el umbral, el modelo marca más positivos: sube la tasa de verdaderos positivos y también la de falsos positivos.

#### Ejemplo

El modelo ideal pasa por $(0, 1)$; la diagonal es un clasificador al azar.

#### Cuándo usar

Para ver el compromiso entre detectar positivos y generar falsas alarmas en todos los umbrales.

#### Cuándo no usar

Para fijar el umbral: hace falta el coste de cada error.

#### Ver también

- [AUC](#auc)
- [Regresión logística](#regresión-logística)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad)
- [08 Glosario de notación](#glosario-de-notación)

### AUC

**Categoría:** Modelos de machine learning

#### Definición

Área bajo la curva ROC. 0.5 equivale a azar y 1 a un clasificador perfecto.

#### Fórmula

$$
\text{AUC} = \int_0^1 \text{TPR}\; d(\text{FPR})
$$

#### Cómo se lee

El área bajo la curva ROC: 1 es perfecto, 0.5 es azar y menos de 0.5 es peor que el azar.

#### Ejemplo

Un modelo con AUC $= 0.45$ probablemente tiene las clases invertidas.

#### Cuándo usar

Para comparar modelos de forma global, sin depender del umbral.

#### Cuándo no usar

Para elegir el umbral de operación.

#### Ver también

- [Curva ROC](#curva-roc)

#### Aparece en

- [00 Resumen de modelos de machine learning](#resumen-de-modelos-de-machine-learning)
- [03 Regresión logística](#regresión-logística-de-una-puntuación-a-una-probabilidad)
- [08 Glosario de notación](#glosario-de-notación)

## Glosario de notación

Cada símbolo de las fórmulas del resumen, con su nombre en español y el segmento donde aparece.

### Regresión

| Símbolo | Nombre en español | Significado | Segmento |
|---------|-------------------|-------------|----------|
| $y$, $y_i$ | Variable objetivo | Valor real que se quiere predecir | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $\hat y$, $\hat y_i$ | Predicción | Valor que da el modelo | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $\beta_0$ | Intercepto | Valor de $\hat y$ cuando todas las variables valen 0 | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $\beta_j$ | Coeficiente de la variable $j$ | Cambio de $\hat y$ por unidad de $x_j$, con el resto constante | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $J(\beta)$ | [Función de coste](#función-de-coste) | Error que el entrenamiento minimiza | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $\nabla J(\beta)$ | Gradiente del coste | Dirección en la que el coste crece más | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $\eta$, $\alpha$ | [Tasa de aprendizaje](#tasa-de-aprendizaje) | Tamaño del paso del descenso de gradiente | [01](#regresión-lineal-modelo-ajuste-y-métricas), [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| $X$, $X^\top$ | Matriz de variables y su traspuesta | Una fila por observación, una columna por variable | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $m$ | Número de observaciones | Tamaño del conjunto | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $R^2$ | [Coeficiente de determinación](#coeficiente-de-determinación-r²) | Proporción de la varianza de $y$ explicada | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $r$ | [Coeficiente de correlación de Pearson](#coeficiente-de-correlación-de-pearson-r) | Fuerza y sentido de la relación lineal, en $[-1, 1]$ | [01](#regresión-lineal-modelo-ajuste-y-métricas) |
| $\lambda$ | Intensidad de la regularización | Peso de la penalización de los coeficientes | [02](#ajuste-y-validación-generalizar-no-memorizar) |
| $k$ | Número de pliegues | Particiones de la [validación cruzada](#validación-cruzada-k-fold) | [02](#ajuste-y-validación-generalizar-no-memorizar) |
| $d$ | Grado del polinomio | Potencia más alta de la regresión polinomial | [02](#ajuste-y-validación-generalizar-no-memorizar) |

### Clasificación

| Símbolo | Nombre en español | Significado | Segmento |
|---------|-------------------|-------------|----------|
| $z$ | Puntuación lineal | $\beta_0 + \beta_1 x$, o $Xw + b$ | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| $\sigma(z)$ | Función sigmoide | Convierte $z$ en una probabilidad entre 0 y 1 | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| $p(x)$ | Probabilidad estimada | Probabilidad de la clase positiva | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| $w$, $b$ | Coeficientes y término independiente | Notación del notebook de regresión logística | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| $\tau$ | Umbral de decisión | Probabilidad a partir de la cual se predice la clase positiva | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| TPR | Tasa de verdaderos positivos | VP / (VP + FN), igual a la sensibilidad | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| FPR | Tasa de falsos positivos | FP / (FP + VN) | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |
| AUC | [Área bajo la curva ROC](#auc) | Resumen de la [curva ROC](#curva-roc) en un número | [03](#regresión-logística-de-una-puntuación-a-una-probabilidad) |

### Árboles y ensambles

| Símbolo | Nombre en español | Significado | Segmento |
|---------|-------------------|-------------|----------|
| $G$ | [Impureza de Gini](#impureza-de-gini-1) | Mezcla de clases en un nodo | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $p_c$ | Proporción de la clase $c$ | Fracción del nodo que pertenece a la clase $c$ | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $H(S)$ | Entropía de $S$ | Desorden del conjunto $S$ | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $IG(S, A)$ | [Ganancia de información](#ganancia-de-información) | Reducción de la impureza al dividir $S$ por el atributo $A$ | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $S_v$ | Subconjunto | Observaciones de $S$ en las que $A$ vale $v$ | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $x_j \le t$ | Corte | Pregunta sobre la variable $x_j$ con umbral $t$ | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $R_\alpha(T)$ | Coste-complejidad | Error del árbol más $\alpha$ por hoja | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $\lvert T \rvert$ | Número de hojas | Tamaño del árbol $T$ | [04](#árboles-de-decisión-preguntas-que-separan-clases) |
| $B$ | Número de árboles | `n_estimators` de un ensamble | [05](#ensambles-muchos-modelos-mejor-que-uno) |
| $D'$ | Muestra bootstrap | $N$ extracciones con reemplazo de $D$ | [05](#ensambles-muchos-modelos-mejor-que-uno) |

### Máquinas de vectores de soporte

| Símbolo | Nombre en español | Significado | Segmento |
|---------|-------------------|-------------|----------|
| $\mathbf{w}$ | Vector normal | Orientación del hiperplano | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $b$ | Término independiente | Desplazamiento del hiperplano | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $f(\mathbf{x})$ | Función de decisión | $\mathbf{w}^\top \mathbf{x} + b$; el hiperplano es $f = 0$ | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $2/\lVert \mathbf{w} \rVert$ | Anchura del margen | Distancia entre los dos márgenes | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $y_i \in \{-1, +1\}$ | Etiqueta | Clase de la observación $i$ en la SVM | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $K(\mathbf{x}, \mathbf{x}')$ | Kernel | Similitud entre dos observaciones | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $C$ | Penalización del margen | Cuánto se castigan los puntos mal situados | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |
| $\gamma$ | Gamma | Escala de la similitud del kernel RBF | [06](#máquinas-de-vectores-de-soporte-el-margen-más-ancho) |

## Discrepancias del material

Lugares donde el apunte y los notebooks no coinciden con el glosario, entre sí o con sus propias fórmulas. El resumen usa la resolución indicada en cada nota.

### 1. Variables dependientes e independientes

**En el apunte.** "La regresión lineal intenta modelar la relación entre una variable dependiente y y una o más variables dependientes x."

**Resolución en el resumen.** $x$ son variables **predictoras** (independientes). Solo $y$ es la variable dependiente, u objetivo.

### 2. "Índice de Gini" frente a "Impureza de Gini"

**En el material.** El apunte y el notebook 410.2 hablan de "Índice de Gini". El apunte escribe $Gini(S) = 1 - \sum p_i^2$ y el notebook $G = 1 - \sum_c p_c^2$.

**Resolución en el resumen.** GLOSSARY.md fija el término **[Impureza de Gini](#impureza-de-gini-1)** y lista "Índice de Gini" en _Evitar_, porque el índice de Gini es también una medida de desigualdad en economía. La fórmula es la misma; el resumen usa $G$.

### 3. Medias en la fórmula de Pearson

**En el apunte.** "$\bar x$ y $\bar x$ son las medias (promedios) de las dos variables."

**Resolución en el resumen.** Las medias son $\bar x$ y $\bar y$. La fórmula del apunte ya usa $\bar y$ en el numerador y el denominador; el error está solo en el texto.

### 4. Ridge no encoge "por igual"

**En el material.** El apunte dice que L2 "tiende a reducir todos los coeficientes por igual", y el notebook 410.1 que "penaliza todos los coeficientes por igual".

**Resolución en el resumen.** La penalización $\lambda \sum \beta_i^2$ es la misma fórmula para todos los coeficientes, pero no los reduce en la misma cantidad: encoge más los que aportan menos al ajuste. El propio notebook lo muestra en la trayectoria de coeficientes, donde cada uno baja a un ritmo distinto. El resumen dice que [Ridge](#regularización-l2-ridge) **encoge** los coeficientes sin anularlos.

### 5. ¿Los árboles solo clasifican?

**En el notebook 410.2.** "A alto nivel, los árboles de decisión clasifican, la regresión predice un número."

**En el apunte.** Random Forest predice "la clase (o valor, en regresión)", y agrega con la media en regresión.

**Resolución en el resumen.** Los árboles también hacen regresión (`DecisionTreeRegressor`, `RandomForestRegressor`): cada hoja predice la media de sus observaciones. El tema los estudia sobre todo para clasificar, y así lo presenta el resumen.

### 6. Fórmulas de la SVM en el notebook 410.2

**En el notebook.** Se lee $y_i,f(\mathbf{x}_i) \ge 1$, $y_i \in {-1, +1}$ y $\min_{\mathbf{w},,b}$.

**Resolución en el resumen.** Son errores de LaTeX: la coma sustituye a un espacio fino (`\,`) y faltan las llaves escapadas (`\{ \}`). Las fórmulas correctas son $y_i\,f(\mathbf{x}_i) \ge 1$, $y_i \in \{-1, +1\}$ y $\min_{\mathbf{w},\,b}$.

### 7. Términos en inglés

**En el material.** Los notebooks usan *overfitting*, *underfitting* y *accuracy* como términos principales.

**Resolución en el resumen.** Según GLOSSARY.md: [Sobreajuste](#sobreajuste), [Infraajuste](#infraajuste) y **Tasa de aciertos**. Los nombres en inglés solo aparecen en el código (`accuracy_score`) y al citar el material.

## Comprobación final

Preguntas mixtas de los siete segmentos. Resuélvelas sin mirar los segmentos. La respuesta está oculta bajo cada pregunta.

**Meta:** al menos el 90 % de aciertos.

### Preguntas

**1. (Aplicar)** Con $x = (1, 2, 3, 4)$ e $y = (2, 4, 5.8, 7.9)$, la recta ajustada es $\hat y = 0.05 + 1.95x$. ¿Cuánto vale el RMSE?

<details>
<summary>Respuesta</summary>

Residuos $(0, 0.05, -0.1, 0.05)$; MSE $= 0.015/4 = 0.00375$; RMSE $= \sqrt{0.00375} \approx 0.061$, en las unidades de $y$.

</details>

**2. (Conocer)** ¿Qué diferencia a la regularización L1 de la L2?

<details>
<summary>Respuesta</summary>

L1 (Lasso) penaliza $\lambda \sum \lvert \beta_i \rvert$ y lleva coeficientes exactamente a cero: selecciona variables. L2 (Ridge) penaliza $\lambda \sum \beta_i^2$ y los encoge sin anularlos.

</details>

**3. (Elegir)** El $R^2$ de entrenamiento es 0.98 y el de validación cruzada 0.55. ¿Qué pasa y qué haces?

<details>
<summary>Respuesta</summary>

[Sobreajuste](#sobreajuste). Opciones: más datos, más regularización o un modelo más simple.

</details>

**4. (Aplicar)** Una regresión logística da $z = 0$ para una observación con $y = 1$. ¿Cuánto vale su log-loss?

<details>
<summary>Respuesta</summary>

$p = \sigma(0) = 0.5$ y la pérdida es $-\ln(0.5) = \ln 2 \approx 0.693$.

</details>

**5. (Conocer)** ¿Qué representa cada punto de la curva ROC?

<details>
<summary>Respuesta</summary>

Un umbral de decisión: su tasa de falsos positivos en el eje horizontal y su tasa de verdaderos positivos en el vertical.

</details>

**6. (Aplicar)** Un nodo tiene 3 observaciones de la clase A y 7 de la clase B. ¿Cuál es su impureza de Gini?

<details>
<summary>Respuesta</summary>

$G = 2 \cdot 0.3 \cdot 0.7 = 0.42$.

</details>

**7. (Elegir)** El árbol sin límite de profundidad acierta el 100 % del entrenamiento. ¿Lo entregas?

<details>
<summary>Respuesta</summary>

No sin validarlo: casi cualquier árbol sin límite memoriza el entrenamiento. Elige la profundidad con validación cruzada o poda con coste-complejidad.

</details>

**8. (Conocer)** ¿Qué es el OOB score de un Random Forest y por qué es útil?

<details>
<summary>Respuesta</summary>

La métrica calculada sobre las observaciones que cada árbol dejó fuera de su muestra bootstrap (≈ 36.8 %), evaluadas solo con los árboles que no las vieron. Estima el error de generalización sin reservar datos.

</details>

**9. (Elegir)** Una SVM con kernel RBF y $C = 100$ dibuja una frontera muy retorcida. ¿Qué cambias?

<details>
<summary>Respuesta</summary>

Bajas $C$ (margen más ancho, más tolerancia a errores) y revisas $\gamma$. Afina los dos juntos con `GridSearchCV`.

</details>

**10. (Elegir)** Datos tabulares complejos, sin necesidad de explicar cada decisión y con poco tiempo de ajuste. ¿Qué modelo pruebas?

<details>
<summary>Respuesta</summary>

Random Forest: buen rendimiento sin mucho ajuste manual. Gradient Boosting podría rendir algo más, pero pide más ajuste de hiperparámetros.

</details>
