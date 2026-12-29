# Ejemplo 6. ¿Qué pozos presentan comportamientos similares?

En febrero de 2008, el nivel del agua en Isleta y Armijo difería solo
en 0,68 pies. Seis años después, las dos series habían seguido caminos
muy distintos. ¿Qué pozos suben y bajan de forma parecida si comparamos
todo el período?

**Dificultad avanzada.** En el ejemplo 5 conocíamos la demanda observada
y podíamos medir el error de las estimaciones. Aquí el algoritmo recibe
las mediciones de los pozos sin etiquetas de grupo. Esta tarea se conoce
como **aprendizaje no supervisado**.

## Uso documentado de R

Andre B. Ritchie y Jeffrey D. Pepin estudiaron una red de monitoreo de aguas
subterráneas en la cuenca media del río Grande, Nuevo México, Estados
Unidos. El [informe del Servicio Geológico de Estados Unidos (USGS)](https://doi.org/10.3133/sir20205007)
documenta el uso de R para reconocer series de niveles de agua con
comportamientos similares. Estos gráficos de evolución temporal se
conocen como hidrogramas [\[1\]](#ref-1).

En el [PDF del estudio](https://pubs.usgs.gov/sir/2020/5007/sir20205007.pdf)
se pueden consultar las siguientes páginas impresas.

| Página | Qué se puede comprobar |
|---|---|
| 51 | Los autores indican que utilizaron R 3.5.3. |
| 52–57 | La tabla 5 contiene las mediciones utilizadas en el análisis. |
| 59–60 | Se describen las funciones de R `prcomp()`, `dist()` y `kmeans()`. |
| 60 y 100 | Se evalúan las alternativas de cuatro y cinco grupos. |
| 101 | La figura 21 muestra los sitios por grupo y sus siluetas. |

Esta adaptación usa los datos publicados y compara dos soluciones.
El estudio exploró más alternativas y empleó 100.000 inicializaciones.
Aquí usamos 100 por cada valor de `k` y calculamos la silueta con
una función propia en R base.

## Datos y ejecución

El archivo [pozos.csv](./pozos.csv) reúne los tres bloques de cinco
sitios de la tabla 5. Se conservaron los nombres y los valores numéricos
de la tabla. Las fechas se expresan como año, mes y día, sin separadores
de miles en las mediciones.

- **Filas.** Hay 71 meses con datos comunes entre febrero de 2008 y julio
  de 2014. La fuente omite siete meses del intervalo de 78 meses. El
  análisis utiliza únicamente los meses publicados.
- **Columnas.** La primera identifica el mes. Las otras 15 corresponden
  a los pozos de observación.
- **Mediciones.** Cada celda numérica contiene la mediana mensual de la
  elevación del agua subterránea, en pies sobre la referencia vertical
  NAVD 88. Hay 1.065 valores en total. Una elevación mayor no implica
  necesariamente un mayor volumen de agua.

Para reutilizar el material del USGS, consulta sus condiciones de atribución [\[2\]](#ref-2).

Abre el proyecto en RStudio. El programa utiliza R base y `ggplot2`.
Si aún no tienes el paquete, ejecuta `install.packages("ggplot2")` una
sola vez. Con el paquete instalado, el análisis funciona sin conexión.

Ejecuta el [programa completo](./main.R) desde la raíz del repositorio.

```r
source("ejemplos/ejemplo-6/main.R", encoding = "UTF-8")
```

Cada ejecución actualiza `grupos.png`. La captura de RStudio se guarda
por separado como `ejecucion.png`.

## Cómo funciona

### 1. Comparar cambios en una escala común

Dos pozos pueden encontrarse a elevaciones diferentes y subir o bajar
en los mismos meses. Por eso centramos cada serie en su media y la
dividimos por su desviación estándar. En esta escala, cero representa
el promedio del propio pozo y uno representa una desviación estándar
por encima de ese promedio.

```r
niveles <- as.matrix(datos[-1])
pca <- prcomp(niveles, center = TRUE, scale. = TRUE)
varianza <- 100 * pca$sdev^2 / sum(pca$sdev^2)
round(sum(varianza[1:4]), 2)
```

El análisis de componentes principales (PCA) resume la variación que
comparten las series [\[3\]](#ref-3). Los cuatro primeros componentes explican el
**96,20 % de la variación** de los datos estandarizados. Ese porcentaje
describe el resumen de los datos y no mide el acierto de K-means.

### 2. Construir un perfil por pozo

```r
cargas <- pca$rotation[, 1:4]
distancias <- as.matrix(dist(cargas))
dim(cargas)
dim(distancias)
```

En `niveles` cada fila es un mes. En `cargas` cada fila representa
un pozo mediante cuatro valores que describen su participación en los
componentes. Esta distinción importa porque queremos agrupar pozos.

`dist()` calcula la distancia euclidiana entre cada par de filas de
`cargas`. El resultado se convierte en una matriz de 15 por 15. Cada
fila describe la distancia de un pozo a todos los demás y a sí mismo.
Estas distancias comparan patrones de variación, no ubicaciones físicas.

### 3. Formar los grupos con K-means

```r
set.seed(2026)
modelo <- kmeans(distancias, centers = 4, nstart = 100,
                 iter.max = 100, algorithm = "Hartigan-Wong")
modelo$size
```

K-means recibe cada fila de la matriz como un perfil de 15 características [\[4\]](#ref-4).
El centro de un grupo es el promedio de los perfiles que contiene. El
algoritmo busca una asignación que reduzca la suma de las distancias al
cuadrado entre los perfiles y sus centros.

- `centers` fija cuántos grupos se buscan.
- `nstart` indica cuántos conjuntos de centros iniciales se prueban.
- `iter.max` limita las iteraciones de cada intento.
- `set.seed()` permite repetir las inicializaciones aleatorias.

Conservar cuatro componentes y formar cuatro grupos son decisiones
independientes. Podemos mantener los mismos componentes y pedir cinco
grupos, como hace el programa.

### 4. Evaluar la separación con la silueta

Para evaluar la agrupación en el espacio de las cuatro cargas, usamos
las distancias calculadas en el paso 2. Para cada pozo calculamos dos
promedios.

- **a** es su distancia media a los demás pozos de su grupo.
- **b** es la menor de las distancias medias a cada grupo alternativo.

La silueta se calcula con `(b - a) / max(a, b)`. Un valor cercano a
1 indica buena separación, uno próximo a 0 sugiere una asignación
ambigua y uno negativo indica mayor cercanía media a otro grupo.
Si el pozo queda solo, se le asigna una silueta de cero por convención [\[5\]](#ref-5).

| Grupos solicitados | Silueta media | Grupos de un solo pozo |
|---:|---:|---:|
| 4 | 0,4790 | 0 |
| 5 | 0,4798 | 2 |

Al pasar de cuatro a cinco grupos, Isleta y Hunters Ridge Nest 1 quedan
cada uno en un grupo distinto de un solo integrante. La mejora media es
de apenas 0,0008. Para comparar comportamientos compartidos conservamos
cuatro grupos, como en el estudio, y señalamos la incertidumbre del
grupo 1. Los datos también admiten otras agrupaciones.

## Resultados

Los números de K-means son arbitrarios. Después del ajuste, el programa
renumera los grupos mediante un sitio de referencia por grupo para
facilitar la comparación con la figura 21. Esa operación conserva todos
los integrantes de cada grupo. Las etiquetas publicadas se utilizan
solo al final, para verificar el resultado.

| Grupo | Pozos | Silueta media | Patrón observado |
|---|---:|---:|---|
| 1 | 2 | −0,0157 | Oscilaciones estacionales y separación débil. |
| 2 | 5 | 0,5354 | Tendencia ascendente con oscilaciones pequeñas. |
| 3 | 2 | 0,5181 | Subida inicial y fluctuaciones posteriores irregulares. |
| 4 | 6 | 0,5838 | Tendencia ascendente con oscilaciones estacionales marcadas. |

![Cuatro paneles con los niveles estandarizados de 15 pozos y las medias de cada grupo](./grupos.png)

*Figura 6a. Evolución mensual de los niveles de agua por grupo en la
cuenca media del río Grande. Elaboración propia con datos de la tabla 5
de Ritchie y Pepin (2020).*

Las líneas finas representan los pozos individuales y la gruesa muestra
la media de los niveles estandarizados del grupo. Las líneas unen los
meses disponibles. Los tramos que atraviesan meses ausentes no representan
mediciones adicionales. La media dibujada muestra la evolución de los
niveles y se calcula por separado del centro de K-means.

### ¿Qué pozos quedaron juntos?

| Grupo | Sitios de monitoreo |
|---|---|
| 1 | Isleta y Hunters Ridge Nest 1 |
| 2 | Westgate Heights Park, San Jose 9, Armijo, Nor Este y Sandia Pueblo |
| 3 | West Bluff Nest 1 y Sierra Vista |
| 4 | Montessa Park, Del Sol Divider, Jerry Cline Park, Garfield Park, Montaño Nest 6 y Sister Cities |

Isleta y Armijo comenzaron a una elevación parecida, pero durante el
intervalo analizado Isleta terminó 2,16 pies por debajo de su primer
valor y Armijo 21,99 pies por encima. Sus trayectorias completas los
sitúan en los grupos 1 y 2, respectivamente.

### Comprobación en la consola

Después de ejecutar el programa, prueba estas instrucciones.

```r
split(resultado$pozo, resultado$grupo)
subset(resultado, silueta < 0)
niveles[nrow(niveles), c("Isleta", "Armijo")] - niveles[1, c("Isleta", "Armijo")]
```

Hunters Ridge Nest 1 tiene una silueta aproximada de −0,1840. Aunque
comparte oscilaciones con Isleta, su asignación merece una revisión más
detallada. La similitud de las series por sí sola no identifica las
causas de los cambios ni permite decidir qué pozos dejar de monitorear.

## Análisis del lenguaje R

La orientación de la matriz determina qué se compara. En `niveles`, las
71 filas son meses y las 15 columnas son pozos. En cambio, en
`pca$rotation[, 1:4]` cada fila representa un pozo mediante cuatro cargas.
Como `dist()` compara filas, al aplicarla a estas cargas obtenemos
distancias entre pozos. Aplicarla directamente a `niveles` compararía
meses y respondería otra pregunta.

## Evidencia de ejecución

El [código fuente](./main.R) verifica las dimensiones de la tabla,
la convergencia, la varianza explicada, las siluetas, la composición
de los grupos y la generación del archivo de imagen.

![Consola de RStudio con las siluetas y el gráfico de las cuatro agrupaciones](./ejecucion.png)

*Figura 6b. Ejecución del análisis de componentes principales y K-means
en RStudio. Fuente: elaboración propia.*

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] A. B. Ritchie y J. D. Pepin, “Optimization assessment of a groundwater-level observation network in the Middle Rio Grande Basin, New Mexico,” U.S. Geological Survey, Scientific Investigations Report 2020–5007, ver. 2, dic. 2020, 113 pp. doi: [10.3133/sir20205007](https://doi.org/10.3133/sir20205007). [En línea]. Disponible en: [informe en PDF](https://pubs.usgs.gov/sir/2020/5007/sir20205007.pdf). Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] U.S. Geological Survey, “Copyrights and Credits,” *U.S. Geological Survey*, s. f. [En línea]. Disponible en: <https://www.usgs.gov/information-policies-and-instructions/copyrights-and-credits>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] R Core Team, “Principal Components Analysis,” *R Documentation*, paquete `stats`, entrada `prcomp`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/stats/html/prcomp.html>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] R Core Team, “K-Means Clustering,” *R Documentation*, paquete `stats`, entrada `kmeans`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/stats/html/kmeans.html>. Consultado: 29 dic. 2026.

<a id="ref-5"></a>
[5] M. Maechler, P. Rousseeuw, A. Struyf y M. Hubert, “Compute or Extract Silhouette Information from Clustering,” *R Documentation*, paquete `cluster`, entrada `silhouette`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/cluster/html/silhouette.html>. Consultado: 29 dic. 2026.
