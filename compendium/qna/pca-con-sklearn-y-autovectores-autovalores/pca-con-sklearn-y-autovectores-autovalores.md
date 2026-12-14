---
question: ¿Cómo se implementa PCA con scikit-learn y qué papel tienen los vectores propios y los valores propios?
aliases: [I want to learn to implement PCA using sklearn and understand eigenvectors and eigenvalues, how does PCA use eigenvectors and eigenvalues, implementar PCA con sklearn]
concepts: [analisis-de-componentes-principales, vector-propio, valor-propio, varianza-explicada, covarianza, diagonalizacion, escalado-de-variables, descomposicion-en-valores-singulares, reduccion-de-dimensionalidad]
examples: [pca_desde_cero_con_autovectores, valores_propios_y_diagonalizacion, pca_antes_de_clasificar_digitos]
created: 2026-12-13T22:57-06:00
validated: 2026-12-13T22:57-06:00
---

# ¿Cómo se implementa PCA con scikit-learn y qué papel tienen los vectores propios y los valores propios?

> PCA es la descomposición en vectores y valores propios de la matriz de covarianza: los vectores propios son las direcciones de proyección y los valores propios, la varianza a lo largo de cada una; scikit-learn lo hace con `PCA(n_components=k)`.

## Respuesta

**Vectores y valores propios.** Un vector propio de $A$ conserva su dirección y solo se escala: $Av=\lambda v$ [[concepts/vector-propio]]. El factor $\lambda$ es el valor propio, raíz de $\det(A-\lambda I)=0$ [[concepts/valor-propio]]. Aplicada al círculo unitario, una matriz simétrica da una elipse cuyos ejes siguen los vectores propios [[examples/valores_propios_y_diagonalizacion/valores_propios_y_diagonalizacion]]. Con vectores propios en $P$ y valores propios en $D$, $A=PDP^{-1}$ [[concepts/diagonalizacion]]. Para $A=\begin{pmatrix}3&1\1&2\end{pmatrix}$, $\lambda^2-5\lambda+5=0$ da $\lambda\approx1.382,\ 3.618$, igual que `np.linalg.eig` [[examples/valores_propios_y_diagonalizacion/valores_propios_y_diagonalizacion]].

**Por qué PCA los necesita.** La covarianza mide cómo se mueven juntas las variables y se organiza en una matriz [[concepts/covarianza]]. Los vectores propios de esa matriz son las componentes principales, las direcciones de máxima varianza, y sus valores propios, la varianza de cada una [[concepts/vector-propio]] [[concepts/analisis-de-componentes-principales]]. La varianza explicada de una componente es $\lambda_i/\sum_j\lambda_j$ [[concepts/varianza-explicada]].

**Pasos.** Centrar $X_c=X-\mu$; calcular $\Sigma$; obtener sus vectores y valores propios; tomar los $k$ de mayores valores propios como columnas de $W$ ($d\times k$); proyectar $X_c W$ [[concepts/analisis-de-componentes-principales]]. PCA es sensible a la escala, así que se estandariza antes con `StandardScaler` [[concepts/escalado-de-variables]].

**Implementación.** Desde cero sobre el dataset de vinos (178 muestras, 13 variables): `np.cov`, `np.linalg.eigh`, ordenar de mayor a menor y proyectar `X_std @ eigvecs[:, :2]`. Resultados guardados: $\Sigma v_1=\lambda_1v_1$ se cumplió, las componentes son ortonormales, $\lambda_1=4.732$ (36.2 %) y $\lambda_2=2.511$ (19.2 %), 10 componentes alcanzan el 95 %, y `PCA().fit(X_std).explained_variance_ratio_` coincidió con la razón manual [[examples/pca_desde_cero_con_autovectores/pca_desde_cero_con_autovectores]]. Con scikit-learn: `PCA(n_components=k).fit_transform(X)` [[concepts/analisis-de-componentes-principales]]. En un pipeline `make_pipeline(StandardScaler(), PCA(n_components=k), LogisticRegression(max_iter=2000))` sobre dígitos de 64 píxeles: k=2 conserva 0.22 de varianza (exactitud 0.537), k=10 0.60 (0.881), k=30 0.90 (0.974), k=40 0.96 (0.972); con las 64 variables la exactitud es 0.970 [[examples/pca_antes_de_clasificar_digitos/pca_antes_de_clasificar_digitos]].

**Relación con la SVD.** La SVD de la matriz de datos centrada da el PCA, y los valores singulares son las raíces de los valores propios de $A^\top A$ [[concepts/descomposicion-en-valores-singulares]].

## Visual

[[qna/pca-con-sklearn-y-autovectores-autovalores/pca-con-sklearn-y-autovectores-autovalores-202612132257.canvas]]: cadena covarianza → vector propio → PCA → varianza explicada, con el valor propio, los pasos, el uso en scikit-learn y los números del dataset de vinos.

## Fuera del compendio

Nada de esto viene de las fuentes del dueño; sale de la documentación de scikit-learn (Context7) y de una ejecución propia.

- `components_` tiene forma `(n_components, n_features)`: los vectores propios son sus filas. `explained_variance_` son los mayores valores propios de la covarianza y `explained_variance_ratio_` sus fracciones.
- `PCA(n_components=0.95)` conserva las componentes necesarias para explicar el 95 % de la varianza, solo con `svd_solver='full'`.
- `PCA` centra los datos pero no los escala; escalar queda a cargo del usuario.
- La varianza de scikit-learn usa $n-1$, igual que `np.cov`; la fórmula $\frac1N X_c^TX_c$ del vault difiere en un factor constante y las razones no cambian.
- En una ejecución propia sobre vinos, `explained_variance_` igualó los mayores valores propios, `|components_|` igualó `|eigvecs|.T` y `transform` igualó $X_cW$. Una componente salió con el signo invertido respecto a `eigh`: un vector propio solo está definido salvo signo.

## Historial

- 2026-12-13: creada.
