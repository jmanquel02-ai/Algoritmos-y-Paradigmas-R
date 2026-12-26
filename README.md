# Lenguaje de programación R

## Proyecto final de Algoritmos y Paradigmas

### Información académica

| Información | Detalle |
|---|---|
| Universidad | Universidad de La Frontera |
| Carrera | Ingeniería Civil Informática |
| Asignatura | Algoritmos y Paradigmas |
| Código | ICC507-1 |
| Autor | Jonathan Manquel |
| Lenguaje seleccionado | R |
| Versión del lenguaje | 4.6.2 |
| Año académico | 2026 |

## Descripción del proyecto

El presente proyecto tiene como finalidad investigar,
analizar y experimentar con el lenguaje de programación R,
considerando sus características técnicas, paradigmas de
programación, estructuras de datos, capacidades algorítmicas
y principales ámbitos de aplicación.

## Objetivo general

Analizar las características y capacidades del lenguaje R
mediante una investigación técnica y el desarrollo de
implementaciones prácticas que permitan comprender su
funcionamiento y aplicación en la resolución de problemas
computacionales.

## Contenido del repositorio

| Producto | Descripción |
|---|---|
| [Informe de investigación](./informe/) | Análisis conceptual y técnico del lenguaje R. |
| [Tutorial de uso](./tutorial/) | Guía práctica para aprender a programar en R. |
| [Ejemplos de programación](./ejemplos/) | Seis implementaciones funcionales y documentadas. |
| [Ejercicios](./ejercicios/) | Cinco actividades de dificultad progresiva. |
| [Soluciones](./soluciones/) | Soluciones de referencia en pseudocódigo. |
| [Presentación](./presentacion/) | Material de apoyo para la exposición final. |

## Tecnologías y herramientas

- R.
- RStudio.
- Visual Studio Code.
- Git.
- GitHub.
- LaTeX.

## Dependencias

Para el [tutorial](./tutorial/) se usaron R 4.6.2 y RStudio 2026.12.0.298.
El capítulo 8 utiliza `ggplot2` (4.0.5) y el capítulo 10 utiliza
`testthat` (3.3.2). Si faltan ambos paquetes, se pueden instalar
desde la consola de R con `install.packages(c("ggplot2", "testthat"))`.

Abre `Algoritmos-y-Paradigmas-R.Rproj` y ejecuta los scripts desde
la raíz del repositorio para que funcionen las rutas relativas.

## Instrucciones de ejecución

El [índice de los seis ejemplos](./ejemplos/) indica la dificultad y el
concepto que introduce cada programa. Cada carpeta incluye un README,
el script, los datos y una captura de la ejecución.

Los ejemplos 1 y 2 usan R base. Para los ejemplos 3 a 6 también se necesita
`ggplot2`. Si ya lo instalaste para el tutorial, puedes usarlo aquí.
Desde la raíz del proyecto, ejecuta el primer ejemplo en la consola de R.

```r
source("ejemplos/ejemplo-1/main.R", encoding = "UTF-8")
```

Cambia el número de la carpeta para ejecutar otro ejemplo. Los ejemplos
3 a 6 vuelven a guardar el gráfico en su carpeta con cada ejecución.
La captura `ejecucion.png` se conserva por separado.

## Uso de inteligencia artificial

Durante el desarrollo del proyecto se utilizan herramientas
de inteligencia artificial, específicamente ChatGPT y Claude,
como apoyo a la investigación, planificación, documentación
y desarrollo de código.

El contenido será revisado mediante documentación oficial,
ejecución de programas, casos de prueba y verificación de
los resultados obtenidos.

## Estado del proyecto

En desarrollo.