# Ejemplo 1. ¿Cuántos días registró Temuco temperaturas mínimas bajo cero en 2024?

El 28 de junio la estación Maquehue registró una mínima de 0,0 °C.
¿Se cuenta ese día? La respuesta cambia el resultado anual y depende
de un solo carácter en el código.

**Dificultad básica.** Se comparan un ciclo con una condición y una operación sobre un vector.

## Uso de R en climatología

El Pacific Climate Impacts Consortium desarrolló en R el paquete
[climdex.pcic](https://github.com/pacificclimate/climdex.pcic) para
calcular índices de extremos climáticos. Uno de ellos, **FD** (*Frost Days*),
cuenta los días del año cuya temperatura mínima es estrictamente
inferior a 0 °C [\[1\]](#ref-1). La [definición de Climdex](https://www.climdex.org/learn/indices/)
permite identificar la condición que se debe programar [\[2\]](#ref-2).

Este ejemplo implementa ese conteo en R base y lo aplica a observaciones
chilenas. El código es una adaptación didáctica propia. El paquete del
consorcio sirve como referencia y no se necesita para ejecutar el ejemplo.

## Datos y procedencia

La [Dirección Meteorológica de Chile](https://climatologia.meteochile.gob.cl/application/anual/temperaturaMinimaAnual/380013/2024)
publica el anuario de mínimas diarias de la estación Maquehue, Temuco Ad.
(código 380013) [\[3\]](#ref-3). El archivo [maquehue_2024.csv](./maquehue_2024.csv)
reorganiza la tabla de días y meses en dos columnas, `fecha` y `minima_c`.
Contiene 366 observaciones, incluido el 29 de febrero. Las celdas de
fechas inexistentes, como el 31 de abril, se omiten.

El programa comprueba que las fechas coincidan con el calendario de 2024
y que todas las temperaturas sean números finitos. Así, un dato faltante
no puede confundirse con un día sin helada.

## Ejecución

Abre el proyecto en RStudio. Desde la raíz del repositorio, ejecuta
el [programa completo](./main.R) en la consola de R.

```r
source("ejemplos/ejemplo-1/main.R", encoding = "UTF-8")
```

El programa funciona sin conexión a Internet y sin instalar paquetes.

## Dos formas de contar los días

### Recorrido con ciclo y condicional

El ciclo visita cada mínima. Si es menor que cero, se suma una unidad
al contador entero.

```r
total_ciclo <- 0L
for (temperatura in minimas) {
  if (temperatura < 0) {
    total_ciclo <- total_ciclo + 1L
  }
}
```

### Comparación vectorizada

R compara los 366 valores con cero. Cada posición del vector lógico
representa un día. Al sumar y promediar, cada `TRUE` vale 1 y cada
`FALSE` vale 0.

```r
bajo_cero <- minimas < 0
total_vector <- sum(bajo_cero)
porcentaje <- 100 * mean(bajo_cero)
```

Ambas soluciones recorren los datos en tiempo lineal, O(n). El ciclo
mantiene un contador. La segunda solución almacena un vector lógico que
se puede reutilizar para seleccionar fechas con `datos$fecha[bajo_cero]`.

## Resultado reproducible

```text
Maquehue, Temuco | 2024
Días con registro: 366
Bajo cero con for e if: 51
Bajo cero con sum: 51
Porcentaje bajo cero: 13.93 %
Mínimas de 0 °C: 01/04, 28/06, 15/09, 12/10
Días con mínima de 0 °C o menos: 55
Mínima del año: -5.2 °C el 29/07/2024
Todas las comprobaciones fueron exitosas.
```

Los 51 días bajo cero representan el 13,93 % del año. Al usar
`<= 0` se suman cuatro fechas con exactamente 0 °C, entre ellas el
28 de junio. La mínima anual y su fecha coinciden con el resumen del
anuario. El programa usa `stopifnot()` para verificar esos dos valores,
la equivalencia entre los métodos y la diferencia entre ambos umbrales.

## Comprobación independiente

Para verificar el conteo por mes, ejecuta esta línea después del script.

```r
table(format(datos$fecha[bajo_cero], "%m"))
```

| Mes | Abr | May | Jun | Jul | Ago | Sep | Oct | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Días bajo cero | 1 | 10 | 5 | 19 | 10 | 4 | 2 | 51 |

Los demás meses no registraron mínimas bajo cero en el archivo.

**Alcance del resultado.** La [serie histórica de la DMC](https://climatologia.meteochile.gob.cl/application/historico/indiceClimaticoTendencia/380013/136)
también define un día con helada como aquel cuya mínima es inferior a
0 °C. Para Maquehue en 2024, esa serie indica 8 días [\[4\]](#ref-4).
Al aplicar el mismo criterio a las mínimas del anuario [\[3\]](#ref-3),
obtenemos 51 días en el año, 19 de ellos solo en julio.

Incluir las mínimas de exactamente 0 °C elevaría el conteo a 55 días.
Por tanto, la elección entre `<` y `<=` no explica la diferencia.
Las fuentes consultadas no permiten determinar su causa. El resultado
de este ejemplo corresponde al conteo reproducible sobre el anuario.

## Análisis del lenguaje R

El ciclo mantiene un contador. La expresión `minimas < 0` crea un vector
lógico con un valor por fecha. Ambas soluciones examinan las 366 mínimas,
pero el vector ocupa espacio adicional y se puede reutilizar. Por ejemplo,
`sum(bajo_cero)` cuenta los días y `datos$fecha[bajo_cero]` permite ver
exactamente cuáles fueron.

## Evidencia de ejecución

![RStudio muestra los 366 registros y los dos conteos de 51 días bajo cero](./ejecucion.png)

*Figura 1. El ciclo y la comparación vectorizada coinciden en 51 días bajo cero. Al incluir los días con mínima de 0 °C, el total sube a 55. Elaboración propia con datos de la Dirección Meteorológica de Chile.*

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] D. Bronaugh, “climdex.pcic: PCIC Implementation of Climdex Routines,” Pacific Climate Impacts Consortium, ver. 1.2-0, 7 oct. 2024. [En línea]. Disponible en: [archivo DESCRIPTION](https://github.com/pacificclimate/climdex.pcic/blob/011cb7828dfef1722d64e2fc207d2d9975280378/DESCRIPTION). Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] Climdex, “Indices,” *Climdex*, apartado FD (Number of frost days), s. f. [En línea]. Disponible en: <https://www.climdex.org/learn/indices/>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] Dirección Meteorológica de Chile, “Anuario temperatura mínima diaria,” *Servicios Climáticos*, estación Maquehue, Temuco Ad. (380013), datos de 2024, s. f. [En línea]. Disponible en: <https://climatologia.meteochile.gob.cl/application/anual/temperaturaMinimaAnual/380013/2024>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] Dirección Meteorológica de Chile, “Índice climático y tendencia,” *Servicios Climáticos*, días con heladas, estación Maquehue, Temuco Ad. (380013), s. f. [En línea]. Disponible en: <https://climatologia.meteochile.gob.cl/application/historico/indiceClimaticoTendencia/380013/136>. Consultado: 29 dic. 2026.
