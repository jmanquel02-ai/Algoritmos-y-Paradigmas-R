# Tutorial de programación en R

**Universidad de La Frontera**  
**Ingeniería Civil Informática**  
**Algoritmos y Paradigmas (ICC507-1)**

---

## Introducción

El presente tutorial está dirigido a estudiantes que poseen
conocimientos previos de programación, pero que no necesariamente
están familiarizados con el lenguaje R.

A través de explicaciones, ejemplos y ejercicios prácticos,
se abordarán progresivamente los fundamentos del lenguaje,
sus estructuras de datos, paradigmas de programación y
herramientas de desarrollo.

## Objetivo

Desarrollar las competencias necesarias para implementar,
ejecutar, comprender y depurar programas en R, aprovechando
las características particulares del lenguaje.

## Contenidos

1. Preparación del entorno.
2. Primer programa.
3. Fundamentos.
4. Control de flujo.
5. Modularización.
6. Estructuras de datos.
7. Paradigmas de programación.
8. Bibliotecas.
9. Manejo de errores.
10. Pruebas y depuración.

---

## 1. Preparación del entorno

Para comenzar a programar en R se requiere instalar el
lenguaje y disponer de una herramienta que facilite la
escritura, ejecución y depuración del código.

En este tutorial se utilizará RStudio como entorno de
desarrollo integrado (IDE).

### 1.1. Herramientas utilizadas

| Herramienta | Versión utilizada | Propósito |
|---|---|---|
| R | 4.6.2 | Ejecución del código |
| RStudio | 2026.12.0.298 | Desarrollo y depuración |
| Windows | 11 x64 | Sistema operativo |

Estas versiones corresponden al entorno utilizado durante
el desarrollo del presente tutorial.

### 1.2. Instalación de R

1. Acceder al sitio oficial de CRAN:
   https://cran.r-project.org/

2. Seleccionar la opción `Download R for Windows`.

3. Ingresar en la sección `base`.

4. Descargar el instalador de R para Windows.

5. Ejecutar el instalador y seguir las instrucciones.

6. Mantener las opciones predeterminadas, salvo que se
   requiera una configuración específica.

7. Finalizar la instalación.

### 1.3. Instalación de RStudio

RStudio es un entorno de desarrollo integrado que facilita
la escritura, ejecución, visualización y depuración de
programas en R.

1. Acceder al sitio oficial de Posit:
   https://posit.co/download/rstudio-desktop/

2. Descargar RStudio Desktop en su edición gratuita.

3. Ejecutar el instalador.

4. Seguir las instrucciones del asistente de instalación.

5. Abrir RStudio.

### 1.4. Reconocimiento del entorno de desarrollo

RStudio organiza sus herramientas en diferentes paneles.

| Panel | Función |
|---|---|
| Source | Escritura y edición de scripts. |
| Console | Ejecución de instrucciones y visualización de resultados. |
| Environment | Visualización de los objetos creados. |
| History | Historial de instrucciones ejecutadas. |
| Files | Administración de archivos y directorios. |
| Plots | Visualización de gráficos. |
| Packages | Administración de paquetes. |
| Help | Consulta de documentación. |

El panel Source aparece al crear o abrir un script.

### 1.5. Creación de un proyecto

Un proyecto de RStudio permite organizar los archivos
relacionados con un programa y establecer un directorio
de trabajo común.

Para crear un proyecto se deben realizar los siguientes pasos:

1. Seleccionar `File`.
2. Seleccionar `New Project`.
3. Seleccionar `New Directory`.
4. Seleccionar `New Project`.
5. Asignar un nombre al proyecto.
6. Elegir la ubicación donde será almacenado.
7. Presionar `Create Project`.

Si se dispone de un directorio existente, se puede
seleccionar la opción `Existing Directory`.

En el caso de este repositorio, también es posible abrir
directamente el archivo `Algoritmos-y-Paradigmas-R.Rproj`
ubicado en el directorio principal.

### 1.6. Verificación del entorno

