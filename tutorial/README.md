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