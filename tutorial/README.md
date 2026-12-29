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

1. [Preparación del entorno](#1-preparación-del-entorno)
2. [Primer programa](#2-primer-programa)
3. [Fundamentos del lenguaje R](#3-fundamentos-del-lenguaje-r)
4. [Control de flujo](#4-control-de-flujo)
5. [Modularización](#5-modularización)
6. [Estructuras de datos](#6-estructuras-de-datos)
7. [Paradigmas de programación](#7-paradigmas-de-programación)
8. [Bibliotecas y paquetes](#8-bibliotecas-y-paquetes)
9. [Manejo de errores](#9-manejo-de-errores)
10. [Pruebas y depuración](#10-pruebas-y-depuración)

[Referencias](#referencias)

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

1. Acceder al sitio oficial de CRAN [\[1\]](#ref-1):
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

1. Acceder al sitio oficial de Posit [\[2\]](#ref-2):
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
constantes, tipos de datos y operadores [\[3\]](#ref-3).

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
anio_ingreso <- 2024L
estudiante <- TRUE
```

Para visualizar el contenido de las variables se utiliza
la función `print()`.

```r
print(nombre)
print(carrera)
print(anio_ingreso)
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

### 3.2. Variables predefinidas y palabras reservadas

R proporciona variables predefinidas que se pueden usar directamente.
Por ejemplo, `pi` contiene una aproximación de π y los vectores `letters`
y `LETTERS` contienen las 26 letras del alfabeto inglés en minúsculas
y mayúsculas, respectivamente [\[4\]](#ref-4).

Estos nombres se pueden **enmascarar**. Si escribes `pi <- 3`, R crea
una variable que oculta el valor predefinido en ese entorno. La siguiente
prueba usa un entorno local para conservar intacta tu sesión.

```r
local({
  pi <- 3
  print(pi)        # 3
  print(base::pi)  # 3.141593 con la precisión predeterminada
})
```

En cambio, `TRUE`, `FALSE`, `NULL`, `NA` e `Inf` son **palabras reservadas** [\[5\]](#ref-5).
Representan los dos valores lógicos, el objeto nulo, un valor faltante y
el infinito positivo, respectivamente. R no admite una asignación como
`TRUE <- 1`.

Para calcular el área de un círculo usamos el valor predefinido de `pi`.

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
print(typeof(anio_ingreso))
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
print(paste("Año de ingreso:", anio_ingreso))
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

Abre el proyecto en RStudio. Desde la raíz del repositorio,
ejecuta el script completo en la consola.

```r
source("tutorial/scripts/02_fundamentos.R", encoding = "UTF-8")
```

Al final de la salida deben aparecer el promedio `5.25`, el estado
`Aprobado: TRUE` y el mensaje `Todas las comprobaciones fueron exitosas.`

El script compara el promedio ponderado calculado nota por nota
con el resultado de la operación vectorizada. Para hacerlo utiliza
`stopifnot()`, `all.equal()` e `isTRUE()` [\[6\]](#ref-6).

![Ejecución del script de fundamentos](./imagenes/02_fundamentos.png)

*Figura 2. Ejecución y comprobación de los fundamentos
del lenguaje R. Fuente: elaboración propia.*

En las capturas originales puede aparecer el nombre anterior de la
variable del año de ingreso. Al escribir el código, usa `anio_ingreso`,
tal como figura en el script actual. El valor sigue siendo 2024.

### 3.12. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en el siguiente enlace:

[Consultar código fuente: 02_fundamentos.R](./scripts/02_fundamentos.R)


---

## 4. Control de flujo

Las estructuras de control permiten modificar el orden de
ejecución de las instrucciones de un programa mediante
condiciones e iteraciones [\[7\]](#ref-7).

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
múltiples elementos de un vector [\[8\]](#ref-8).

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

Desde la raíz del proyecto, ejecuta en la consola de RStudio el
script de control de flujo. Este archivo define sus propias notas,
por lo que puedes ejecutarlo de forma independiente.

```r
source("tutorial/scripts/03_control_flujo.R", encoding = "UTF-8")
```

El resultado esperado es **3 aprobados y 2 reprobados**. De los cinco
estudiantes, el 60 % alcanza la nota mínima. El script compara los conteos
y el porcentaje obtenidos con el ciclo y con las operaciones vectorizadas.
Si coinciden con los valores esperados, la última línea muestra
`Todas las comprobaciones fueron exitosas.`

![Control de flujo en R](./imagenes/03_control_flujo.png)

*Figura 3. Ejecución de estructuras de control de flujo
en R. Fuente: elaboración propia.*

### 4.7. Código fuente

[Consultar código fuente: 03_control_flujo.R](./scripts/03_control_flujo.R)


## 5. Modularización

La modularización consiste en dividir un programa en componentes
más pequeños y reutilizables, donde cada uno cumple una
responsabilidad específica.

Esta práctica facilita la comprensión, el mantenimiento,
la reutilización del código y la detección de errores.

En este capítulo se reutilizará el problema del cálculo de
calificaciones desarrollado anteriormente, separando las
operaciones en diferentes funciones y archivos.

### 5.1. Funciones y parámetros

Una función es un bloque de código reutilizable que puede
recibir argumentos, realizar operaciones y devolver un resultado.

En R, las funciones se definen mediante la palabra reservada
`function` [\[9\]](#ref-9).

Su estructura general es la siguiente:

```r
nombre_funcion <- function(parametros) {
  instrucciones
  return(resultado)
}
```

A diferencia de otros lenguajes de programación, R permite
omitir la función `return()`, ya que devuelve automáticamente
el resultado de la última expresión evaluada.

Por ejemplo, podemos crear una función que determine si
un estudiante aprueba una asignatura.

```r
determinar_estado <- function(promedio, minimo = 4.0) {
  if (promedio >= minimo) {
    "Aprobado"
  } else {
    "Reprobado"
  }
}
```

En este ejemplo se utilizan dos parámetros:

| Parámetro | Descripción |
|---|---|
| `promedio` | Calificación final del estudiante. |
| `minimo` | Calificación mínima de aprobación, cuyo valor predeterminado es 4.0. |

Para utilizar la función podemos realizar las siguientes llamadas:

```r
determinar_estado(5.25)
determinar_estado(3.50)
determinar_estado(5.25, minimo = 5.5)
```

Resultado esperado:

```text
[1] "Aprobado"
[1] "Reprobado"
[1] "Reprobado"
```

Los parámetros con valores predeterminados permiten modificar
el comportamiento de una función sin necesidad de cambiar
su implementación.

#### Copia al modificar un vector

¿Qué ocurre si una función corrige la primera nota de un vector?
La función devuelve el vector corregido y el original conserva sus valores.

```r
corregir_primera <- function(x) {
  x[1] <- 6
  x
}

original <- c(5, 4, 7)
corregido <- corregir_primera(original)

print(original)   # 5 4 7
print(corregido)  # 6 4 7
stopifnot(identical(original, c(5, 4, 7)),
          identical(corregido, c(6, 4, 7)))
```

R puede compartir el vector mientras solo se lee. Al sustituir el primer
elemento de `x`, se modifica una copia local. Este comportamiento se conoce
como **copia al modificar** [\[10\]](#ref-10). Los entornos de R tienen una semántica diferente.

### 5.2. Cálculo y presentación de resultados

En el capítulo 3 se calculó un promedio ponderado mediante
operaciones aritméticas y vectorizadas.

Podemos encapsular este procedimiento dentro de una función
para reutilizarlo con diferentes estudiantes.

#### Función para calcular el promedio ponderado

```r
calcular_promedio <- function(notas, pesos) {
  stopifnot(
    is.numeric(notas), is.numeric(pesos),
    length(notas) > 0, length(notas) == length(pesos),
    all(is.finite(notas)), all(is.finite(pesos)),
    all(pesos >= 0), sum(pesos) > 0
  )

  stats::weighted.mean(notas, pesos)
}
```

Esta función recibe un vector de calificaciones y otro
de ponderaciones.

Antes de realizar el cálculo, se comprueba que los datos
cumplan las siguientes condiciones:

- Las calificaciones y ponderaciones deben ser numéricas.
- Los vectores deben contener la misma cantidad de elementos.
- Los vectores no deben estar vacíos.
- Los valores deben ser finitos.
- Las ponderaciones no deben ser negativas.
- La suma de las ponderaciones debe ser mayor que cero.

La función `stopifnot()` detiene la ejecución cuando alguna
de las condiciones establecidas no se cumple.

Posteriormente, se utiliza la función `weighted.mean()`,
perteneciente al paquete `stats`, para calcular el promedio
ponderado [\[11\]](#ref-11).

#### Ejemplo de utilización

```r
notas <- c(5.0, 4.5, 6.0)
pesos <- c(30, 30, 40)

promedio <- calcular_promedio(notas, pesos)

print(promedio)
```

Resultado esperado:

```text
[1] 5.25
```

Una característica interesante de `weighted.mean()` es que
normaliza las ponderaciones cuando su suma es distinta de uno,
siempre que dicha normalización sea posible.

Por ejemplo, las siguientes instrucciones producen
el mismo resultado:

```r
weighted.mean(notas, c(0.30, 0.30, 0.40))

weighted.mean(notas, c(30, 30, 40))
```

Resultado esperado:

```text
[1] 5.25
[1] 5.25
```

Esto permite trabajar tanto con proporciones como con
porcentajes enteros.

#### Procedimientos

Un procedimiento es una operación cuyo propósito principal
es realizar una acción, como mostrar información en pantalla
o escribir datos en un archivo.

En R, este comportamiento se implementa mediante funciones.

Por ejemplo, podemos crear una función encargada de presentar
los resultados académicos de un estudiante.

```r
mostrar_resultado <- function(nombre, promedio, minimo = 4.0) {
  estado <- determinar_estado(promedio, minimo)

  cat(sprintf("%s | Promedio %.2f | %s\n",
              nombre, promedio, estado))
}
```

En este caso se utilizan las siguientes funciones:

| Función | Descripción |
|---|---|
| `determinar_estado()` | Determina la condición de aprobación. |
| `sprintf()` | Permite construir cadenas de texto con un formato determinado. |
| `cat()` | Muestra información en la consola. |

El especificador `%.2f` permite mostrar un número con dos
decimales, mientras que `\n` representa un salto de línea.

Ejemplo de utilización:

```r
mostrar_resultado("Jonathan", 5.25)
```

Resultado esperado:

```text
Jonathan | Promedio 5.25 | Aprobado
```

### 5.3. Organización en archivos, módulos y paquetes

A medida que aumenta el tamaño de un programa, resulta
conveniente separar sus componentes en diferentes archivos.

En R es posible organizar funciones relacionadas dentro
de un archivo independiente y utilizarlas desde otro
mediante la función `source()` [\[12\]](#ref-12).

Para este ejemplo se utilizarán dos archivos:

| Archivo | Responsabilidad |
|---|---|
| `funciones_notas.R` | Contiene las funciones de cálculo, evaluación y presentación de resultados. |
| `04_modularizacion.R` | Contiene el programa principal, los datos y las comprobaciones. |

Desde el programa principal se cargan las funciones
mediante la siguiente instrucción:

```r
source("tutorial/scripts/funciones_notas.R",
       encoding = "UTF-8")
```

La función `source()` lee y evalúa las instrucciones
contenidas en el archivo indicado.

De esta manera, las funciones definidas quedan disponibles
para su utilización durante la ejecución del programa.

No es necesario mantener ambos archivos abiertos en RStudio
ni ejecutarlos manualmente por separado.

#### Paquetes en R

Los paquetes permiten organizar y distribuir funciones,
datos, documentación y otros recursos reutilizables.

R incorpora diversos paquetes en su instalación estándar
y permite instalar paquetes adicionales.

En este capítulo se utiliza el paquete `stats`, que contiene
funciones relacionadas con el análisis estadístico.

```r
stats::weighted.mean(notas, pesos)
```

El operador `::` permite acceder a una función exportada
por un paquete específico [\[13\]](#ref-13).

A diferencia de un archivo cargado mediante `source()`,
un paquete dispone de su propio espacio de nombres
(*namespace*), lo que permite organizar sus componentes
y controlar cuáles se encuentran disponibles para el usuario.

La instalación y utilización de paquetes externos se
abordará en el capítulo 8.

### 5.4. Actividad de comprobación

Se desea desarrollar un programa modular que permita
calcular el promedio ponderado de dos estudiantes
y determinar su condición de aprobación.

Se consideran las siguientes calificaciones ficticias:

| Estudiante | Evaluación 1 | Evaluación 2 | Evaluación 3 |
|---|---|---|---|
| Jonathan | 5.0 | 4.5 | 6.0 |
| Ana | 3.0 | 4.0 | 3.5 |

Las ponderaciones correspondientes son:

| Evaluación | Ponderación |
|---|---|
| Evaluación 1 | 30 % |
| Evaluación 2 | 30 % |
| Evaluación 3 | 40 % |

El programa deberá:

1. Cargar las funciones desde un archivo independiente.
2. Calcular el promedio ponderado de cada estudiante.
3. Determinar su condición de aprobación.
4. Mostrar los resultados en la consola.
5. Modificar el mínimo de aprobación para comprobar la reutilización de las funciones.
6. Verificar automáticamente los resultados obtenidos.

#### Implementación del programa principal

```r
# Cargar las funciones
source("tutorial/scripts/funciones_notas.R",
       encoding = "UTF-8")

# Definir ponderaciones
pesos <- c(30, 30, 40)

# Calcular los promedios
promedio_jonathan <- calcular_promedio(c(5.0, 4.5, 6.0), pesos)

promedio_ana <- calcular_promedio(c(3.0, 4.0, 3.5), pesos)

# Mostrar resultados
mostrar_resultado("Jonathan", promedio_jonathan)
mostrar_resultado("Ana", promedio_ana)

# Modificar el mínimo de aprobación
cat("Con un mínimo de 5.50\n")

mostrar_resultado("Jonathan", promedio_jonathan,
                  minimo = 5.5)
```

#### Verificación de resultados

Para comprobar el funcionamiento del programa se utilizan
las funciones `stopifnot()`, `all.equal()` e `isTRUE()`.

```r
stopifnot(
  isTRUE(all.equal(promedio_jonathan, 5.25)),
  isTRUE(all.equal(promedio_ana, 3.50)),
  isTRUE(all.equal(
    calcular_promedio(c(5, 4.5, 6), pesos / 100),
    promedio_jonathan
  )),
  determinar_estado(4.0) == "Aprobado",
  determinar_estado(promedio_ana) == "Reprobado",
  determinar_estado(promedio_jonathan,
                    minimo = 5.5) == "Reprobado"
)

cat("Todas las comprobaciones fueron exitosas.\n")
```

Estas comprobaciones permiten verificar los promedios
calculados, la equivalencia entre distintas formas de
expresar las ponderaciones y el comportamiento de las
funciones frente a diferentes criterios de aprobación.

#### Ejecución del programa

Desde la consola de RStudio, utilizando como directorio
de trabajo la raíz del proyecto, ejecutar:

```r
source("tutorial/scripts/04_modularizacion.R",
       encoding = "UTF-8")
```

Resultado esperado:

```text
Jonathan | Promedio 5.25 | Aprobado
Ana | Promedio 3.50 | Reprobado
Con un mínimo de 5.50
Jonathan | Promedio 5.25 | Reprobado
Todas las comprobaciones fueron exitosas.
```

#### Actividad complementaria

Modificar el mínimo de aprobación de Ana a 3.5 mediante
la siguiente instrucción:

```r
mostrar_resultado("Ana", promedio_ana, minimo = 3.5)
```

¿El resultado corresponde a un estudiante aprobado
o reprobado?

Analizar cómo influye el operador relacional `>=`
en el resultado obtenido.

### 5.5. Evidencia de ejecución

En la siguiente figura se presentan los resultados
obtenidos mediante la ejecución del programa modular
en RStudio.

Se observa que Jonathan obtiene un promedio ponderado
de 5,25, mientras que Ana obtiene un promedio de 3,50.

Al modificar la calificación mínima de aprobación
de 4,0 a 5,5, la condición de Jonathan cambia de
aprobado a reprobado, manteniendo el mismo promedio.

Este comportamiento demuestra que es posible modificar
el criterio de aprobación mediante parámetros sin
alterar la implementación de las funciones.

Asimismo, se comprueba que todas las verificaciones
automáticas se completaron exitosamente.

![Ejecución del programa modular en RStudio](./imagenes/04_modularizacion.png)

*Figura 4. Ejecución de un programa modular mediante
funciones reutilizables en R. Fuente: elaboración propia.*

### 5.6. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en los siguientes enlaces:

- [Programa principal: 04_modularizacion.R](./scripts/04_modularizacion.R)
- [Funciones auxiliares: funciones_notas.R](./scripts/funciones_notas.R)


## 6. Estructuras de datos

Las estructuras de datos permiten organizar, almacenar,
manipular y recorrer conjuntos de información.

Una de las principales características del lenguaje R es su
capacidad para trabajar con colecciones de datos mediante
operaciones vectorizadas y funciones especializadas [\[3\]](#ref-3).

En este capítulo se estudiarán cinco estructuras fundamentales.

| Estructura | Función de creación | Característica principal |
|---|---|---|
| Vector atómico | `c()` | Almacena elementos del mismo tipo. |
| Matriz | `matrix()` | Organiza datos en filas y columnas. |
| Lista | `list()` | Permite almacenar elementos de diferentes tipos. |
| Data frame | `data.frame()` | Organiza información tabular con columnas de diferentes tipos. |
| Factor | `factor()` | Representa datos categóricos mediante niveles. |

Para comprender estas estructuras se desarrollará un registro
de calificaciones de estudiantes universitarios.

### 6.1. Vectores

Un vector atómico es una estructura unidimensional que
permite almacenar una colección de elementos del mismo tipo.

En R, los vectores pueden crearse mediante la función `c()`,
que permite combinar diferentes valores.

```r
nombres <- c("Jonathan", "Ana", "Diego")

pesos <- c(30, 30, 40)

print(nombres)
```

Resultado esperado:

```text
[1] "Jonathan" "Ana" "Diego"
```

#### Acceso a elementos

A diferencia de lenguajes como Python y Java, en R los
índices de los elementos comienzan en 1.

```r
print(nombres[1])
```

Resultado esperado:

```text
[1] "Jonathan"
```

También es posible seleccionar varios elementos simultáneamente.

```r
print(nombres[c(1, 3)])
```

Resultado esperado:

```text
[1] "Jonathan" "Diego"
```

La siguiente tabla presenta algunas operaciones de acceso.

| Expresión | Resultado |
|---|---|
| `nombres[1]` | Primer elemento. |
| `nombres[2]` | Segundo elemento. |
| `nombres[1:2]` | Primer y segundo elemento. |
| `nombres[-1]` | Todos los elementos excepto el primero. |
| `length(nombres)` | Cantidad de elementos del vector. |

### 6.2. Matrices

Una matriz es una estructura bidimensional que organiza
elementos en filas y columnas [\[14\]](#ref-14).

En este ejemplo se utilizará una matriz numérica para
representar las calificaciones de tres estudiantes
en tres evaluaciones.

| Estudiante | Evaluación 1 | Evaluación 2 | Evaluación 3 |
|---|---|---|---|
| Jonathan | 5.0 | 4.5 | 6.0 |
| Ana | 3.0 | 4.0 | 3.5 |
| Diego | 3.0 | 5.0 | 4.0 |

#### Creación de una matriz

```r
notas <- matrix(
  c(5.0, 4.5, 6.0,
    3.0, 4.0, 3.5,
    3.0, 5.0, 4.0),
  nrow = 3,
  byrow = TRUE
)
```

Los argumentos utilizados son los siguientes:

| Argumento | Descripción |
|---|---|
| `c()` | Contiene los valores que formarán la matriz. |
| `nrow` | Especifica la cantidad de filas. |
| `byrow = TRUE` | Indica que la matriz debe completarse por filas. |

Por defecto, R completa las matrices por columnas.
El argumento `byrow = TRUE` permite modificar este
comportamiento.

#### Asignación de nombres

R permite asignar nombres a las filas y columnas,
facilitando la identificación de los datos.

```r
rownames(notas) <- nombres

colnames(notas) <- c(
  "Evaluacion_1",
  "Evaluacion_2",
  "Evaluacion_3"
)

print(notas)
```

Resultado esperado:

```text
         Evaluacion_1 Evaluacion_2 Evaluacion_3
Jonathan            5          4.5          6.0
Ana                 3          4.0          3.5
Diego               3          5.0          4.0
```

#### Acceso a los elementos de una matriz

Para acceder a una posición específica se utiliza
la siguiente estructura:

```r
matriz[fila, columna]
```

Por ejemplo, para obtener la segunda calificación
de Jonathan:

```r
print(notas[1, 2])
```

Resultado esperado:

```text
[1] 4.5
```

Otras operaciones de acceso son:

| Expresión | Descripción |
|---|---|
| `notas[1, ]` | Todas las calificaciones de Jonathan. |
| `notas[, 2]` | Todas las calificaciones de la segunda evaluación. |
| `notas[2, 3]` | Tercera calificación de Ana. |
| `nrow(notas)` | Cantidad de filas. |
| `ncol(notas)` | Cantidad de columnas. |
| `dim(notas)` | Dimensiones de la matriz. |

### 6.3. Operaciones sobre matrices

R dispone de funciones que permiten aplicar operaciones
sobre las filas y columnas de una matriz [\[15\]](#ref-15).

Una de estas funciones es `apply()`, cuya estructura
general es:

```r
apply(matriz, margen, funcion)
```

El argumento correspondiente al margen determina
la dimensión sobre la que se aplicará la función.

| Valor | Operación |
|---|---|
| `1` | Aplicar la función sobre las filas. |
| `2` | Aplicar la función sobre las columnas. |

#### Cálculo de promedios por estudiante

Para este ejemplo se reutilizará la función
`calcular_promedio()` desarrollada en el capítulo anterior.

Primero se carga el archivo que contiene las funciones.

```r
source("tutorial/scripts/funciones_notas.R",
       encoding = "UTF-8")
```

Posteriormente, se utiliza `apply()` para calcular
el promedio ponderado de cada estudiante.

```r
promedios <- apply(
  notas,
  1,
  calcular_promedio,
  pesos = pesos
)

print(promedios)
```

Resultado esperado:

```text
Jonathan      Ana    Diego
    5.25     3.50     4.00
```

La función `calcular_promedio()` recibe cada fila
de la matriz y utiliza las ponderaciones correspondientes.

De esta manera, se reutiliza el código desarrollado
anteriormente para procesar múltiples estudiantes.

#### Cálculo de promedios por evaluación

La función `colMeans()` permite calcular la media
aritmética de cada columna de una matriz numérica [\[16\]](#ref-16).

```r
print(round(colMeans(notas), 2))
```

Resultado esperado:

```text
Evaluacion_1 Evaluacion_2 Evaluacion_3
        3.67         4.50         4.50
```

La función `round()` permite redondear los resultados
a una cantidad determinada de decimales.

Los resultados permiten identificar que la primera
evaluación presenta el menor promedio del curso.

Otras funciones especializadas disponibles en R son:

| Función | Descripción |
|---|---|
| `rowMeans()` | Calcula el promedio de cada fila. |
| `colMeans()` | Calcula el promedio de cada columna. |
| `rowSums()` | Calcula la suma de cada fila. |
| `colSums()` | Calcula la suma de cada columna. |

### 6.4. Listas

Las listas permiten almacenar elementos de diferentes
tipos y estructuras dentro de un mismo objeto [\[17\]](#ref-17).

Por ejemplo, una lista puede contener cadenas de texto,
números, valores lógicos, vectores, matrices e incluso
otras listas.

#### Creación de una lista

```r
estudiante <- list(
  nombre = "Jonathan",
  carrera = "Ingeniería Civil Informática",
  anio_ingreso = 2024L,
  notas = notas[1, ]
)
```

Esta lista contiene información académica de un estudiante.

| Elemento | Tipo o estructura |
|---|---|
| `nombre` | Character |
| `carrera` | Character |
| `anio_ingreso` | Integer |
| `notas` | Vector numérico |

#### Acceso a los elementos

El operador `$` permite acceder a los componentes
de una lista mediante su nombre.

```r
print(estudiante$nombre)

print(estudiante$notas)
```

Resultado esperado:

```text
[1] "Jonathan"

Evaluacion_1 Evaluacion_2 Evaluacion_3
         5.0          4.5          6.0
```

También es posible acceder a sus elementos mediante
índices y nombres.

| Expresión | Descripción |
|---|---|
| `estudiante$nombre` | Obtiene el componente nombre. |
| `estudiante[[1]]` | Obtiene el contenido del primer elemento. |
| `estudiante[1]` | Obtiene una sublista con el primer elemento. |
| `estudiante[["carrera"]]` | Obtiene el contenido del componente carrera. |

La diferencia entre los operadores `[]` y `[[]]`
es importante al trabajar con listas.

El primero conserva la estructura de lista, mientras
que el segundo extrae el elemento seleccionado.

### 6.5. Data frames

Un `data.frame` es una estructura tabular bidimensional
que permite almacenar columnas de distintos tipos de datos [\[18\]](#ref-18).

Cada columna representa una variable y cada fila
representa una observación o registro.

Los data frames son ampliamente utilizados en R
para el procesamiento y análisis de datos.

#### Creación de un data frame

```r
curso <- data.frame(
  nombre = nombres,
  promedio = unname(promedios)
)

print(curso)
```

Resultado esperado:

```text
    nombre promedio
1 Jonathan     5.25
2      Ana     3.50
3    Diego     4.00
```

La función `unname()` elimina los nombres asociados
al vector de promedios, conservando sus valores.
Así se evita que los nombres de los estudiantes
se utilicen también como identificadores de filas.

#### Incorporación de una nueva columna

Para determinar la condición académica de cada estudiante
se utilizará la función vectorizada `ifelse()`.

```r
curso$estado <- ifelse(
  curso$promedio >= 4.0,
  "Aprobado",
  "Reprobado"
)

print(curso)
```

Resultado esperado:

```text
    nombre promedio    estado
1 Jonathan     5.25  Aprobado
2      Ana     3.50 Reprobado
3    Diego     4.00  Aprobado
```

La condición se evalúa sobre todos los promedios
del curso, generando una nueva columna con el resultado
correspondiente a cada estudiante.

### 6.6. Factores

Los factores son estructuras utilizadas para representar
datos categóricos mediante un conjunto de niveles [\[19\]](#ref-19).

Algunos ejemplos de variables categóricas son:

- Estado de aprobación.
- Categoría de un producto.
- Región de residencia.
- Nivel de satisfacción.

En este ejemplo, la variable `estado` puede tomar
dos categorías: aprobado o reprobado.

```r
curso$estado <- factor(
  curso$estado,
  levels = c("Reprobado", "Aprobado")
)
```

El argumento `levels` permite definir las categorías
disponibles y el orden en que se presentan.

Para consultar los niveles se utiliza:

```r
levels(curso$estado)
```

Resultado esperado:

```text
[1] "Reprobado" "Aprobado"
```

La función `table()` permite obtener la frecuencia
de cada categoría.

```r
print(table(curso$estado))
```

Resultado esperado:

```text
Reprobado  Aprobado
        1         2
```

En este caso, dos estudiantes cumplen con la condición
de aprobación y uno se encuentra reprobado.

### 6.7. Filtrado y recorrido de colecciones

R proporciona diferentes mecanismos para consultar
y recorrer estructuras de datos.

#### Filtrado mediante condiciones

Para seleccionar únicamente a los estudiantes aprobados
se puede utilizar una condición lógica dentro de los
corchetes de acceso al data frame.

```r
aprobados <- curso[curso$promedio >= 4.0, ]

print(aprobados)
```

Resultado esperado:

```text
    nombre promedio   estado
1 Jonathan     5.25 Aprobado
3    Diego     4.00 Aprobado
```

La expresión `curso$promedio >= 4.0` genera un vector
de valores lógicos.

```text
[1] TRUE FALSE TRUE
```

Estos valores permiten seleccionar las filas
que cumplen la condición establecida.

Al dejar vacío el espacio posterior a la coma,
se conservan todas las columnas del data frame.

#### Recorrido mediante un ciclo for

También es posible recorrer los registros individualmente
mediante una estructura iterativa.

```r
for (i in seq_len(nrow(curso))) {
  cat(curso$nombre[i], "-",
      as.character(curso$estado[i]), "\n")
}
```

Resultado esperado:

```text
Jonathan - Aprobado
Ana - Reprobado
Diego - Aprobado
```

La función `nrow()` obtiene la cantidad de filas,
mientras que `seq_len()` genera la secuencia de índices
necesaria para realizar el recorrido.

La función `as.character()` convierte los valores
del factor a cadenas de texto para mostrar
sus etiquetas en la consola.

### 6.8. Actividad de comprobación

Se desea analizar el rendimiento académico de un curso
utilizando las estructuras de datos estudiadas
durante este capítulo.

El programa deberá:

1. Almacenar los nombres de los estudiantes en un vector.
2. Organizar las calificaciones en una matriz.
3. Calcular los promedios ponderados.
4. Almacenar información individual mediante una lista.
5. Construir un data frame con los resultados.
6. Representar la condición académica mediante un factor.
7. Filtrar los estudiantes aprobados.
8. Recorrer los registros del curso.
9. Calcular el porcentaje de aprobación.
10. Verificar automáticamente los resultados.

#### Cálculo del porcentaje de aprobación

```r
porcentaje <- mean(curso$promedio >= 4.0) * 100

cat("Porcentaje de aprobación:",
    round(porcentaje, 2), "%\n")
```

Resultado esperado:

```text
Porcentaje de aprobación: 66.67 %
```

Para comprender esta operación se debe considerar
que los valores lógicos pueden utilizarse en operaciones
aritméticas, donde `TRUE` equivale a 1 y `FALSE` a 0.

| Estudiante | Promedio | Condición | Valor numérico |
|---|---|---|---|
| Jonathan | 5.25 | TRUE | 1 |
| Ana | 3.50 | FALSE | 0 |
| Diego | 4.00 | TRUE | 1 |

Por lo tanto, el porcentaje de aprobación se obtiene
mediante la siguiente expresión:

```text
((1 + 0 + 1) / 3) × 100 = 66.67 %
```

Esta operación permite calcular directamente
la proporción de estudiantes aprobados utilizando
las capacidades vectorizadas del lenguaje.

#### Verificación de resultados

```r
stopifnot(
  nrow(curso) == 3,
  ncol(curso) == 3,
  nrow(aprobados) == 2,
  is.factor(curso$estado),
  isTRUE(all.equal(
    unname(promedios),
    c(5.25, 3.50, 4.00)
  ))
)

cat("\nTodas las comprobaciones fueron exitosas.\n")
```

Estas comprobaciones permiten verificar las dimensiones
del data frame, la cantidad de estudiantes aprobados,
el tipo de la variable categórica y los promedios
ponderados obtenidos.

#### Ejecución del programa

Desde la raíz del proyecto de RStudio, ejecutar:

```r
source("tutorial/scripts/05_estructuras_datos.R",
       encoding = "UTF-8")
```

#### Actividad complementaria

Modificar el criterio de aprobación utilizando el operador
`>` en lugar de `>=`.

```r
mean(curso$promedio > 4.0) * 100
```

Responder las siguientes preguntas:

- ¿Cuántos estudiantes cumplen ahora la condición?
- ¿Qué sucede con el estudiante cuyo promedio es exactamente 4.0?
- ¿Cuál es el nuevo porcentaje de aprobación?
- ¿Por qué cambia el resultado si las calificaciones permanecen iguales?

### 6.9. Evidencia de ejecución

En la siguiente figura se presentan los resultados
obtenidos mediante la ejecución del programa
de estructuras de datos en RStudio.

Se observa la construcción del registro de estudiantes,
el filtrado de los registros que cumplen con la condición
de aprobación y el recorrido individual de los elementos.

Los resultados indican que dos de los tres estudiantes
aprobaron, obteniéndose un porcentaje de aprobación
del 66,67 %.

Asimismo, se verificó que los promedios ponderados
corresponden a los valores esperados y que todas
las comprobaciones automáticas finalizaron exitosamente.

![Ejecución del programa de estructuras de datos en RStudio](./imagenes/05_estructuras_datos.png)

*Figura 5. Creación, manipulación, filtrado y recorrido
de estructuras de datos en R. Fuente: elaboración propia.*

### 6.10. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en los siguientes enlaces:

- [Programa principal: 05_estructuras_datos.R](./scripts/05_estructuras_datos.R)
- [Funciones auxiliares: funciones_notas.R](./scripts/funciones_notas.R)


## 7. Paradigmas de programación

Un paradigma de programación representa una manera de
organizar, diseñar y desarrollar soluciones computacionales.

R es un lenguaje multiparadigma que permite combinar
diferentes enfoques de programación, entre los que destacan
la programación imperativa, funcional y orientada a objetos [\[20\]](#ref-20).

Además, proporciona mecanismos de vectorización que permiten
realizar operaciones sobre colecciones completas de datos.

En este capítulo se resolverá un mismo problema utilizando
diferentes enfoques, con el propósito de identificar
sus características y diferencias.

### 7.1. Planteamiento del problema

Se dispone de las calificaciones finales de tres estudiantes
universitarios.

| Estudiante | Promedio |
|---|---|
| Jonathan | 5.25 |
| Ana | 3.50 |
| Diego | 4.00 |

Se desea determinar la cantidad de estudiantes aprobados,
considerando una calificación mínima de 4.0.

Para ello se utilizará un vector nombrado que permitirá
asociar cada calificación con su respectivo estudiante.

```r
promedios <- c(
  Jonathan = 5.25,
  Ana = 3.50,
  Diego = 4.00
)

NOTA_APROBACION <- 4.0
```

### 7.2. Programación imperativa

La programación imperativa consiste en especificar
una secuencia de instrucciones que modifican el estado
del programa hasta obtener un resultado.

Este paradigma utiliza variables, asignaciones,
estructuras condicionales y ciclos.

#### Implementación

```r
total_imperativo <- 0

for (nota in promedios) {
  if (nota >= NOTA_APROBACION) {
    total_imperativo <- total_imperativo + 1
  }
}

cat("Estudiantes aprobados:", total_imperativo, "\n")
```

Resultado esperado:

```text
Estudiantes aprobados: 2
```

El algoritmo realiza las siguientes operaciones:

1. Inicializa un contador en cero.
2. Recorre las calificaciones mediante un ciclo `for`.
3. Comprueba si cada calificación cumple el mínimo establecido.
4. Incrementa el contador cuando se cumple la condición.
5. Muestra el resultado obtenido.

En esta implementación, el valor del contador cambia
durante la ejecución del algoritmo.

### 7.3. Programación vectorizada

La vectorización es una técnica de programación
especialmente característica de R que permite realizar
operaciones sobre vectores completos mediante una
misma expresión.

El problema anterior puede resolverse utilizando
operaciones relacionales y la función `sum()`.

```r
total_vectorizado <- sum(promedios >= NOTA_APROBACION)

cat("Estudiantes aprobados:", total_vectorizado, "\n")
```

Resultado esperado:

```text
Estudiantes aprobados: 2
```

La expresión relacional genera un vector lógico.

```r
promedios >= NOTA_APROBACION
```

Resultado esperado:

```text
Jonathan      Ana    Diego
    TRUE    FALSE     TRUE
```

Posteriormente, la función `sum()` interpreta los valores
lógicos como valores numéricos.

```text
TRUE + FALSE + TRUE

1 + 0 + 1 = 2
```

Esta implementación permite expresar la operación
de forma compacta, evitando escribir explícitamente
un ciclo y un contador.

La vectorización puede mejorar el rendimiento al utilizar
operaciones internas optimizadas, aunque su desempeño
depende de la operación y de los datos utilizados.

### 7.4. Programación funcional

La programación funcional se basa en la construcción
y composición de funciones para transformar y procesar datos.

En R, las funciones son objetos de primera clase.
Esto significa que pueden almacenarse en variables,
recibirse como argumentos y devolverse como resultado
de otras funciones.

Entre las funciones de orden superior disponibles
en R se encuentran las siguientes [\[21\]](#ref-21):

| Función | Propósito |
|---|---|
| `Filter()` | Selecciona elementos que cumplen una condición. |
| `Map()` | Aplica una función a los elementos de una colección. |
| `Reduce()` | Combina sucesivamente los elementos mediante una función. |

Para resolver el problema se utilizarán estas tres
funciones junto con una clausura.

#### Creación de un criterio de aprobación

```r
crear_criterio <- function(minimo) {
  force(minimo)

  function(nota) {
    nota >= minimo
  }
}

aprueba_4 <- crear_criterio(4.0)
```

La función `crear_criterio()` devuelve una nueva
función que permite evaluar una calificación según
el mínimo establecido.

#### Selección de elementos mediante Filter()

```r
aprobados <- Filter(aprueba_4, promedios)

print(aprobados)
```

Resultado esperado:

```text
Jonathan    Diego
    5.25     4.00
```

La función `Filter()` conserva únicamente las calificaciones
que cumplen el criterio de aprobación.

#### Transformación de elementos mediante Map()

```r
indicadores <- Map(
  function(nota) as.integer(aprueba_4(nota)),
  promedios
)
```

La función `Map()` aplica una función anónima a cada
calificación y devuelve una lista con los resultados.

En este caso, cada calificación se transforma en un
indicador numérico.

| Estudiante | Calificación | Indicador |
|---|---|---|
| Jonathan | 5.25 | 1 |
| Ana | 3.50 | 0 |
| Diego | 4.00 | 1 |

#### Acumulación de resultados mediante Reduce()

```r
total_funcional <- Reduce(`+`, indicadores, init = 0)

cat("Estudiantes aprobados:", total_funcional, "\n")
```

Resultado esperado:

```text
Estudiantes aprobados: 2
```

La función `Reduce()` combina sucesivamente los elementos
de la lista utilizando el operador de suma como función.

El argumento `init = 0` establece el valor inicial
de la acumulación.

El proceso puede representarse de la siguiente manera:

```text
0 + 1 = 1
1 + 0 = 1
1 + 1 = 2
```

La utilización de funciones de orden superior permite
separar las operaciones de selección, transformación
y acumulación de datos.

### 7.5. Clausuras

Una clausura, denominada *closure* en inglés, combina
una función con el entorno en el que fue definida.

Este mecanismo permite que una función conserve acceso
a variables de su entorno de creación, incluso después
de que la función externa haya finalizado su ejecución.

En el ejemplo anterior se definió la siguiente función:

```r
crear_criterio <- function(minimo) {
  force(minimo)

  function(nota) {
    nota >= minimo
  }
}
```

La función `force()` permite evaluar el argumento `minimo`
durante la creación de la clausura, considerando que R
utiliza evaluación perezosa de argumentos [\[22\]](#ref-22).

A partir de esta implementación es posible crear
diferentes criterios de aprobación.

```r
aprueba_4 <- crear_criterio(4.0)

aprueba_5 <- crear_criterio(5.0)
```

Ambas funciones poseen el mismo cuerpo, pero conservan
diferentes valores para el mínimo de aprobación.

```r
cat("Nota 4.0 con mínimo 4.0:", aprueba_4(4.0), "\n")

cat("Nota 4.0 con mínimo 5.0:", aprueba_5(4.0), "\n")
```

Resultado esperado:

```text
Nota 4.0 con mínimo 4.0: TRUE
Nota 4.0 con mínimo 5.0: FALSE
```

| Función | Calificación | Mínimo | Resultado |
|---|---|---|---|
| `aprueba_4()` | 4.0 | 4.0 | TRUE |
| `aprueba_5()` | 4.0 | 5.0 | FALSE |

Las clausuras facilitan la creación de funciones
especializadas y reutilizables a partir de una misma
implementación.

### 7.6. Programación orientada a objetos

La programación orientada a objetos permite organizar
información y comportamientos mediante objetos,
clases y métodos.

R incluye S3, S4 y las clases de referencia (*Reference Classes*).
El paquete `methods`, incluido en la instalación estándar de R,
permite definir clases S4 con `setClass()` y clases de referencia
con `setRefClass()` [\[23\]](#ref-23).

El paquete externo `R6` ofrece otra forma de trabajar con objetos
por referencia [\[24\]](#ref-24). En este capítulo usamos **S3**,
así que puedes ejecutar el ejemplo sin instalar `R6`. Verás cómo
`print()` elige un método según la clase del objeto que recibe.

#### Creación de un objeto

Se implementará una función que construya un objeto
encargado de almacenar el resumen académico del curso.

```r
crear_resumen <- function(notas, criterio) {

  seleccionados <- Filter(criterio, notas)

  structure(
    list(
      total = length(notas),
      aprobados = names(seleccionados),
      cantidad = length(seleccionados)
    ),
    class = "resumen_curso"
  )
}
```

La función `structure()` permite crear un objeto
y asignarle atributos, entre ellos su clase.

El objeto construido contiene los siguientes componentes:

| Componente | Descripción |
|---|---|
| `total` | Cantidad total de estudiantes. |
| `aprobados` | Nombres de los estudiantes aprobados. |
| `cantidad` | Cantidad de estudiantes aprobados. |

Para crear una instancia se utiliza:

```r
resumen <- crear_resumen(promedios, aprueba_4)
```

Es posible consultar su clase mediante `class()`.

```r
print(class(resumen))
```

Resultado esperado:

```text
[1] "resumen_curso"
```

#### Definición de métodos

El sistema S3 permite definir métodos siguiendo
la convención de nombres `funcion.clase` [\[25\]](#ref-25).

En este ejemplo se implementará un método personalizado
para la función genérica `print()` [\[26\]](#ref-26).

```r
print.resumen_curso <- function(x, ...) {

  cat("Resumen académico\n")
  cat("Total de estudiantes:", x$total, "\n")
  cat("Cantidad de aprobados:", x$cantidad, "\n")

  cat("Estudiantes aprobados:",
      paste(x$aprobados, collapse = ", "), "\n")

  invisible(x)
}
```

En esta implementación:

- `x` representa el objeto recibido.
- `...` permite recibir argumentos adicionales.
- `paste()` combina los nombres de los estudiantes.
- `invisible()` devuelve el objeto sin imprimirlo nuevamente de forma automática.

#### Despacho de métodos y polimorfismo

Para utilizar el método definido anteriormente
se ejecuta la siguiente instrucción:

```r
print(resumen)
```

Resultado esperado:

```text
Resumen académico
Total de estudiantes: 3
Cantidad de aprobados: 2
Estudiantes aprobados: Jonathan, Diego
```

Al ejecutar `print(resumen)`, R identifica la clase
del objeto y selecciona el método correspondiente
a `print.resumen_curso()`.

Este mecanismo se conoce como despacho de métodos
y constituye un ejemplo de polimorfismo.

Una misma función genérica puede presentar diferentes
comportamientos dependiendo de la clase del objeto recibido.

### 7.7. Comparación de los enfoques utilizados

Los enfoques desarrollados permiten observar diferentes
formas de organizar una solución computacional.

| Enfoque | Característica principal | Mecanismos utilizados |
|---|---|---|
| Imperativo | Modificación explícita del estado | `for`, `if`, asignaciones |
| Vectorizado | Operaciones sobre colecciones completas | `sum()`, operadores relacionales |
| Funcional | Transformación y composición de funciones | `Filter()`, `Map()`, `Reduce()` y clausuras |
| Orientado a objetos | Organización de datos y comportamientos | S3, clases y métodos |

Los resultados obtenidos para el conteo de estudiantes
aprobados fueron los siguientes:

| Implementación | Estudiantes aprobados |
|---|---|
| Imperativa | 2 |
| Vectorizada | 2 |
| Funcional | 2 |

Las tres implementaciones producen resultados equivalentes
para los datos evaluados.

En cuanto a su complejidad temporal, las tres soluciones
requieren procesar una cantidad de elementos proporcional
al tamaño del vector de entrada, por lo que presentan
una complejidad temporal lineal O(n).

Sin embargo, pueden existir diferencias en los tiempos
de ejecución y en el consumo de memoria debido a los
mecanismos utilizados por cada implementación.

El objetivo de esta actividad es comparar los mecanismos
de programación y comprobar la equivalencia de los resultados.
En este experimento no se realizan mediciones de rendimiento.

La orientación a objetos se utiliza para organizar
y presentar el resumen académico obtenido.

### 7.8. Actividad de comprobación

Se desea comprobar que las diferentes implementaciones
producen resultados equivalentes y que los mecanismos
de programación funcional y orientada a objetos
funcionan correctamente.

Para ello se establecen las siguientes verificaciones:

- Comprobar que existen dos estudiantes aprobados.
- Verificar la equivalencia entre las tres implementaciones.
- Comprobar el comportamiento de las clausuras.
- Verificar la clase del objeto creado.
- Comprobar la cantidad de aprobados almacenada en el objeto.

```r
stopifnot(
  total_imperativo == 2,
  total_vectorizado == 2,
  total_funcional == 2,
  total_imperativo == total_vectorizado,
  total_vectorizado == total_funcional,
  aprueba_4(4.0),
  !aprueba_5(4.0),
  inherits(resumen, "resumen_curso"),
  resumen$cantidad == 2
)

cat("\nTodas las comprobaciones fueron exitosas.\n")
```

La función `inherits()` permite comprobar si un objeto
pertenece a una clase determinada o hereda de ella.

#### Ejecución del programa

Desde la raíz del proyecto de RStudio, ejecutar:

```r
source("tutorial/scripts/06_paradigmas.R",
       encoding = "UTF-8")
```

#### Actividad complementaria

Crear un nuevo criterio de aprobación que considere
una calificación mínima de 5.5.

```r
aprueba_55 <- crear_criterio(5.5)

Filter(aprueba_55, promedios)
```

Posteriormente, responder las siguientes preguntas:

- ¿Cuántos estudiantes cumplen el nuevo criterio?
- ¿Es necesario modificar la función `crear_criterio()`?
- ¿Qué ventajas proporciona la utilización de clausuras?
- ¿Cuál de las implementaciones resulta más sencilla de comprender?

Finalmente, ejecutar las siguientes instrucciones:

```r
print(unclass(resumen))

print(resumen)
```

Comparar los resultados e identificar cómo influye
la clase del objeto en su representación en pantalla.

### 7.9. Evidencia de ejecución

En la siguiente figura se presentan los resultados
obtenidos mediante la ejecución de las implementaciones
desarrolladas en este capítulo.

Se observa que los enfoques imperativo, vectorizado
y funcional identifican correctamente a dos estudiantes
aprobados.

Asimismo, se comprueba que las clausuras permiten
establecer diferentes criterios de aprobación para
una misma calificación.

Finalmente, mediante el sistema S3 se construye un
objeto de clase `resumen_curso`, cuyo método personalizado
de impresión presenta la información académica del curso.

Todas las comprobaciones automáticas finalizaron
exitosamente.

![Ejecución de los paradigmas de programación en RStudio](./imagenes/06_paradigmas.png)

*Figura 6. Implementación de programación imperativa,
vectorización, programación funcional, clausuras y
orientación a objetos mediante S3 en R.
Fuente: elaboración propia.*

### 7.10. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en el siguiente enlace:

[Consultar código fuente: 06_paradigmas.R](./scripts/06_paradigmas.R)


## 8. Bibliotecas y paquetes

Una de las principales características del lenguaje R
es su ecosistema de paquetes, que permite ampliar las
funcionalidades disponibles en una instalación estándar.

Un paquete es una colección organizada de funciones,
documentación, datos y otros recursos que permiten
resolver problemas específicos.

En R, una biblioteca corresponde al directorio en el
que se encuentran instalados los paquetes.

En este capítulo se aprenderá a instalar, cargar y
utilizar una dependencia externa mediante la creación
de un gráfico de rendimiento académico.

### 8.1. Repositorio de paquetes CRAN

CRAN (*Comprehensive R Archive Network*) es una red
de servidores que distribuye el lenguaje R,
su documentación y numerosos paquetes desarrollados
por la comunidad [\[1\]](#ref-1).

El repositorio se encuentra disponible en:

https://cran.r-project.org/

Algunos paquetes representativos del ecosistema de R
son los siguientes:

| Paquete | Funcionalidad |
|---|---|
| `ggplot2` | Visualización de datos. |
| `dplyr` | Manipulación y transformación de datos. |
| `tidyr` | Organización y reestructuración de datos. |
| `readr` | Lectura de archivos de texto y CSV. |
| `shiny` | Desarrollo de aplicaciones web interactivas. |
| `testthat` | Automatización de pruebas de software. |

Para este capítulo se utilizará el paquete `ggplot2`.

### 8.2. Instalación de paquetes

La función `install.packages()` permite descargar e
instalar paquetes disponibles en repositorios como CRAN [\[27\]](#ref-27).

Desde la consola de RStudio se deberá ejecutar:

```r
install.packages("ggplot2")
```

Durante la instalación, R también descarga las dependencias
necesarias para el funcionamiento del paquete.

Este procedimiento requiere conexión a Internet cuando
se realiza desde un repositorio remoto.

Generalmente, la instalación se realiza una sola vez
para una determinada biblioteca de R, salvo que sea
necesario actualizar o reinstalar el paquete.

#### Consideraciones para Windows

Durante el proceso de instalación puede aparecer
una advertencia relacionada con Rtools.

Rtools proporciona herramientas necesarias para
compilar determinados paquetes desde su código fuente
en Windows [\[28\]](#ref-28).

Cuando existen versiones binarias precompiladas
compatibles, normalmente es posible instalarlas
sin utilizar Rtools.

En caso de requerir explícitamente una versión binaria,
puede utilizarse la siguiente instrucción:

```r
install.packages("ggplot2", type = "binary")
```

### 8.3. Carga y verificación de paquetes

Una vez instalado el paquete, se utiliza la función
`library()` para cargarlo en la sesión actual.

```r
library(ggplot2)
```

Para consultar la versión instalada se utiliza:

```r
packageVersion("ggplot2")
```

Resultado obtenido en el entorno utilizado para
el desarrollo de este proyecto:

```text
[1] ‘4.0.5’
```

La versión obtenida puede variar según el entorno
de ejecución y las actualizaciones disponibles.

Consultar la versión de las dependencias permite
documentar el entorno de desarrollo y facilita
la reproducción de los resultados.

#### Comprobación de disponibilidad

Antes de ejecutar un programa que depende de un paquete
externo, es recomendable comprobar su disponibilidad.

```r
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  stop("Instale ggplot2 mediante install.packages('ggplot2')")
}
```

La función `requireNamespace()` comprueba si el paquete
puede cargarse sin necesidad de adjuntarlo al entorno
de búsqueda.

Si el paquete no está disponible, la función `stop()`
interrumpe la ejecución y proporciona un mensaje
que permite identificar el problema.

### 8.4. Introducción a ggplot2

El paquete `ggplot2` permite construir gráficos mediante
una gramática de gráficos basada en la combinación
de diferentes componentes y capas [\[29\]](#ref-29).

Entre sus componentes principales se encuentran:

| Función | Descripción |
|---|---|
| `ggplot()` | Inicializa el gráfico y establece los datos. |
| `aes()` | Define la relación entre variables y propiedades visuales. |
| `geom_col()` | Representa valores mediante barras [\[30\]](#ref-30). |
| `geom_point()` | Representa observaciones mediante puntos. |
| `geom_line()` | Representa datos mediante líneas. |
| `geom_hline()` | Incorpora líneas horizontales de referencia [\[31\]](#ref-31). |
| `geom_text()` | Agrega etiquetas de texto. |
| `labs()` | Define títulos y etiquetas. |
| `theme()` | Personaliza la apariencia del gráfico. |
| `ggsave()` | Exporta el gráfico a un archivo. |

Una característica de `ggplot2` es la utilización
del operador `+` para incorporar componentes
a una visualización.

#### Creación de un conjunto de datos

Se utilizarán las calificaciones finales de los
estudiantes presentados en los capítulos anteriores.

```r
curso <- data.frame(
  nombre = c("Jonathan", "Ana", "Diego"),
  promedio = c(5.25, 3.50, 4.00)
)
```

Para conservar el orden de presentación de los
estudiantes se transforma la columna de nombres
en un factor.

```r
curso$nombre <- factor(
  curso$nombre,
  levels = curso$nombre
)
```

#### Creación de un gráfico básico

```r
ggplot(curso, aes(x = nombre, y = promedio)) +
  geom_col(fill = "#087F6B") +
  labs(
    title = "Rendimiento académico del curso",
    x = "Estudiantes",
    y = "Promedio ponderado"
  )
```

En este ejemplo, el eje horizontal representa
a los estudiantes y el eje vertical representa
sus respectivos promedios.

La función `geom_col()` utiliza directamente los
valores proporcionados para determinar la altura
de cada barra.

### 8.5. Personalización de gráficos

El paquete `ggplot2` permite representar información
adicional mediante colores, etiquetas, títulos
y líneas de referencia.

Para este ejemplo se utilizarán diferentes colores
según la condición académica de cada estudiante.

| Condición | Color | Código hexadecimal |
|---|---|---|
| Aprobado | Verde | `#087F6B` |
| Reprobado | Rojo | `#C2413B` |

#### Clasificación de los estudiantes

```r
datos <- curso

minimo <- 4.0

datos$estado <- ifelse(
  datos$promedio >= minimo,
  "Aprobado",
  "Reprobado"
)
```

Se reutiliza la función vectorizada `ifelse()`
para determinar la condición de aprobación
de cada estudiante.

#### Creación de etiquetas

```r
datos$etiqueta <- paste(
  sprintf("%.2f", datos$promedio),
  datos$estado,
  sep = "\n"
)
```

La función `sprintf()` permite presentar los promedios
con dos decimales, mientras que `paste()` combina
la calificación y la condición académica.

#### Construcción del gráfico personalizado

```r
grafico <- ggplot(
  datos,
  aes(x = nombre, y = promedio, fill = estado)
) +

  geom_hline(
    yintercept = minimo,
    linetype = "dashed",
    color = "#475569",
    linewidth = 0.9
  ) +

  geom_col(width = 0.58) +

  geom_text(
    aes(
      y = promedio / 2,
      label = etiqueta
    ),
    color = "white",
    fontface = "bold",
    size = 4.5
  ) +

  scale_fill_manual(
    values = c(
      "Aprobado" = "#087F6B",
      "Reprobado" = "#C2413B"
    )
  ) +

  scale_y_continuous(
    limits = c(0, 7),
    breaks = 0:7
  ) +

  labs(
    title = "Rendimiento académico del curso",
    subtitle = "Calificación mínima de aprobación: 4.0",
    x = "Estudiantes",
    y = "Promedio ponderado"
  ) +

  theme_minimal() +

  theme(
    legend.position = "none"
  )

print(grafico)
```

La línea horizontal discontinua representa
la calificación mínima de aprobación.

El color y las etiquetas permiten identificar
la situación académica de cada estudiante,
mientras que la altura de las barras representa
su promedio ponderado.

En el código fuente completo, estas instrucciones
se encapsulan en una función denominada `grafico_curso()`,
incorporando opciones adicionales de personalización.

### 8.6. Exportación de gráficos

Una visualización generada mediante `ggplot2` puede
almacenarse en diferentes formatos de archivo,
entre ellos PNG, JPEG, PDF y SVG.

La función `ggsave()` permite especificar el archivo
de destino, el gráfico y sus dimensiones [\[32\]](#ref-32).

```r
ggsave(
  filename = "tutorial/imagenes/07_bibliotecas.png",
  plot = grafico,
  width = 9,
  height = 5.5,
  dpi = 300,
  bg = "white"
)
```

Los parámetros utilizados se presentan a continuación.

| Parámetro | Descripción |
|---|---|
| `filename` | Ruta y nombre del archivo de destino. |
| `plot` | Objeto gráfico que se desea exportar. |
| `width` | Ancho de la imagen en pulgadas por defecto. |
| `height` | Alto de la imagen en pulgadas por defecto. |
| `dpi` | Resolución de la imagen en puntos por pulgada. |
| `bg` | Color de fondo. |

En este ejemplo se genera una imagen PNG con dimensiones
de 2700 × 1650 píxeles y una resolución de 300 dpi.

La exportación automatizada permite generar nuevamente
el gráfico cuando se actualizan los datos y facilita
su incorporación en informes, tutoriales y presentaciones.

### 8.7. Actividad de comprobación

Se desea desarrollar un programa que permita visualizar
el rendimiento académico de un curso mediante
una biblioteca externa.

El programa deberá:

1. Comprobar la disponibilidad del paquete `ggplot2`.
2. Cargar el paquete y consultar su versión.
3. Crear un data frame con las calificaciones.
4. Determinar la condición académica de cada estudiante.
5. Generar un gráfico de barras personalizado.
6. Incorporar una línea de referencia de aprobación.
7. Exportar el gráfico en formato PNG.
8. Comprobar los resultados obtenidos.

#### Ejecución del programa

Desde la raíz del proyecto de RStudio, ejecutar:

```r
source("tutorial/scripts/07_bibliotecas.R",
       encoding = "UTF-8")
```

El programa generará automáticamente el gráfico
en el panel `Plots` de RStudio y almacenará una copia
en la carpeta de imágenes del tutorial.

#### Verificación de resultados

```r
stopifnot(
  nrow(curso) == 3,
  sum(curso$promedio >= 4.0) == 2,
  inherits(grafico, "ggplot"),
  file.exists("tutorial/imagenes/07_bibliotecas.png")
)
```

Estas comprobaciones permiten verificar que:

- El conjunto de datos contiene tres estudiantes.
- Dos estudiantes cumplen el mínimo de aprobación.
- El objeto generado pertenece a la clase `ggplot`.
- El archivo de imagen existe en la ubicación indicada.

Resultado obtenido en la consola:

```text
Versión de ggplot2:
[1] ‘4.0.5’

Gráfico generado correctamente.
Imagen exportada correctamente.
Todas las comprobaciones fueron exitosas.
```

#### Actividad complementaria

El programa completo incorpora una función que permite
modificar dinámicamente la calificación mínima
de aprobación.

Después de ejecutar el script, realizar las siguientes
instrucciones en la consola:

```r
print(grafico_curso(4.0))

print(grafico_curso(5.0))
```

Comparar ambas visualizaciones y responder:

- ¿Qué sucede con la condición académica de Diego?
- ¿Cuántos estudiantes aprueban con el nuevo criterio?
- ¿Por qué cambia el color de algunas barras?
- ¿Por qué se mantiene la altura de las barras?
- ¿Qué ventajas proporciona parametrizar la generación de gráficos?

### 8.8. Evidencia de ejecución

En la siguiente figura se presenta el gráfico generado
mediante el paquete `ggplot2`, utilizando los datos
académicos definidos anteriormente.

Se observa que Jonathan y Diego cumplen con la
calificación mínima de aprobación, mientras que
Ana presenta un promedio inferior al establecido.

La línea horizontal discontinua permite identificar
visualmente el criterio de aprobación, facilitando
la interpretación de los resultados.

El gráfico fue generado y exportado automáticamente
mediante la función `ggsave()`.

![Gráfico de rendimiento académico generado con ggplot2](./imagenes/07_bibliotecas.png)

*Figura 7. Visualización del rendimiento académico
mediante el paquete ggplot2, considerando una
calificación mínima de aprobación de 4,0.
Fuente: elaboración propia con datos ficticios.*

### 8.9. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en el siguiente enlace:

[Consultar código fuente: 07_bibliotecas.R](./scripts/07_bibliotecas.R)


## 9. Manejo de errores

Durante la ejecución de un programa pueden producirse
situaciones inesperadas, como el ingreso de datos
incorrectos, valores ausentes, operaciones inválidas
o problemas de acceso a archivos.

El manejo de errores permite detectar estas situaciones
y establecer mecanismos de respuesta que eviten
interrupciones inesperadas del programa.

R dispone de un sistema de condiciones que permite
generar y gestionar errores, advertencias y mensajes
informativos.

### 9.1. Tipos de condiciones

Entre los mecanismos disponibles en R se encuentran
los siguientes [\[33\]](#ref-33):

| Función | Propósito |
|---|---|
| `stop()` | Genera un error e interrumpe la evaluación actual. |
| `warning()` | Genera una advertencia. |
| `message()` | Emite un mensaje informativo. |
| `tryCatch()` | Permite capturar y gestionar condiciones. |
| `conditionMessage()` | Obtiene el mensaje asociado a una condición. |
| `stopifnot()` | Comprueba el cumplimiento de determinadas condiciones. |

#### Generación de errores

La función `stop()` permite interrumpir una operación
cuando se detecta una condición inválida [\[34\]](#ref-34).

```r
nota <- 8.0

if (nota > 7.0) {
  stop("La calificación supera el máximo permitido.")
}
```

Resultado esperado:

```text
Error: La calificación supera el máximo permitido.
```

Si el error no es capturado, se interrumpe la ejecución
actual del script.

#### Generación de advertencias

La función `warning()` permite informar al usuario
sobre una situación que requiere atención [\[35\]](#ref-35).

```r
nota <- NA

if (is.na(nota)) {
  warning("Calificación pendiente.")
}
```

Una advertencia, bajo la configuración predeterminada
de R y en ausencia de un manejador que modifique
su comportamiento, permite continuar la ejecución.

#### Mensajes informativos

La función `message()` permite comunicar información
sobre el estado de ejecución del programa.

```r
message("Procesamiento de calificaciones iniciado.")
```

Estos mecanismos permiten diferenciar situaciones
informativas, advertencias y errores.

### 9.2. Validación de datos

La validación consiste en comprobar que los datos
recibidos cumplen las condiciones necesarias antes
de realizar una operación.

Para este ejemplo se utilizará una escala de
calificaciones comprendida entre 1.0 y 7.0,
con una calificación mínima de aprobación de 4.0.

```r
NOTA_MINIMA <- 1.0
NOTA_MAXIMA <- 7.0
NOTA_APROBACION <- 4.0
```

R proporciona diferentes funciones que permiten
comprobar las características de los datos.

| Función | Comprobación |
|---|---|
| `is.numeric()` | Determina si un objeto es numérico. |
| `is.character()` | Determina si un objeto es de tipo carácter. |
| `is.na()` | Detecta valores ausentes y valores NaN. |
| `is.finite()` | Comprueba si un valor numérico es finito. |
| `length()` | Obtiene la cantidad de elementos. |

Por ejemplo, para validar una calificación numérica
individual y disponible se puede utilizar:

```r
nota <- 5.25

if (nota < NOTA_MINIMA || nota > NOTA_MAXIMA) {
  stop("La calificación está fuera del rango permitido.")
}
```

El operador `||` representa una disyunción lógica
de evaluación corta y resulta apropiado para evaluar
condiciones individuales dentro de una estructura `if`.

### 9.3. Manejo de excepciones mediante tryCatch()

La función `tryCatch()` permite establecer mecanismos
de respuesta frente a errores y advertencias producidos
durante la evaluación de una expresión.

Su estructura general es la siguiente:

```r
tryCatch({

  # Instrucciones que se desean ejecutar

},

error = function(e) {

  # Tratamiento de errores

},

warning = function(w) {

  # Tratamiento de advertencias

},

finally = {

  # Instrucciones finales

})
```

Cada componente cumple una responsabilidad específica.

| Componente | Descripción |
|---|---|
| Expresión principal | Contiene las instrucciones que serán evaluadas. |
| `error` | Define la respuesta ante un error. |
| `warning` | Define la respuesta ante una advertencia. |
| `finally` | Ejecuta instrucciones finales al abandonar la evaluación protegida. |

#### Ejemplo básico

```r
resultado <- tryCatch({

  stop("Dato incorrecto.")

},

error = function(e) {

  paste("Error detectado:", conditionMessage(e))

})

print(resultado)
```

Resultado esperado:

```text
[1] "Error detectado: Dato incorrecto."
```

En este ejemplo, el error es capturado y transformado
en un mensaje que puede almacenarse y utilizarse
posteriormente.

### 9.4. Implementación de una función de validación

Se desarrollará una función que permita evaluar
calificaciones y gestionar diferentes situaciones
excepcionales.

La función deberá comprobar que:

- Se reciba una sola calificación.
- El valor se encuentre disponible [\[36\]](#ref-36).
- El dato sea numérico.
- El número sea finito.
- La calificación pertenezca al intervalo permitido.

```r
procesar_nota <- function(nota) {

  tryCatch({

    if (length(nota) != 1L) {
      stop("Se requiere una sola calificación.")
    }

    if (is.na(nota)) {
      warning("Calificación pendiente.")
    }

    if (!is.numeric(nota)) {
      stop("La calificación debe ser numérica.")
    }

    if (!is.finite(nota)) {
      stop("La calificación debe ser finita.")
    }

    if (nota < NOTA_MINIMA || nota > NOTA_MAXIMA) {
      stop("La calificación debe estar entre 1.0 y 7.0.")
    }

    if (nota >= NOTA_APROBACION) {
      return("Aprobado")
    } else {
      return("Reprobado")
    }

  },

  warning = function(w) {
    paste("ADVERTENCIA -", conditionMessage(w))
  },

  error = function(e) {
    paste("ERROR -", conditionMessage(e))
  })

}
```

En esta implementación, cada invocación de la función
gestiona sus propias condiciones.

Cuando se detecta un error o una advertencia, el manejador
correspondiente devuelve un mensaje descriptivo y finaliza
la evaluación protegida de ese registro.

Esto permite continuar posteriormente con el procesamiento
de los demás estudiantes.

### 9.5. Procesamiento de registros con diferentes tipos de datos

Para comprobar el comportamiento del programa se utilizará
una lista que contiene calificaciones válidas, valores
incorrectos y datos ausentes.

```r
estudiantes <- list(
  Jonathan = 5.25,
  Ana = 3.50,
  Pedro = 8.00,
  María = "cinco",
  Sofía = NA,
  Diego = 4.00
)
```

| Estudiante | Calificación | Situación |
|---|---|---|
| Jonathan | 5.25 | Calificación válida. |
| Ana | 3.50 | Calificación válida. |
| Pedro | 8.00 | Valor fuera del rango permitido. |
| María | `"cinco"` | Tipo de dato incorrecto. |
| Sofía | `NA` | Calificación ausente. |
| Diego | 4.00 | Calificación válida. |

#### Importancia de utilizar listas

En este ejemplo se utiliza una lista debido a que
permite conservar diferentes tipos de datos dentro
de una misma colección.

Si se utilizara un vector atómico como el siguiente:

```r
notas <- c(5.25, 3.50, "cinco", 4.00)

print(notas)
```

Se obtendría:

```text
[1] "5.25" "3.5" "cinco" "4"
```

R realiza una conversión automática de tipos,
conocida como coerción, para mantener un tipo
común dentro del vector.

En cambio, una lista permite conservar el tipo
original de cada elemento.

```r
notas <- list(5.25, 3.50, "cinco", 4.00)
```

Esta característica facilita la identificación
de registros que contienen tipos de datos incorrectos.

#### Procesamiento mediante vapply()

La función `vapply()` permite aplicar una función
a cada elemento de una colección, especificando
el tipo y la longitud esperados del resultado [\[37\]](#ref-37).

```r
resultados <- vapply(
  estudiantes,
  procesar_nota,
  character(1)
)
```

En este caso, `character(1)` establece que cada
evaluación debe devolver una cadena de texto
de longitud uno.

Posteriormente, se recorren los resultados obtenidos.

```r
for (nombre in names(resultados)) {

  cat(
    nombre, "|",
    estudiantes[[nombre]], "|",
    resultados[[nombre]], "\n"
  )

}
```

Resultado esperado:

```text
Jonathan | 5.25 | Aprobado
Ana | 3.5 | Reprobado
Pedro | 8 | ERROR - La calificación debe estar entre 1.0 y 7.0.
María | cinco | ERROR - La calificación debe ser numérica.
Sofía | NA | ADVERTENCIA - Calificación pendiente.
Diego | 4 | Aprobado
```

Se observa que el programa continúa procesando
los registros incluso después de encontrar
calificaciones incorrectas.

### 9.6. Resumen del procesamiento

Una vez evaluados todos los registros, es posible
obtener un resumen de los resultados mediante
operaciones vectorizadas.

#### Cantidad de errores

```r
cantidad_errores <- sum(
  startsWith(resultados, "ERROR")
)
```

#### Cantidad de advertencias

```r
cantidad_advertencias <- sum(
  startsWith(resultados, "ADVERTENCIA")
)
```

#### Cantidad de registros válidos

```r
cantidad_validos <- sum(
  resultados %in% c("Aprobado", "Reprobado")
)
```

La función `startsWith()` permite comprobar si una
cadena comienza con un texto determinado.

Por otra parte, el operador `%in%` permite verificar
si un elemento pertenece a un conjunto de valores.

Los resultados obtenidos son los siguientes:

| Indicador | Cantidad |
|---|---|
| Registros procesados | 6 |
| Registros válidos | 3 |
| Errores detectados | 2 |
| Advertencias | 1 |

Es importante distinguir entre una calificación
reprobatoria y un registro inválido.

Una calificación de 3.5 representa un dato válido
dentro de la escala establecida, aunque el estudiante
no cumpla el criterio de aprobación.

Asimismo, una calificación ausente debe recibir
un tratamiento distinto al de una calificación
reprobatoria.

### 9.7. Actividad de comprobación

Se desea verificar el funcionamiento de un sistema
de procesamiento de calificaciones que permita
gestionar registros incorrectos sin interrumpir
el procesamiento completo.

El programa deberá:

1. Validar los tipos de datos recibidos.
2. Comprobar los límites de las calificaciones.
3. Detectar valores ausentes.
4. Generar errores y advertencias.
5. Capturar las condiciones mediante `tryCatch()`.
6. Continuar procesando los registros restantes.
7. Presentar un resumen de los resultados.
8. Verificar automáticamente el funcionamiento del programa.

#### Ejecución del programa

Desde la raíz del proyecto de RStudio, ejecutar:

```r
source("tutorial/scripts/08_manejo_errores.R",
       encoding = "UTF-8")
```

#### Verificación automática

```r
stopifnot(
  procesar_nota(1.0) == "Reprobado",
  procesar_nota(4.0) == "Aprobado",
  procesar_nota(7.0) == "Aprobado",
  startsWith(procesar_nota(8.0), "ERROR"),
  startsWith(procesar_nota("cinco"), "ERROR"),
  startsWith(procesar_nota(NA), "ADVERTENCIA"),
  cantidad_validos == 3,
  cantidad_errores == 2,
  cantidad_advertencias == 1
)
```

Estas comprobaciones permiten verificar los límites
inferior y superior de la escala, el criterio mínimo
de aprobación, los datos incorrectos y la cantidad
de registros clasificados.

Resultado esperado:

```text
RESUMEN DEL PROCESAMIENTO

Registros procesados: 6
Registros válidos: 3
Errores detectados: 2
Advertencias: 1

Todas las comprobaciones fueron exitosas.
```

#### Actividad complementaria

Después de ejecutar el programa, evaluar los siguientes
casos adicionales en la consola:

```r
procesar_nota(-1)

procesar_nota(7.5)

procesar_nota(Inf)

procesar_nota(c(4.0, 5.0))

procesar_nota(3.9)
```

Responder las siguientes preguntas:

- ¿Cuáles de los valores generan errores?
- ¿Qué sucede al ingresar dos calificaciones simultáneamente?
- ¿Por qué una calificación de 3.9 es un registro válido?
- ¿Qué ocurriría si se eliminara el mecanismo `tryCatch()`?
- ¿Qué consecuencias tendría reemplazar automáticamente los valores ausentes por cero?

### 9.8. Evidencia de ejecución

En la siguiente figura se presentan los resultados
obtenidos mediante la ejecución del programa de manejo
de errores en RStudio.

Se procesaron seis registros académicos, de los cuales
tres corresponden a calificaciones válidas, dos contienen
errores y uno presenta una calificación ausente.

El programa detectó correctamente una calificación
fuera del rango permitido y un valor de tipo carácter
ingresado en lugar de una calificación numérica.

Asimismo, se generó una advertencia para el registro
que contenía un valor ausente.

Se observa que el último estudiante fue procesado
correctamente después de los registros que presentaron
errores y advertencias, demostrando la continuidad
del procesamiento.

Finalmente, las nueve comprobaciones automáticas
se completaron exitosamente.

![Ejecución del manejo de errores en RStudio](./imagenes/08_manejo_errores.png)

*Figura 8. Validación de calificaciones, detección
de errores y gestión de advertencias mediante
tryCatch() en R. Fuente: elaboración propia.*

### 9.9. Código fuente

El código desarrollado durante este capítulo se encuentra
disponible en el siguiente enlace:

[Consultar código fuente: 08_manejo_errores.R](./scripts/08_manejo_errores.R)


## 10. Pruebas y depuración

Las pruebas de software permiten comprobar que un programa
cumple con los requerimientos establecidos y produce
los resultados esperados.

Por otra parte, la depuración permite identificar,
analizar y corregir errores presentes en el código
mediante la inspección de variables y el seguimiento
de la ejecución del programa.

R proporciona herramientas incorporadas y paquetes
especializados para realizar ambas actividades.

En este capítulo se reutilizarán las funciones desarrolladas
en el capítulo 5 para comprobar su funcionamiento mediante
pruebas automatizadas y herramientas de diagnóstico.

### 10.1. Herramientas de pruebas y depuración

Entre las principales herramientas disponibles en R
se encuentran las siguientes:

| Herramienta | Propósito |
|---|---|
| `stopifnot()` | Verificar el cumplimiento de condiciones [\[6\]](#ref-6). |
| `testthat` | Desarrollar y ejecutar pruebas unitarias [\[38\]](#ref-38). |
| `debug()` | Activar la depuración de una función [\[39\]](#ref-39). |
| `debugonce()` | Depurar una función durante su próxima ejecución. |
| `browser()` | Pausar la ejecución e inspeccionar variables [\[40\]](#ref-40). |
| `traceback()` | Consultar la secuencia de llamadas que produjo un error [\[41\]](#ref-41). |
| `undebug()` | Desactivar la depuración de una función. |

La utilización de estas herramientas facilita
la detección de errores y contribuye a mejorar
la calidad y mantenibilidad del software.

### 10.2. Comprobaciones mediante stopifnot()

Durante los capítulos anteriores se ha utilizado
la función `stopifnot()` para verificar automáticamente
los resultados obtenidos.

Esta función evalúa una o varias condiciones lógicas
y detiene la ejecución cuando alguna de ellas
no se cumple.

Por ejemplo:

```r
resultado <- 5 + 5

stopifnot(resultado == 10)
```

Si la condición se cumple, el programa continúa
su ejecución normalmente.

En cambio, la siguiente instrucción genera un error:

```r
stopifnot(resultado == 15)
```

#### Aplicación sobre el promedio ponderado

Para comprobar las funciones desarrolladas en el
capítulo 5, primero se carga el archivo correspondiente.

```r
source("tutorial/scripts/funciones_notas.R",
       encoding = "UTF-8")
```

Posteriormente, se definen los datos de entrada.

```r
notas <- c(5.0, 4.5, 6.0)

pesos <- c(30, 30, 40)

promedio <- calcular_promedio(notas, pesos)
```

Se realizan las siguientes comprobaciones:

```r
stopifnot(
  is.numeric(promedio),
  isTRUE(all.equal(promedio, 5.25)),
  determinar_estado(promedio) == "Aprobado"
)
```

| Comprobación | Resultado esperado |
|---|---|
| Tipo de dato del promedio | Numérico |
| Promedio ponderado | 5.25 |
| Condición académica | Aprobado |

La combinación de `isTRUE()` y `all.equal()` permite
comparar resultados numéricos considerando pequeñas
diferencias asociadas a la representación de números
en punto flotante.

### 10.3. Introducción a las pruebas unitarias

Las pruebas unitarias permiten comprobar el comportamiento
de componentes individuales de un programa, como funciones
o métodos, utilizando entradas y resultados esperados
previamente definidos.

Estas pruebas permiten detectar errores durante el
desarrollo y comprobar que las modificaciones realizadas
en el código mantienen el comportamiento esperado.

En R, uno de los paquetes utilizados para desarrollar
pruebas unitarias es `testthat`.

#### Instalación del paquete

Desde la consola de RStudio, ejecutar:

```r
install.packages("testthat")
```

#### Carga del paquete

```r
library(testthat)
```

#### Verificación de la versión

```r
packageVersion("testthat")
```

Resultado obtenido en el entorno de desarrollo
utilizado para este proyecto:

```text
[1] '3.3.2'
```

La versión instalada puede variar dependiendo
del entorno de ejecución.

### 10.4. Funciones principales de testthat

El paquete `testthat` proporciona diferentes funciones
para comprobar el comportamiento de una implementación.

| Función | Descripción |
|---|---|
| `test_that()` | Agrupa comprobaciones relacionadas con un comportamiento [\[42\]](#ref-42). |
| `expect_equal()` | Comprueba la equivalencia entre dos resultados. |
| `expect_identical()` | Comprueba la identidad estricta entre dos objetos. |
| `expect_true()` | Comprueba que una expresión sea verdadera. |
| `expect_false()` | Comprueba que una expresión sea falsa. |
| `expect_error()` | Comprueba que una expresión genere un error. |
| `expect_warning()` | Comprueba que una expresión genere una advertencia. |
| `expect_length()` | Comprueba la longitud de un objeto. |

La estructura general de una prueba es la siguiente:

```r
test_that("Descripción del comportamiento", {

  expect_equal(resultado_obtenido, resultado_esperado)

})
```

Por ejemplo:

```r
test_that("La suma produce el resultado esperado", {

  expect_equal(2 + 2, 4)

})
```

Si el resultado obtenido coincide con el esperado,
la comprobación se considera exitosa.

### 10.5. Pruebas del promedio ponderado

El primer grupo de pruebas tiene como objetivo verificar
el funcionamiento de la función `calcular_promedio()`.

Se utilizarán las mismas calificaciones de los capítulos
anteriores, expresando sus ponderaciones de dos maneras.

| Caso | Calificaciones | Ponderaciones | Resultado esperado |
|---|---|---|---|
| 1 | 5.0, 4.5, 6.0 | 30, 30, 40 | 5.25 |
| 2 | 5.0, 4.5, 6.0 | 0.30, 0.30, 0.40 | 5.25 |

#### Implementación

```r
test_that("El promedio ponderado se calcula correctamente", {

  expect_equal(
    calcular_promedio(c(5.0, 4.5, 6.0), c(30, 30, 40)),
    5.25
  )

  expect_equal(
    calcular_promedio(c(5.0, 4.5, 6.0), c(0.3, 0.3, 0.4)),
    5.25
  )

})
```

Resultado obtenido:

```text
Test passed with 2 successes.
```

Ambas comprobaciones finalizaron correctamente,
demostrando que la función produce resultados equivalentes
al utilizar porcentajes enteros o proporciones decimales
para las ponderaciones evaluadas.

### 10.6. Pruebas de valores límite

El análisis de valores límite es una técnica de diseño
de pruebas que consiste en evaluar el comportamiento
de un programa utilizando valores cercanos a los límites
establecidos en sus requerimientos.

En este ejemplo, la calificación mínima de aprobación
es 4.0.

Se consideran los siguientes casos:

| Caso | Calificación | Mínimo | Resultado esperado |
|---|---|---|---|
| 1 | 3.99 | 4.0 | Reprobado |
| 2 | 4.00 | 4.0 | Aprobado |
| 3 | 4.01 | 4.0 | Aprobado |
| 4 | 5.25 | 5.5 | Reprobado |

#### Implementación

```r
test_that("Se determina correctamente el estado académico", {

  expect_equal(determinar_estado(3.99), "Reprobado")

  expect_equal(determinar_estado(4.00), "Aprobado")

  expect_equal(determinar_estado(4.01), "Aprobado")

  expect_equal(
    determinar_estado(5.25, minimo = 5.5),
    "Reprobado"
  )

})
```

Resultado obtenido:

```text
Test passed with 4 successes.
```

La comprobación correspondiente a la calificación
4.00 resulta especialmente importante.

Si durante una modificación del programa se reemplazara
accidentalmente el operador `>=` por `>`, el estudiante
que posee exactamente la calificación mínima sería
clasificado incorrectamente.

La prueba permitiría detectar dicha modificación
del comportamiento esperado.

### 10.7. Pruebas de entradas incorrectas

Las pruebas de software también deben considerar
situaciones en las que los datos proporcionados
no cumplen los requerimientos del programa.

Para ello se utiliza la función `expect_error()`,
que permite comprobar si una expresión genera un error [\[43\]](#ref-43).

Se evaluarán las siguientes situaciones:

| Caso | Situación | Resultado esperado |
|---|---|---|
| 1 | Diferente cantidad de notas y ponderaciones. | Error |
| 2 | Ponderaciones negativas. | Error |
| 3 | Ponderaciones cuya suma es cero. | Error |
| 4 | Calificaciones ausentes. | Error |

#### Implementación

```r
test_that("La función rechaza datos inválidos", {

  expect_error(
    calcular_promedio(c(5, 4.5, 6), c(30, 70))
  )

  expect_error(
    calcular_promedio(c(5, 6), c(-10, 110))
  )

  expect_error(
    calcular_promedio(c(5, 6), c(0, 0))
  )

  expect_error(
    calcular_promedio(c(5, NA), c(50, 50))
  )

})
```

Resultado obtenido:

```text
Test passed with 4 successes.
```

En estos casos, la generación de un error corresponde
al comportamiento esperado de la función.

Por ejemplo, proporcionar tres calificaciones y solamente
dos ponderaciones debe producir un error, debido a que
cada calificación requiere una ponderación correspondiente.

La función `expect_error()` permite capturar dicho error
y considerar exitosa la comprobación.

Cuando se requiere verificar la causa específica del error,
también es posible establecer condiciones sobre su mensaje
o su clase.

### 10.8. Ejecución de las pruebas automatizadas

Para ejecutar el conjunto completo de pruebas se debe
abrir el proyecto en RStudio y ejecutar la siguiente
instrucción desde la raíz del repositorio:

```r
source("tutorial/scripts/09_pruebas_depuracion.R",
       encoding = "UTF-8")
```

El script carga las funciones desarrolladas anteriormente,
ejecuta las comprobaciones básicas y posteriormente
realiza los tres grupos de pruebas unitarias.

Los resultados obtenidos fueron los siguientes:

| Grupo de comprobaciones | Cantidad | Exitosas |
|---|---|---|
| Comprobaciones básicas mediante stopifnot() | 3 | 3 |
| Promedio ponderado | 2 | 2 |
| Condiciones de aprobación | 4 | 4 |
| Entradas incorrectas | 4 | 4 |
| **Total** | **13** | **13** |

Resultado obtenido en la consola:

```text
RESUMEN DE PRUEBAS

Comprobaciones básicas superadas: 3
Grupos de pruebas unitarias: 3
Comprobaciones con testthat: 10

Ejecución finalizada correctamente.
```

En total se ejecutaron tres comprobaciones básicas
mediante `stopifnot()` y diez expectativas distribuidas
en tres grupos de pruebas mediante `testthat`.

Todas las comprobaciones realizadas finalizaron
exitosamente.

Estos resultados permiten verificar el comportamiento
de las funciones para los casos evaluados, aunque no
garantizan la ausencia de errores frente a todas
las entradas posibles.

### 10.9. Evidencia de ejecución de las pruebas

En la siguiente figura se presentan los resultados
obtenidos mediante la ejecución de las pruebas
automatizadas en RStudio.

Se observa la utilización del paquete `testthat`
en su versión 3.3.2 y la ejecución de los tres
grupos de pruebas correspondientes al cálculo
del promedio ponderado, las condiciones de aprobación
y la validación de entradas incorrectas.

Los mensajes generados por el paquete confirman
que las diez expectativas finalizaron correctamente.

Asimismo, se verificó el cumplimiento de las tres
condiciones básicas establecidas mediante `stopifnot()`.

![Ejecución de pruebas unitarias en RStudio](./imagenes/09_pruebas_depuracion.png)

*Figura 9. Ejecución de pruebas automatizadas mediante
stopifnot() y el paquete testthat en RStudio.
Fuente: elaboración propia.*


### 10.10. Depuración y diagnóstico de errores

La depuración es el proceso mediante el cual se identifican,
analizan y corrigen errores presentes en un programa.

R proporciona herramientas que permiten detener temporalmente
la ejecución de una función, inspeccionar sus variables internas
y analizar el origen de un problema.

Entre las principales herramientas se encuentran las siguientes.

| Función | Descripción |
|---|---|
| `debug()` | Activa la depuración de una función. |
| `debugonce()` | Activa la depuración únicamente para la siguiente llamada. |
| `undebug()` | Desactiva la depuración de una función. |
| `browser()` | Permite establecer una pausa dentro del código. |
| `traceback()` | Muestra la secuencia de llamadas asociada al último error no capturado. |

#### Ejemplo práctico de depuración

Para esta demostración se reutilizará la función
`calcular_promedio()`, desarrollada en el capítulo 5.

Primero se carga el archivo que contiene las funciones.

```r
source("tutorial/scripts/funciones_notas.R", encoding = "UTF-8")
```

Posteriormente, se activa el depurador.

```r
debugonce(calcular_promedio)
```

A continuación, se realiza una llamada con datos
intencionalmente incorrectos.

```r
calcular_promedio(c(5, 4.5, 6), c(30, 70))
```

El problema consiste en proporcionar tres calificaciones
y solamente dos ponderaciones.

Al ejecutar la función, RStudio detiene temporalmente
la ejecución y permite inspeccionar las variables locales.

En la consola aparece el indicador `Browse[1]>`,
que permite interactuar con el entorno de depuración.

#### Inspección de variables

Durante la depuración se ejecutan las siguientes instrucciones.

```r
notas
pesos
length(notas)
length(pesos)
length(notas) == length(pesos)
```

Resultados obtenidos:

```text
[1] 5.0 4.5 6.0

[1] 30 70

[1] 3

[1] 2

[1] FALSE
```

La comparación permite identificar que ambos vectores
poseen diferentes cantidades de elementos.

Aunque las ponderaciones suman el 100 %, cada calificación
debe tener una ponderación correspondiente.

La función valida esta condición mediante la siguiente
expresión, incluida dentro de `stopifnot()`.

```r
length(notas) == length(pesos)
```

Como el resultado es `FALSE`, la validación impide
que se realice el cálculo con datos incompatibles.

#### Comandos de depuración

Durante una sesión de depuración se pueden utilizar
los siguientes comandos.

| Comando | Función |
|---|---|
| `n` | Avanzar a la siguiente instrucción. |
| `s` | Ingresar en una llamada a función cuando corresponda. |
| `c` | Continuar la ejecución. |
| `Q` | Abandonar la depuración actual. |
| `where` | Consultar la pila de llamadas activa. |

#### Diagnóstico del error

Para continuar la ejecución se utiliza el comando:

```r
c
```

Al evaluarse las condiciones de `stopifnot()`,
se genera un error debido a la diferencia de longitud
entre los vectores.

Una vez que la consola recupera su funcionamiento normal,
se puede consultar el origen del error mediante:

```r
traceback()
```

Esta herramienta permite identificar la secuencia de
llamadas que condujo al error y facilita su diagnóstico.

#### Corrección del problema

Para solucionar el problema se proporciona una ponderación
por cada calificación.

```r
calcular_promedio(
  c(5, 4.5, 6),
  c(30, 30, 40)
)
```

Resultado esperado:

```text
[1] 5.25
```

De esta manera, ambos vectores poseen tres elementos
y la función puede calcular correctamente el promedio
ponderado.

### 10.11. Evidencia de depuración

En la siguiente figura se presenta una sesión de
depuración realizada en RStudio mediante la función
`debugonce()`.

Se observa la ejecución detenida dentro de
`calcular_promedio()`, las variables locales disponibles
en el panel Environment y la inspección de los vectores
de calificaciones y ponderaciones.

La comparación de sus longitudes devuelve `FALSE`,
lo que permite identificar la causa del problema antes
de continuar la ejecución.

![Depuración de una función en RStudio](./imagenes/10_depuracion.png)

*Figura 10. Inspección de variables locales y detección
de una inconsistencia entre calificaciones y ponderaciones
mediante el depurador de RStudio. Fuente: elaboración propia.*

#### Diagnóstico y corrección del error

Una vez reanudada la ejecución, la función `stopifnot()`
detectó que los vectores de calificaciones y ponderaciones
poseían diferentes longitudes.

Mediante `traceback()` se identificó la secuencia de
llamadas que originó el error, incluyendo la ubicación
de la validación dentro del archivo `funciones_notas.R`.

Posteriormente, se corrigieron las ponderaciones utilizando
los valores 30, 30 y 40, obteniendo un promedio ponderado
de 5,25.

Este procedimiento permitió comprobar que las validaciones
implementadas funcionan correctamente y que el problema
se encontraba en los datos de entrada.

![Diagnóstico y corrección del error](./imagenes/11_diagnostico.png)

*Figura 11. Diagnóstico mediante traceback() y ejecución
correcta de la función después de corregir los datos
de entrada. Fuente: elaboración propia.*

### 10.12. Código fuente

Los archivos utilizados durante este capítulo se encuentran
disponibles en los siguientes enlaces.

- [Pruebas y depuración: 09_pruebas_depuracion.R](./scripts/09_pruebas_depuracion.R)
- [Funciones reutilizables: funciones_notas.R](./scripts/funciones_notas.R)

Para ejecutar las pruebas automatizadas desde la raíz
del proyecto se utiliza la siguiente instrucción.

```r
source("tutorial/scripts/09_pruebas_depuracion.R", encoding = "UTF-8")
```

La demostración de depuración se realiza de forma
interactiva desde la consola de RStudio.

Las instrucciones que provocan errores intencionales
se mantienen comentadas en el archivo fuente para evitar
que interrumpan la ejecución normal de las pruebas.


---

## Conclusión

A lo largo del tutorial trabajamos con un mismo problema desde
distintas perspectivas. Primero calculamos el promedio de un
estudiante. Después organizamos las notas de un curso, contamos
los aprobados y representamos los resultados en un gráfico.

Una expresión como `sum(promedios >= 4.0)` resume dos operaciones.
Primero se compara cada promedio con la nota mínima y luego se
cuentan los valores verdaderos. El ciclo del capítulo 7 permite
seguir esas decisiones una a una y comprobar que ambos enfoques
dan el mismo resultado.

La sesión de depuración mostró por qué conviene revisar también los
datos de entrada. Aunque 30 y 70 suman 100, faltaba un peso para
la tercera nota. Al usar los pesos 30, 30 y 40, el promedio
volvió a ser 5,25.

Para practicar, vuelve al [capítulo 7](#7-paradigmas-de-programación)
y cambia el mínimo de 4,0 a 5,0. Antes de ejecutar el código,
predice quiénes aprobarán. Luego compara tu respuesta con
`names(promedios)[promedios >= 5.0]`.

## Referencias

*La abreviatura «s. f.» indica que no se confirmó una fecha de publicación.
Cuando no se verificó un DOI, se indica la URL del recurso.*

<a id="ref-1"></a>
[1] R Core Team, *The Comprehensive R Archive Network*, s. f. [En línea]. Disponible en: <https://cran.r-project.org/>. Consultado: 29 dic. 2026.

<a id="ref-2"></a>
[2] Posit, “RStudio Desktop,” *Posit*, s. f. [En línea]. Disponible en: <https://posit.co/download/rstudio-desktop/>. Consultado: 29 dic. 2026.

<a id="ref-3"></a>
[3] W. N. Venables, D. M. Smith y R Core Team, *An Introduction to R*, ver. 4.6.2, 29 oct. 2026. [En línea]. Disponible en: <https://cran.r-project.org/doc/manuals/r-release/R-intro.html>. Consultado: 29 dic. 2026.

<a id="ref-4"></a>
[4] R Core Team, “Built-in Constants,” *R Documentation*, paquete `base`, entrada `Constants`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/Constants.html>. Consultado: 29 dic. 2026.

<a id="ref-5"></a>
[5] R Core Team, “Reserved Words in R,” *R Documentation*, paquete `base`, entrada `Reserved`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/Reserved.html>. Consultado: 29 dic. 2026.

<a id="ref-6"></a>
[6] R Core Team, “Ensure the Truth of R Expressions,” *R Documentation*, paquete `base`, entrada `stopifnot`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/stopifnot.html>. Consultado: 29 dic. 2026.

<a id="ref-7"></a>
[7] R Core Team, “Control Flow,” *R Documentation*, paquete `base`, entrada `Control`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/Control.html>. Consultado: 29 dic. 2026.

<a id="ref-8"></a>
[8] R Core Team, “Conditional Element Selection,” *R Documentation*, paquete `base`, entrada `ifelse`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/ifelse.html>. Consultado: 29 dic. 2026.

<a id="ref-9"></a>
[9] R Core Team, “Function Definition,” *R Documentation*, paquete `base`, entrada `function`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/function.html>. Consultado: 29 dic. 2026.

<a id="ref-10"></a>
[10] H. Wickham, “Names and values,” en *Advanced R*, 2.ª ed., cap. 2, sec. 2.3, “Copy-on-modify,” Chapman and Hall/CRC, 2019. [En línea]. Disponible en: <https://adv-r.hadley.nz/names-values.html#copy-on-modify>. Consultado: 29 dic. 2026.

<a id="ref-11"></a>
[11] R Core Team, “Weighted Arithmetic Mean,” *R Documentation*, paquete `stats`, entrada `weighted.mean`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/stats/html/weighted.mean.html>. Consultado: 29 dic. 2026.

<a id="ref-12"></a>
[12] R Core Team, “Read R Code from a File, a Connection or Expressions,” *R Documentation*, paquete `base`, entrada `source`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/source.html>. Consultado: 29 dic. 2026.

<a id="ref-13"></a>
[13] R Core Team, “Double Colon and Triple Colon Operators,” *R Documentation*, paquete `base`, entrada `ns-dblcolon`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/ns-dblcolon.html>. Consultado: 29 dic. 2026.

<a id="ref-14"></a>
[14] R Core Team, “Matrices,” *R Documentation*, paquete `base`, entrada `matrix`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/matrix.html>. Consultado: 29 dic. 2026.

<a id="ref-15"></a>
[15] R Core Team, “Apply Functions Over Array Margins,” *R Documentation*, paquete `base`, entrada `apply`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/apply.html>. Consultado: 29 dic. 2026.

<a id="ref-16"></a>
[16] R Core Team, “Form Row and Column Sums and Means,” *R Documentation*, paquete `base`, entrada `colSums`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/colSums.html>. Consultado: 29 dic. 2026.

<a id="ref-17"></a>
[17] R Core Team, “Lists - Generic and Dotted Pairs,” *R Documentation*, paquete `base`, entrada `list`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/list.html>. Consultado: 29 dic. 2026.

<a id="ref-18"></a>
[18] R Core Team, “Data Frames,” *R Documentation*, paquete `base`, entrada `data.frame`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/data.frame.html>. Consultado: 29 dic. 2026.

<a id="ref-19"></a>
[19] R Core Team, “Factors,” *R Documentation*, paquete `base`, entrada `factor`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/factor.html>. Consultado: 29 dic. 2026.

<a id="ref-20"></a>
[20] R Core Team, *The R Language Definition*, ver. 4.6.2, 29 oct. 2026. [En línea]. Disponible en: <https://cran.r-project.org/doc/manuals/r-release/R-lang.html>. Consultado: 29 dic. 2026.

<a id="ref-21"></a>
[21] R Core Team, “Common Higher-Order Functions in Functional Programming Languages,” *R Documentation*, paquete `base`, entrada `funprog`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/funprog.html>. Consultado: 29 dic. 2026.

<a id="ref-22"></a>
[22] R Core Team, “Force Evaluation of an Argument,” *R Documentation*, paquete `base`, entrada `force`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/force.html>. Consultado: 29 dic. 2026.

<a id="ref-23"></a>
[23] R Core Team, “Objects With Fields Treated by Reference (OOP-style),” *R Documentation*, paquete `methods`, entrada `setRefClass`, s. f. [En línea]. Disponible en <https://stat.ethz.ch/R-manual/R-devel/library/methods/html/refClass.html>. Consultado el 29 dic. 2026.

<a id="ref-24"></a>
[24] W. Chang, *R6: Encapsulated Classes with Reference Semantics*, paquete de R, ver. 2.6.1, 2025. [En línea]. Disponible en <https://r6.r-lib.org/>. Consultado el 29 dic. 2026.

<a id="ref-25"></a>
[25] R Core Team, “Class Methods,” *R Documentation*, paquete `base`, entrada `UseMethod`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/UseMethod.html>. Consultado: 29 dic. 2026.

<a id="ref-26"></a>
[26] R Core Team, “Print Values,” *R Documentation*, paquete `base`, entrada `print`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/print.html>. Consultado: 29 dic. 2026.

<a id="ref-27"></a>
[27] R Core Team, “Install Packages from Repositories or Local Files,” *R Documentation*, paquete `utils`, entrada `install.packages`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/utils/html/install.packages.html>. Consultado: 29 dic. 2026.

<a id="ref-28"></a>
[28] R Core Team, “RTools: Toolchains for building R and R packages from source on Windows,” *CRAN*, s. f. [En línea]. Disponible en: <https://cran.r-project.org/bin/windows/Rtools/>. Consultado: 29 dic. 2026.

<a id="ref-29"></a>
[29] H. Wickham *et al.*, “Create Elegant Data Visualisations Using the Grammar of Graphics,” *ggplot2*, documentación en línea, s. f. [En línea]. Disponible en: <https://ggplot2.tidyverse.org/>. Consultado: 29 dic. 2026.

<a id="ref-30"></a>
[30] H. Wickham *et al.*, “Bar charts,” *ggplot2*, documentación en línea, s. f. [En línea]. Disponible en: <https://ggplot2.tidyverse.org/reference/geom_bar.html>. Consultado: 29 dic. 2026.

<a id="ref-31"></a>
[31] H. Wickham *et al.*, “Reference lines: horizontal, vertical, and diagonal,” *ggplot2*, documentación en línea, s. f. [En línea]. Disponible en: <https://ggplot2.tidyverse.org/reference/geom_abline.html>. Consultado: 29 dic. 2026.

<a id="ref-32"></a>
[32] H. Wickham *et al.*, “Save a ggplot (or other grid object) with sensible defaults,” *ggplot2*, documentación en línea, s. f. [En línea]. Disponible en: <https://ggplot2.tidyverse.org/reference/ggsave.html>. Consultado: 29 dic. 2026.

<a id="ref-33"></a>
[33] R Core Team, “Condition Handling and Recovery,” *R Documentation*, paquete `base`, entrada `conditions`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/conditions.html>. Consultado: 29 dic. 2026.

<a id="ref-34"></a>
[34] R Core Team, “Stop Function Execution,” *R Documentation*, paquete `base`, entrada `stop`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/stop.html>. Consultado: 29 dic. 2026.

<a id="ref-35"></a>
[35] R Core Team, “Warning Messages,” *R Documentation*, paquete `base`, entrada `warning`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/warning.html>. Consultado: 29 dic. 2026.

<a id="ref-36"></a>
[36] R Core Team, “‘Not Available’ / Missing Values,” *R Documentation*, paquete `base`, entrada `NA`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/NA.html>. Consultado: 29 dic. 2026.

<a id="ref-37"></a>
[37] R Core Team, “Apply a Function over a List or Vector,” *R Documentation*, paquete `base`, entrada `lapply`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/lapply.html>. Consultado: 29 dic. 2026.

<a id="ref-38"></a>
[38] H. Wickham, “Unit Testing for R,” *testthat*, documentación en línea, s. f. [En línea]. Disponible en: <https://testthat.r-lib.org/>. Consultado: 29 dic. 2026.

<a id="ref-39"></a>
[39] R Core Team, “Debug a Function,” *R Documentation*, paquete `base`, entrada `debug`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/debug.html>. Consultado: 29 dic. 2026.

<a id="ref-40"></a>
[40] R Core Team, “Environment Browser,” *R Documentation*, paquete `base`, entrada `browser`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/browser.html>. Consultado: 29 dic. 2026.

<a id="ref-41"></a>
[41] R Core Team, “Get and Print Call Stacks,” *R Documentation*, paquete `base`, entrada `traceback`, s. f. [En línea]. Disponible en: <https://stat.ethz.ch/R-manual/R-devel/library/base/html/traceback.html>. Consultado: 29 dic. 2026.

<a id="ref-42"></a>
[42] H. Wickham, “Run a test,” *testthat*, documentación en línea, s. f. [En línea]. Disponible en: <https://testthat.r-lib.org/reference/test_that.html>. Consultado: 29 dic. 2026.

<a id="ref-43"></a>
[43] H. Wickham, “Do you expect an error, warning, message, or other condition?” *testthat*, documentación en línea, s. f. [En línea]. Disponible en: <https://testthat.r-lib.org/reference/expect_error.html>. Consultado: 29 dic. 2026.

[Volver a los contenidos](#contenidos)