Para comprobar que R se encuentra correctamente instalado,
se pueden ejecutar las siguientes instrucciones en la consola.

#### Consultar la versión de R

```r
R.version.string
```

Resultado obtenido:

```text
[1] "R version 4.6.2 (2026-10-29 ucrt)"
```

#### Consultar la versión de RStudio

```r
RStudio.Version()$version
```

Resultado obtenido:

```text
[1] '2026.12.0.298'
```

#### Consultar el directorio de trabajo

```r
getwd()
```

Esta función devuelve la ruta del directorio de trabajo
actual.

#### Consultar los archivos disponibles

```r
list.files()
```

Esta función permite visualizar los archivos y directorios
no ocultos presentes en el directorio de trabajo.

#### Consultar la información de la sesión

```r
sessionInfo()
```

Esta función proporciona información sobre la versión de R,
el sistema operativo, la plataforma y los paquetes cargados
durante la sesión.

---

## 2. Primer programa

Una vez configurado el entorno de desarrollo, se procederá
a crear un primer programa utilizando R.

### 2.1. Creación de un script

Un script es un archivo de texto que contiene instrucciones
que pueden almacenarse, modificarse y ejecutarse posteriormente.

Los scripts de R utilizan habitualmente la extensión `.R`.

Para crear un script en RStudio:

1. Seleccionar `File`.
2. Seleccionar `New File`.
3. Seleccionar `R Script`.

También se puede utilizar la combinación de teclas
`Ctrl + Shift + N` en Windows.

### 2.2. Escritura del código

Escribir las siguientes instrucciones en el editor:

```r
# Primer programa en R

mensaje <- "Hola, mundo!"

print(mensaje)
```

### 2.3. Explicación del código

| Elemento | Descripción |
|---|---|
| `#` | Permite introducir comentarios. |
| `mensaje` | Nombre de la variable. |
| `<-` | Operador de asignación. |
| `"Hola, mundo!"` | Cadena de caracteres. |
| `print()` | Función que muestra un objeto en la consola. |

### 2.4. Ejecución del programa

Guardar el archivo con el nombre `01_hola_mundo.R`.

En RStudio se puede ejecutar el código seleccionado
mediante `Ctrl + Enter` o ejecutar el script completo
mediante la opción `Source`.

R permite ejecutar estas instrucciones sin realizar
una compilación manual previa.

### 2.5. Resultado esperado

```text
[1] "Hola, mundo!"
```

El indicador `[1]` representa el índice del primer
elemento mostrado en esa línea de la salida.

### 2.6. Actividad de comprobación

Modificar el programa anterior para almacenar el nombre
del estudiante y mostrar un mensaje de bienvenida.

```r
nombre <- "Jonathan"

print(paste("Bienvenido a R,", nombre))
```

Resultado esperado:

```text
[1] "Bienvenido a R, Jonathan"
```

La función `paste()` permite combinar diferentes
elementos en una cadena de caracteres.


### 2.7. Evidencia de ejecución

En la siguiente figura se presenta el entorno de desarrollo
RStudio, donde se observa el código fuente del primer
programa, las variables almacenadas en el entorno de
ejecución y los resultados obtenidos en la consola.

![Interfaz de RStudio y ejecución del primer programa](./imagenes/01_hola_mundo.png)

*Figura 1. Entorno de desarrollo RStudio y ejecución
del primer programa en R. Fuente: elaboración propia.*

### 2.8. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en el siguiente enlace:

[Consultar código fuente: 01_hola_mundo.R](./scripts/01_hola_mundo.R)


---

## 3. Fundamentos del lenguaje R

En este capítulo se presentan los elementos fundamentales
del lenguaje R, incluyendo la asignación de variables,
constantes, tipos de datos y operadores.

### 3.1. Variables y asignación

R es un lenguaje de tipado dinámico, por lo que no es
necesario declarar explícitamente el tipo de una variable
antes de utilizarla.

El operador de asignación utilizado convencionalmente
en R es `<-`.

