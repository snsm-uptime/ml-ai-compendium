# Cálculo y Optimización

Cálculo diferencial e integral, integración numérica y análisis del error, y optimización de funciones con descenso de gradiente y sus variantes (estocástico, minilotes, momento y optimizadores adaptativos), como base matemática del aprendizaje automático.

## Análisis numérico

**Cancelación catastrófica** (catastrophic cancellation):
Pérdida de cifras significativas al restar dos números muy parecidos.
Concepto: [[concepts/cancelacion-catastrofica]]

**Error absoluto** (absolute error):
Diferencia en valor absoluto entre el valor real y su aproximación numérica, en las mismas unidades que el valor real.
Concepto: [[concepts/error-absoluto]]

**Error de redondeo** (round-off error):
Error debido a que los números reales se almacenan en coma flotante con precisión finita.
Concepto: [[concepts/error-de-redondeo]]

**Error de truncamiento** (truncation error):
Error que surge al aproximar una operación matemática infinita (límite, serie, integral, derivada) por un proceso finito.
Concepto: [[concepts/error-de-truncamiento]]

**Error relativo** (relative error):
Error absoluto dividido por el valor real, adimensional y normalmente expresado en porcentaje.
Concepto: [[concepts/error-relativo]]

**Estabilidad numérica** (numerical stability):
Propiedad de un algoritmo por la que pequeñas perturbaciones en la entrada producen pequeñas perturbaciones en la salida.
Concepto: [[concepts/estabilidad-numerica]]

**Integración numérica** (numerical integration):
Familia de métodos (cuadraturas) que aproximan una integral definida como suma ponderada de valores de la función en ciertos nodos.
Concepto: [[concepts/integracion-numerica]]

**Orden de convergencia** (order of convergence):
Exponente p con el que decae el error de un método numérico al refinar la partición: el error es proporcional a Δxᵖ.
Concepto: [[concepts/orden-de-convergencia]]

**Propagación del error** (error propagation):
Amplificación del error de los operandos por cada operación aritmética; es crítica en restas de números muy parecidos y en divisiones por cantidades pequeñas.
Concepto: [[concepts/propagacion-del-error]]

