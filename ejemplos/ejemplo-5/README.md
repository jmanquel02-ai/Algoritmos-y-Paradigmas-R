# Ejemplo 5. ¿Cómo estimar la demanda eléctrica a partir de la temperatura?

Imagina tres días laborables con máximas de 12, 23 y 35 °C.
¿En cuál esperarías la menor demanda eléctrica? En los días fríos puede
aumentar el uso de calefacción y en los calurosos, el de aire acondicionado.
Si la demanda aumenta en ambos extremos, una recta tendrá dificultades
para representar esa relación.

**Dificultad intermedia a avanzada.** En el ejemplo 4 comparamos métodos
que debían devolver el mismo orden. Aquí comparamos estimaciones que
pueden ser diferentes. Para decidir cuál resulta más útil, medimos su
error en un año que dejamos fuera del ajuste.

## Uso de R y procedencia de los datos

Rob J. Hyndman y George Athanasopoulos estudian este problema en
[Forecasting: Principles and Practice, capítulo 10, ejemplo de demanda eléctrica](https://otexts.com/fpp3/dynamic-regression.html#example-forecasting-electricity-demand) [\[1\]](#ref-1).
En ese apartado se ve el código en R que agrupa las observaciones de
`vic_elec` por día e incorpora la temperatura al cuadrado y el tipo de día.
El [prefacio de la edición en R](https://otexts.com/fpp3/preface.html)
describe los paquetes que utilizan [\[1\]](#ref-1).

El libro modela la demanda total diaria de 2014 mediante regresión con
errores de serie temporal. En esta adaptación didáctica usamos un índice
de demanda media diaria, tres regresiones sencillas con `lm()` y una
evaluación cronológica. El análisis es propio.

La [documentación de vic_elec](https://tsibbledata.tidyverts.org/reference/vic_elec.html)
identifica como fuente al Australian Energy Market Operator (AEMO) [\[2\]](#ref-2).
La demanda corresponde al estado de Victoria, Australia. La temperatura
se midió en Melbourne, en la estación 086071. Una sola estación sirve
como aproximación a las condiciones del estado.

El archivo [victoria.csv](./victoria.csv) resume 52.608 observaciones
de media hora en 1.096 días, desde enero de 2012 hasta diciembre de 2014.

| Columna | Cómo se obtiene de la fuente |
|---|---|
| `fecha` | Fecha local de la columna `Date`. |
| `maxima_c` | Mayor valor de `Temperature` del día, en °C. |
| `feriado` | Indicador `Holiday` del calendario de la fuente. |
| `registros` | Cantidad de observaciones del día. |
| `demanda_media` | Promedio de los valores de `Demand` del día, redondeado a seis decimales. |

La mayoría de los días contiene 48 observaciones. Al cambiar la hora
local, tres días tienen 46 y otros tres tienen 50. Para calcular la
media usamos las observaciones de cada día sin completar ni borrar filas.

## Ejecución

Abre el proyecto en RStudio. El [programa](./main.R) utiliza R base
para los cálculos y `ggplot2` para el gráfico. Si el paquete ya está
instalado, puedes ejecutar el ejemplo sin conexión. Si hace falta,
instálalo una vez con `install.packages("ggplot2")`.

Ejecuta este comando desde la raíz del repositorio.

```r
source("ejemplos/ejemplo-5/main.R", encoding = "UTF-8")
```

Cada ejecución actualiza `demanda.png` en la carpeta del ejemplo.
La captura de RStudio se guarda por separado como `ejecucion.png`.

## Cómo funciona

### 1. Separar el pasado de los días que queremos estimar

El código identifica como laborables los días de lunes a viernes que
no son feriados. Con el formato `%u`, el lunes se representa con 1
y el domingo con 7.

```r
dia <- as.integer(format(datos$fecha, "%u"))
datos$laborable <- dia <= 5 & !datos$feriado
ajuste <- datos[datos$fecha < as.Date("2014-01-01"), ]
prueba <- datos[datos$fecha >= as.Date("2014-01-01"), ]
```

Usamos los 731 días de 2012 y 2013 para ajustar los modelos. Reservamos
los 365 días de 2014 para evaluar sus estimaciones. Así los modelos
no utilizan la demanda de 2014 para aprender sus coeficientes.

### 2. Definir una escala común

```r
base <- mean(ajuste$demanda_media)
ajuste$indice <- 100 * ajuste$demanda_media / base
prueba$indice <- 100 * prueba$demanda_media / base
```

El valor 100 representa la media de los días de 2012 y 2013.
Un índice de 110 indica una demanda media diaria un 10 % superior a esa
referencia. Mantenemos la misma base al evaluar 2014.

### 3. Ajustar y comparar modelos

```r
solo_dia <- lm(indice ~ laborable, data = ajuste)
recta <- lm(indice ~ maxima_c + laborable, data = ajuste)
curva <- lm(indice ~ maxima_c + I(maxima_c^2) + laborable, data = ajuste)
```

En las fórmulas de R, a la izquierda de `~` se escribe la variable
que se quiere estimar y a la derecha los datos que se usarán para ello [\[3\]](#ref-3).

| Modelo | Qué puede representar |
|---|---|
| Calendario | Una media para días laborables y otra para fines de semana o feriados. |
| Lineal | Un cambio constante del índice por cada grado adicional. |
| Cuadrático | Un cambio que depende de la temperatura y permite una curva en U. |

`I(maxima_c^2)` indica que se debe elevar la temperatura al cuadrado.
El modelo cuadrático ajusta una misma forma de curva para ambos tipos
de día y permite que su altura cambie entre los dos grupos.

### 4. Medir el error en días que el modelo no usó para ajustarse

```r
entradas <- prueba[c("maxima_c", "laborable")]
estimado <- predict(curva, newdata = entradas)
mae <- function(real, estimado) mean(abs(real - estimado))
mae(prueba$indice, estimado)
```

La función `predict()` usa el modelo ajustado para estimar el índice de los días de prueba [\[4\]](#ref-4).

El error absoluto medio (MAE) es el promedio de las distancias entre
los valores observados y los estimados. Por ejemplo, si la demanda
observada es 105 y se estima 101, el error absoluto es 4 puntos.
Tomar el valor absoluto evita que los errores de signo opuesto se anulen.

## Resultados de 2014

| Modelo | Error absoluto medio en puntos del índice |
|---|---:|
| Calendario | 7,17 |
| Lineal | 7,22 |
| Cuadrático | 3,90 |

Agregar la temperatura como una recta empeoró ligeramente el resultado
del calendario. Al permitir una curva, el error bajó un **46,01 %**
frente al modelo lineal. El programa calcula esta reducción con los
errores sin redondear mediante `100 * (1 - MAE_curva / MAE_recta)`.

![Los puntos de 2014 se concentran alrededor de dos curvas en U, con valores más altos en días laborables.](./demanda.png)

*Figura 5a. Índice de demanda eléctrica de Victoria según la temperatura
máxima en Melbourne y el tipo de día. Elaboración propia con datos de
AEMO distribuidos en el paquete de R tsibbledata.*

Cada punto representa un día de 2014. Las curvas muestran las
estimaciones del modelo cuadrático dentro del intervalo de temperaturas
observado en el ajuste de cada grupo. La línea horizontal marca el
índice 100. La separación vertical entre un punto y la curva de su
color muestra el tamaño del error para ese día.

### 5. Probar una temperatura nueva

```r
escenarios <- data.frame(maxima_c = c(12, 23, 35), laborable = TRUE)
round(predict(curva, newdata = escenarios), 2)
```

| Máxima de un día laborable | Índice estimado |
|---:|---:|
| 12 °C | 116,18 |
| 23 °C | 99,09 |
| 35 °C | 118,79 |

De los tres escenarios, el de 23 °C presenta la menor demanda estimada.
El de 35 °C queda un 18,79 % por encima de la referencia histórica.
Para comparar con un fin de semana, cambia `TRUE` por `FALSE` en la
consola y vuelve a ejecutar el bloque.

## Alcance y comprobaciones

La evaluación usa las temperaturas máximas **observadas** en 2014.
Para anticipar la demanda de mañana habría que usar una temperatura
pronosticada, que también puede contener errores. El resultado mide
la capacidad de estimar la demanda con la temperatura conocida.

Seis días de 2014 tuvieron máximas fuera del intervalo general de
ajuste, de 10,2 a 40,6 °C. Sus estimaciones se incluyen en el MAE
y deben interpretarse con cautela porque implican extrapolación.
El modelo tampoco distingue el efecto de cada aparato eléctrico ni
demuestra que la temperatura sea la única causa de los cambios.

El programa utiliza `stopifnot()` para comprobar la continuidad de las
fechas, la separación temporal, la base del índice, el cálculo del MAE,
los resultados de los tres escenarios y la creación del gráfico.

## Análisis del lenguaje R

La fórmula de `lm()` permite cambiar el modelo añadiendo un término.
En `I(maxima_c^2)`, la función `I()` indica que se debe calcular el
cuadrado de la temperatura. El modelo sigue siendo lineal en sus
coeficientes, aunque dibuje una curva. El resultado tiene clase `lm` y,
al llamar a `predict()`, R elige el método S3 `predict.lm()` para estimar
la demanda con los datos de 2014.

## Evidencia de ejecución

![Consola de RStudio con los errores de los modelos, las estimaciones y el gráfico de demanda](./ejecucion.png)

*Figura 5b. Ejecución del análisis de demanda eléctrica en RStudio.
Fuente: elaboración propia.*

## Código fuente

El archivo [main.R](./main.R) incluye la preparación de los datos
diarios, los tres modelos, la evaluación y el gráfico.

<details>
<summary>Cómo comprobar el CSV con los datos originales (opcional)</summary>

Ejecuta este bloque después de `main.R`. Descarga una copia fija de
los datos y comprueba el contenido del CSV sin sobrescribirlo.
La conversión a `data.frame` permite trabajar con las columnas en R base.

```r
url <- paste0("https://raw.githubusercontent.com/cran/tsibbledata/",
              "119b97d95e9fc7c20ebc41be2ae7d30d3cbc2328/data/vic_elec.rda")
temporal <- tempfile(fileext = ".rda")
download.file(url, temporal, mode = "wb")
fuente <- new.env()
load(temporal, envir = fuente)
vic_elec <- fuente$vic_elec
class(vic_elec) <- "data.frame"
stopifnot(nrow(vic_elec) == 52608, !anyNA(vic_elec),
          all(as.Date(vic_elec$Time, tz = "Australia/Melbourne") == vic_elec$Date))
dias <- split(vic_elec, vic_elec$Date)
resumir <- function(d) {
  stopifnot(length(unique(d$Holiday)) == 1)
  data.frame(fecha = d$Date[1], maxima_c = max(d$Temperature),
             feriado = d$Holiday[1], registros = nrow(d),
             demanda_media = round(mean(d$Demand), 6))
}
diario <- do.call(rbind, lapply(dias, resumir))
rownames(diario) <- NULL
stopifnot(isTRUE(all.equal(diario, datos[names(diario)])))
```

</details>

**Licencia de los datos.** El 26 de diciembre de 2026 se preparó el
CSV diario a partir de [vic_elec.rda de tsibbledata 0.2.0](https://github.com/cran/tsibbledata/blob/119b97d95e9fc7c20ebc41be2ae7d30d3cbc2328/data/vic_elec.rda) [\[5\]](#ref-5).
Se agruparon los registros, se calcularon las variables indicadas y se
adaptaron los encabezados. Se conserva la [licencia GPL versión 3](./LICENCIA-DATOS.txt)
indicada en la [descripción de esa versión](https://github.com/cran/tsibbledata/blob/119b97d95e9fc7c20ebc41be2ae7d30d3cbc2328/DESCRIPTION) [\[6\]](#ref-6).

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] R. J. Hyndman y G. Athanasopoulos, *Forecasting: Principles and Practice*, 3.ª ed. Melbourne, Australia: OTexts, 2021, cap. 10, “Dynamic regression models,” y [prefacio](https://otexts.com/fpp3/preface.html). [En línea]. Disponible en: <https://otexts.com/fpp3/dynamic-regression.html#example-forecasting-electricity-demand>. Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] M. O’Hara-Wild, R. Hyndman, E. Wang y R. Godahewa, “Half-hourly electricity demand for Victoria, Australia,” *tsibbledata*, documentación de `vic_elec`, s. f. [En línea]. Disponible en: <https://tsibbledata.tidyverts.org/reference/vic_elec.html>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] R Core Team, “Fitting Linear Models,” *R Documentation*, paquete `stats`, entrada `lm`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/stats/html/lm.html>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] R Core Team, “Predict method for Linear Model Fits,” *R Documentation*, paquete `stats`, entrada `predict.lm`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/stats/html/predict.lm.html>. Consultado: 29 dic. 2026.

<a id="ref-5"></a>
[5] M. O’Hara-Wild, R. Hyndman y E. Wang, “vic_elec.rda,” *tsibbledata*, ver. 0.2.0, GitHub, rev. `119b97d`, 4 jun. 2020. [En línea]. Disponible en: <https://github.com/cran/tsibbledata/blob/119b97d95e9fc7c20ebc41be2ae7d30d3cbc2328/data/vic_elec.rda>. Consultado: 29 dic. 2026.

<a id="ref-6"></a>
[6] M. O’Hara-Wild, R. Hyndman y E. Wang, “Diverse Datasets for tsibble, archivo DESCRIPTION,” *tsibbledata*, ver. 0.2.0, GitHub, rev. `119b97d`, 4 jun. 2020. [En línea]. Disponible en: <https://github.com/cran/tsibbledata/blob/119b97d95e9fc7c20ebc41be2ae7d30d3cbc2328/DESCRIPTION>. Consultado: 29 dic. 2026.