A continuación, se almacenarán los datos académicos
de un estudiante universitario.

```r
nombre <- "Jonathan"
carrera <- "Ingeniería Civil Informática"
año_ingreso <- 2024L
estudiante <- TRUE
```

Para visualizar el contenido de las variables se utiliza
la función `print()`.

```r
print(nombre)
print(carrera)
print(año_ingreso)
print(estudiante)
```

Resultado esperado:

```text
[1] "Jonathan"
[1] "Ingeniería Civil Informática"
[1] 2024
[1] TRUE
```

R también admite el operador `=` para realizar asignaciones
en determinados contextos. En este tutorial se utilizará
preferentemente `<-`.

#### Comparación con Python

| Operación | Python | R |
|---|---|---|
| Asignación | `x = 10` | `x <- 10` |
| Mostrar información | `print(x)` | `print(x)` |
| Valor verdadero | `True` | `TRUE` |
| Valor falso | `False` | `FALSE` |
| Comentarios | `# comentario` | `# comentario` |

### 3.2. Constantes

R proporciona constantes y valores predefinidos que
pueden utilizarse directamente en los programas.

| Constante | Descripción |
|---|---|
| `pi` | Valor aproximado de π. |
| `TRUE` | Valor lógico verdadero. |
| `FALSE` | Valor lógico falso. |
| `LETTERS` | Letras mayúsculas del alfabeto inglés. |
| `letters` | Letras minúsculas del alfabeto inglés. |

Por ejemplo, para calcular el área de un círculo
se puede utilizar la constante `pi`.

```r
radio <- 5
area <- pi * radio^2

print(area)
```

Resultado esperado:

```text
[1] 78.53982
```

También es habitual utilizar nombres en mayúsculas
para identificar valores que se desea mantener
constantes durante la ejecución.

```r
NOTA_APROBACION <- 4.0
```

Esta convención facilita la lectura del código,
aunque no impide que el valor sea reasignado.

### 3.3. Tipos de datos

R dispone de distintos tipos de datos para representar
información numérica, textual y lógica.

| Tipo | Descripción | Ejemplo |
|---|---|---|
| double | Número de doble precisión | `5.5` |
| integer | Número entero | `2024L` |
| character | Cadena de caracteres | `"Jonathan"` |
| logical | Valor lógico | `TRUE` |
| complex | Número complejo | `2 + 3i` |
| raw | Secuencia de bytes | `as.raw(10)` |

La función `typeof()` permite consultar el tipo
interno de un objeto.

Utilizando las variables definidas anteriormente:

```r
print(typeof(nombre))
print(typeof(carrera))
print(typeof(año_ingreso))
print(typeof(estudiante))
```

Resultado esperado:

```text
[1] "character"
[1] "character"
[1] "integer"
[1] "logical"
```

Una particularidad de R es que los números escritos
sin sufijo, incluso aquellos sin parte decimal, se
representan normalmente mediante el tipo `double`.

Para representar explícitamente un número entero
se utiliza el sufijo `L`.

```r
print(typeof(2024))
print(typeof(2024L))
```

Resultado esperado:

```text
[1] "double"
[1] "integer"
```

### 3.4. Operadores aritméticos

Los operadores aritméticos permiten realizar operaciones
matemáticas entre valores numéricos.

| Operador | Operación | Ejemplo | Resultado |
|---|---|---|---|
| `+` | Suma | `10 + 3` | 13 |
| `-` | Resta | `10 - 3` | 7 |
| `*` | Multiplicación | `10 * 3` | 30 |
| `/` | División | `10 / 3` | 3.333... |
| `^` | Potenciación | `10 ^ 3` | 1000 |
| `%%` | Módulo | `10 %% 3` | 1 |
| `%/%` | División entera | `10 %/% 3` | 3 |

Ejemplo:

```r
a <- 10
b <- 3

print(a + b)
print(a - b)
print(a * b)
print(a / b)
print(a ^ b)
print(a %% b)
print(a %/% b)
```

### 3.5. Operadores relacionales