**Regla de Simpson** (Simpson's rule):
Método de integración numérica que aproxima la función en cada par de subintervalos por un arco de parábola que pasa por tres puntos consecutivos.
Concepto: [[concepts/regla-de-simpson]]

**Regla del trapecio** (trapezoidal rule):
Método de integración numérica que aproxima el área bajo la curva sumando trapecios formados al unir puntos consecutivos con segmentos rectos.
Concepto: [[concepts/regla-del-trapecio]]

**Suma de Riemann** (Riemann sum):
Aproximación de una integral definida como suma de áreas de rectángulos sobre subintervalos del intervalo de integración.
Concepto: [[concepts/suma-de-riemann]]

## Cálculo

**Curvas de nivel** (level curves):
Curvas del plano donde una función de dos variables toma un valor constante; el gradiente es perpendicular a ellas.
Concepto: [[concepts/curvas-de-nivel]]

**Derivada** (derivative):
Tasa de cambio instantánea de una función en un punto, igual a la pendiente de la recta tangente; se obtiene llevando al límite el cociente de la pendiente.
Concepto: [[concepts/derivada]]

**Derivada parcial** (partial derivative):
Derivada de una función de varias variables respecto a una de ellas, manteniendo las demás constantes.
Concepto: [[concepts/derivada-parcial]]

**Gradiente** (gradient):
Vector que agrupa todas las derivadas parciales de una función de varias variables y apunta en la dirección de máximo crecimiento.
Concepto: [[concepts/gradiente]]

**Integral definida** (definite integral):
Número que mide el área neta entre la curva de una función y el eje x en un intervalo [a, b].
Concepto: [[concepts/integral-definida]]

**Integral indefinida** (indefinite integral):
Operación inversa de la derivación; da la familia de antiderivadas F(x) + C de una función.
Concepto: [[concepts/integral-indefinida]]

**Matriz hessiana** (Hessian matrix):
Matriz que describe cómo cambian las derivadas parciales del gradiente; el signo de sus autovalores clasifica los puntos críticos.
Concepto: [[concepts/matriz-hessiana]]

**Pendiente** (slope):
Tasa de cambio de una función entre dos puntos: cuánto cambia la salida por unidad de cambio en la entrada, p = Δy/Δx.
Concepto: [[concepts/pendiente]]

**Regla de la cadena** (chain rule):
Regla para derivar una composición de funciones: la derivada de f(g(x)) es f′(g(x))·g′(x).
Concepto: [[concepts/regla-de-la-cadena]]

**Retropropagación** (backpropagation):
Algoritmo de entrenamiento de redes neuronales que aplica sistemáticamente la regla de la cadena a la composición de funciones de la red.
Concepto: [[concepts/retropropagacion]]

**Teorema fundamental del cálculo** (fundamental theorem of calculus):
Resultado que conecta derivación e integración: la integral definida se calcula como F(b) − F(a) y la derivada de la integral respecto a su límite superior es la función integrada.
Concepto: [[concepts/teorema-fundamental-del-calculo]]

## Optimización

**AdaGrad** (AdaGrad):
Optimizador adaptativo que divide la tasa de aprendizaje por la raíz de la suma acumulada de los cuadrados de los gradientes.
Concepto: [[concepts/adagrad]]

**Adam** (Adam):
Optimizador adaptativo que combina momento (media del gradiente) y RMSProp (media del cuadrado del gradiente) con corrección de sesgo.
Concepto: [[concepts/adam]]

**Ascenso del gradiente** (gradient ascent):
Variante del descenso de gradiente que suma el gradiente en lugar de restarlo para maximizar la función objetivo.
Concepto: [[concepts/ascenso-del-gradiente]]

**Criterio de parada** (stopping criterion):
Condición que detiene un algoritmo iterativo, como un máximo de iteraciones o una diferencia muy pequeña entre valores sucesivos.
Concepto: [[concepts/criterio-de-parada]]

**Descenso de gradiente estocástico** (stochastic gradient descent (SGD)):
Variante del descenso de gradiente que actualiza los parámetros con el gradiente de un único ejemplo en cada paso.
Concepto: [[concepts/descenso-de-gradiente-estocastico]]

**Descenso de gradiente por lotes** (batch gradient descent):
Variante del descenso de gradiente que calcula el gradiente exacto sobre todo el conjunto de datos en cada paso.
Concepto: [[concepts/descenso-de-gradiente-por-lotes]]

**Descenso de gradiente por minilotes** (mini-batch gradient descent):
Variante del descenso de gradiente que calcula el gradiente sobre un subconjunto de m ejemplos, con 1 ≪ m ≪ N, en cada paso.
Concepto: [[concepts/descenso-de-gradiente-por-minilotes]]

**Extremo global** (global extremum):
Punto en el que la función alcanza su valor más alto (máximo global) o más bajo (mínimo global) en todo su dominio.
Concepto: [[concepts/extremo-global]]

**Extremo local** (local extremum):
Punto en el que la función alcanza el mayor (máximo local) o menor (mínimo local) valor dentro de un entorno suyo.
Concepto: [[concepts/extremo-local]]

**Función objetivo** (objective function):
Función matemática que expresa el objetivo de un problema de optimización y que se quiere maximizar o minimizar.
Concepto: [[concepts/funcion-objetivo]]

**Mal condicionamiento** (ill-conditioning):
Situación en que una función tiene curvaturas muy distintas en cada dirección, por lo que el descenso de gradiente zigzaguea en valles estrechos.
Concepto: [[concepts/mal-condicionamiento]]

**Momento (optimización)** (momentum):
Mejora del descenso de gradiente que añade inercia: cada paso acumula la dirección de los anteriores, lo que suaviza el zigzag.
Concepto: [[concepts/momento-optimizacion]]

**Optimización** (optimization):
Búsqueda de los valores que hacen que una función alcance su máximo o su mínimo.
Concepto: [[concepts/optimizacion]]

**Optimizador adaptativo** (adaptive optimizer):
Optimizador que ajusta una tasa de aprendizaje distinta para cada parámetro a partir del historial de sus gradientes.
Concepto: [[concepts/optimizador-adaptativo]]

**Prueba de la segunda derivada** (second derivative test):
Criterio que clasifica un punto crítico como mínimo local si f″ > 0, máximo local si f″ < 0, y no concluye si f″ = 0.
Concepto: [[concepts/prueba-de-la-segunda-derivada]]

**Punto crítico** (critical point):
Punto donde la derivada (o el gradiente) de una función se anula o no existe; es candidato a máximo o mínimo.
Concepto: [[concepts/punto-critico]]

**Punto de silla** (saddle point):
Punto crítico de una función de varias variables con gradiente nulo que no es ni máximo ni mínimo.
Concepto: [[concepts/punto-de-silla]]

**Región factible** (feasible region):
Conjunto de puntos que cumplen todas las restricciones de un problema de optimización.
Concepto: [[concepts/region-factible]]

**Restricción** (constraint):
Condición adicional, en forma de ecuación o desigualdad, que limita las soluciones viables de un problema de optimización.
Concepto: [[concepts/restriccion]]

**RMSProp** (RMSProp):
Optimizador adaptativo que sustituye la suma acumulada de AdaGrad por una media móvil exponencial de los cuadrados de los gradientes.
Concepto: [[concepts/rmsprop]]