Los operadores relacionales permiten comparar valores
y obtener resultados lógicos.

| Operador | Descripción | Ejemplo | Resultado |
|---|---|---|---|
| `==` | Igualdad | `10 == 3` | FALSE |
| `!=` | Diferencia | `10 != 3` | TRUE |
| `>` | Mayor que | `10 > 3` | TRUE |
| `<` | Menor que | `10 < 3` | FALSE |
| `>=` | Mayor o igual | `10 >= 3` | TRUE |
| `<=` | Menor o igual | `10 <= 3` | FALSE |

Por ejemplo, se puede determinar si un estudiante
cumple con la calificación mínima de aprobación.

```r
nota <- 5.5
aprobado <- nota >= NOTA_APROBACION

print(aprobado)
```

Resultado esperado:

```text
[1] TRUE
```

### 3.6. Operadores lógicos

Los operadores lógicos permiten combinar o negar
expresiones booleanas.

| Operador | Descripción |
|---|---|
| `&` | Conjunción lógica elemento a elemento. |
| `\|` | Disyunción lógica elemento a elemento. |
| `!` | Negación lógica. |
| `&&` | Conjunción lógica de cortocircuito. |
| `\|\|` | Disyunción lógica de cortocircuito. |

Los operadores `&&` y `||` se utilizan con condiciones
lógicas individuales y permiten evitar la evaluación
de la segunda expresión cuando la primera determina
el resultado.

Ejemplo:

```r
nota <- 5.5
asistencia <- 85

aprobado <- nota >= 4.0 && asistencia >= 75

print(aprobado)
```

Resultado esperado:

```text
[1] TRUE
```

En este ejemplo, el estudiante debe cumplir
simultáneamente con una calificación mínima de 4.0
y una asistencia igual o superior al 75 %.

### 3.7. Conversión de tipos de datos

R permite convertir objetos de un tipo de dato a otro
mediante funciones específicas.

| Función | Conversión |
|---|---|
| `as.numeric()` | Numérico. |
| `as.integer()` | Entero. |
| `as.character()` | Cadena de caracteres. |
| `as.logical()` | Lógico. |

Ejemplo:

```r
texto <- "2024"
numero <- as.integer(texto)

print(numero)
print(typeof(numero))
```

Resultado esperado:

```text
[1] 2024
[1] "integer"
```

### 3.8. Valores especiales

R dispone de valores especiales que permiten representar
diferentes situaciones durante el procesamiento de datos.

| Valor | Significado |
|---|---|
| `NA` | Dato faltante o desconocido. |
| `NULL` | Ausencia de un valor u objeto. |
| `NaN` | Resultado numérico indefinido. |
| `Inf` | Infinito positivo. |
| `-Inf` | Infinito negativo. |

Ejemplo:

```r
print(10 / 0)
print(0 / 0)
print(is.na(NA))
print(is.null(NULL))
```

Resultado esperado:

```text
[1] Inf
[1] NaN
[1] TRUE
[1] TRUE
```

El tratamiento de estos valores resulta especialmente
importante al trabajar con conjuntos de datos incompletos.

### 3.9. Introducción a las operaciones vectorizadas

Una de las características más representativas de R
es su capacidad para realizar operaciones sobre
vectores completos sin escribir ciclos explícitos.

Por ejemplo, se desea aumentar en cinco décimas las
calificaciones de un grupo de estudiantes.

```r
notas <- c(4.5, 5.0, 3.5, 6.0)

notas_actualizadas <- notas + 0.5

print(notas_actualizadas)
```

Resultado esperado:

```text
[1] 5.0 5.5 4.0 6.5
```

La función `c()` permite construir un vector.
La suma se aplica a cada elemento mediante una
sola expresión.

Esta característica facilita el procesamiento de
colecciones de datos y constituye una de las
principales particularidades del lenguaje R.

### 3.10. Actividad de comprobación

Un estudiante universitario necesita calcular su
calificación final considerando tres evaluaciones
con diferentes ponderaciones.

| Evaluación | Calificación | Ponderación |
|---|---|---|
| Evaluación 1 | 5.0 | 30 % |
| Evaluación 2 | 4.5 | 30 % |
| Evaluación 3 | 6.0 | 40 % |

Se deberá calcular el promedio ponderado y determinar
si el estudiante cumple con la calificación mínima
de aprobación.

```r
nota1 <- 5.0
nota2 <- 4.5
nota3 <- 6.0

promedio <- nota1 * 0.30 +
            nota2 * 0.30 +
            nota3 * 0.40

aprobado <- promedio >= NOTA_APROBACION

print(paste("Estudiante:", nombre))
print(paste("Carrera:", carrera))
print(paste("Año de ingreso:", año_ingreso))
print(paste("Promedio:", promedio))
print(paste("Aprobado:", aprobado))
```

Resultado esperado:

```text
[1] "Estudiante: Jonathan"
[1] "Carrera: Ingeniería Civil Informática"
[1] "Año de ingreso: 2024"
[1] "Promedio: 5.25"
[1] "Aprobado: TRUE"
```

#### Alternativa vectorizada

El mismo problema puede resolverse utilizando
vectores y operaciones vectorizadas.

```r
calificaciones <- c(5.0, 4.5, 6.0)
ponderaciones <- c(0.30, 0.30, 0.40)

promedio <- sum(calificaciones * ponderaciones)

print(promedio)
```

Resultado esperado:

```text
[1] 5.25
```

En esta implementación, cada calificación se multiplica
por su ponderación correspondiente y posteriormente
se suman los resultados mediante la función `sum()`.

### 3.11. Evidencia de ejecución

En la siguiente figura se presentan los resultados
obtenidos mediante la ejecución del script de fundamentos
en RStudio.

Se observa que tanto el cálculo tradicional del promedio
ponderado como su implementación vectorizada producen
el mismo resultado (5,25). Asimismo, se verifica la
condición de aprobación mediante operadores relacionales.

Para comprobar la equivalencia de ambas implementaciones
se utilizó la función `stopifnot()`, junto con
`all.equal()` e `isTRUE()`, permitiendo detectar posibles
diferencias en los resultados numéricos.

![Ejecución del script de fundamentos](./imagenes/02_fundamentos.png)

*Figura 2. Ejecución y comprobación de los fundamentos
del lenguaje R. Fuente: elaboración propia.*

### 3.12. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en el siguiente enlace:

[Consultar código fuente: 02_fundamentos.R](./scripts/02_fundamentos.R)

### Referencia del capítulo

R Core Team. *An Introduction to R*.

https://cran.r-project.org/doc/manuals/r-release/R-intro.html


---

## 4. Control de flujo

Las estructuras de control permiten modificar el orden de
ejecución de las instrucciones de un programa mediante
condiciones e iteraciones.

### 4.1. Estructuras condicionales

R permite tomar decisiones mediante las instrucciones
`if`, `else if` y `else`.

En el siguiente ejemplo se clasifica la calificación
de un estudiante según su rendimiento académico.

```r
nota <- 5.5

if (nota >= 6.0) {
  print("Rendimiento destacado")
} else if (nota >= 4.0) {
  print("Aprobado")
} else {
  print("Reprobado")
}
```

Resultado esperado:

```text
[1] "Aprobado"
```

La estructura evalúa las condiciones en orden y ejecuta
el primer bloque cuya condición resulte verdadera.

### 4.2. Condicionales vectorizados

La función `ifelse()` permite evaluar condiciones sobre
múltiples elementos de un vector.

```r
notas <- c(5.5, 3.2, 6.1, 4.0, 2.8)

resultado <- ifelse(notas >= 4.0, "Aprobado", "Reprobado")

print(resultado)
```

Resultado esperado:

```text
[1] "Aprobado" "Reprobado" "Aprobado" "Aprobado" "Reprobado"
```

A diferencia de `if`, que requiere una única condición
lógica, `ifelse()` permite evaluar cada elemento de
un vector y generar un resultado correspondiente.

### 4.3. Estructuras iterativas

Las estructuras iterativas permiten repetir un conjunto
de instrucciones.

| Estructura | Funcionamiento |
|---|---|
| `for` | Recorre los elementos de una secuencia. |
| `while` | Repite instrucciones mientras se cumpla una condición. |
| `repeat` | Repite instrucciones hasta que se interrumpe explícitamente. |

#### Ciclo for

```r
notas <- c(5.5, 3.2, 6.1, 4.0, 2.8)

for (nota in notas) {
  print(nota)
}
```

El ciclo recorre cada elemento del vector y muestra
su contenido en la consola.

#### Ciclo while

```r
contador <- 1

while (contador <= 5) {
  print(contador)
  contador <- contador + 1
}
```

El ciclo se ejecuta mientras el contador sea menor
o igual a cinco.

#### Ciclo repeat

```r
contador <- 1

repeat {
  print(contador)

  if (contador == 5) {
    break
  }

  contador <- contador + 1
}
```

La instrucción `break` permite finalizar el ciclo
cuando se cumple la condición establecida.

### 4.4. Instrucciones de interrupción

R proporciona mecanismos para modificar la ejecución
de las estructuras iterativas.

| Instrucción | Función |
|---|---|
| `break` | Finaliza el ciclo actual. |
| `next` | Omite la iteración actual y continúa con la siguiente. |

El siguiente ejemplo permite mostrar únicamente las
calificaciones aprobatorias.

```r
for (nota in notas) {

  if (nota < 4.0) {
    next
  }

  print(nota)
}
```

Resultado esperado:

```text
[1] 5.5
[1] 6.1
[1] 4
```

### 4.5. Actividad de comprobación

Se requiere desarrollar un programa que permita
determinar la cantidad de estudiantes aprobados,
reprobados y el porcentaje de aprobación de un curso.

Para este ejemplo se establece una calificación
mínima de aprobación de 4.0.

```r
notas <- c(5.5, 3.2, 6.1, 4.0, 2.8)

aprobados <- 0
reprobados <- 0

for (nota in notas) {

  if (nota >= 4.0) {
    aprobados <- aprobados + 1
  } else {
    reprobados <- reprobados + 1
  }

}

porcentaje <- aprobados / length(notas) * 100

print(paste("Aprobados:", aprobados))
print(paste("Reprobados:", reprobados))
print(paste("Porcentaje de aprobación:", porcentaje, "%"))
```

Resultado esperado:

```text
[1] "Aprobados: 3"
[1] "Reprobados: 2"
[1] "Porcentaje de aprobación: 60 %"
```

#### Alternativa vectorizada

El mismo problema puede resolverse aprovechando
las operaciones vectorizadas de R.

```r
aprobados <- sum(notas >= 4.0)
reprobados <- sum(notas < 4.0)
porcentaje <- mean(notas >= 4.0) * 100
```

En las operaciones numéricas anteriores, R convierte
los valores lógicos `TRUE` y `FALSE` en 1 y 0,
respectivamente.

Esto permite contar la cantidad de estudiantes
aprobados y calcular su proporción sin utilizar
ciclos explícitos.

### 4.6. Evidencia de ejecución

En la siguiente figura se presentan los resultados
de la ejecución de las estructuras de control y la
comprobación de la equivalencia entre las soluciones
iterativa y vectorizada.

![Control de flujo en R](./imagenes/03_control_flujo.png)

*Figura 3. Ejecución de estructuras de control de flujo
en R. Fuente: elaboración propia.*

### 4.7. Código fuente

[Consultar código fuente: 03_control_flujo.R](./scripts/03_control_flujo.R)

### Referencias del capítulo

- R Core Team. [Control Flow](https://stat.ethz.ch/R-manual/R-devel/library/base/html/Control.html).
- R Core Team. [Conditional Element Selection](https://stat.ethz.ch/R-manual/R-devel/library/base/html/ifelse.html).