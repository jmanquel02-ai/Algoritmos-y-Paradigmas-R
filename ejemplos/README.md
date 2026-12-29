# Ejemplos de programación en R

La dificultad aumenta con cada problema. Primero se trabaja con un vector,
luego con tablas y funciones, y finalmente con algoritmos y modelos.
Cada ejemplo se ejecuta desde la raíz del proyecto en RStudio.

| Ejemplo | Dificultad | Pregunta | Concepto nuevo |
|---|---|---|---|
| [1. Temperaturas en Temuco](./ejemplo-1/) | Básica | ¿Cuántos días tuvieron mínimas bajo cero? | Ciclos, condiciones y vectores |
| [2. Compras de supermercado](./ejemplo-2/) | Básica a intermedia | ¿El hogar que compra más veces genera más ventas? | Funciones y tablas por grupo |
| [3. Inventario forestal de Rucamanque](./ejemplo-3/) | Intermedia | ¿Qué parcela tiene más árboles por hectárea? | Listas, agrupación con lapply() y gráficos |
| [4. Registros de vuelos](./ejemplo-4/) | Intermedia | ¿Cómo influye el algoritmo al ordenar registros? | Ordenamiento y comparación de tiempos |
| [5. Demanda eléctrica](./ejemplo-5/) | Intermedia a avanzada | ¿Cómo estimar la demanda a partir de la temperatura? | Modelos estadísticos y predicción |
| [6. Aguas subterráneas](./ejemplo-6/) | Avanzada | ¿Qué pozos presentan comportamientos similares? | Aprendizaje no supervisado con K-means |

Cada carpeta incluye el código en R, los datos, las fuentes y la evidencia de ejecución.

## Correspondencia con la pauta

Los ejemplos siguen un orden de dificultad. La primera columna identifica
el requisito de la pauta y los enlaces llevan a los ejemplos que lo ilustran.

| Requisito | Ejemplo | Qué revisar |
|---|---|---|
| 1. Sintaxis básica | [1. Temperaturas](./ejemplo-1/) | Asignación, comparación con cero, ciclo `for` y condición `if`. |
| 2. Funciones y modularización | [2. Compras](./ejemplo-2/) | [funciones.R](./ejemplo-2/funciones.R) define `resumir_hogar()`. [main.R](./ejemplo-2/main.R) la carga con `source()` y la aplica a cada hogar. |
| 3. Paradigma representativo | [3. Inventario forestal](./ejemplo-3/) | Programación funcional. `lapply()` recibe `resumir_parcela` como argumento y la aplica a cada tabla. |
| 4. Estructura de datos avanzada | [3. Inventario forestal](./ejemplo-3/) | `split()` crea una lista de cinco tablas. La [sección 4](./ejemplo-3/README.md#4-manipular-una-lista-sin-alterar-el-inventario) muestra cómo consultar, agregar y eliminar elementos en una copia. El diagrama UML describe la lista original. |
| 5. Algoritmo relevante | [4. Vuelos](./ejemplo-4/) | Ordenamiento por inserción y Quicksort, con verificación de empates y comparación con `order()`. |
| 6. Característica distintiva | [6. Aguas subterráneas](./ejemplo-6/) y [5. Demanda eléctrica](./ejemplo-5/) | El ejemplo 6 combina matrices, análisis de componentes principales (PCA) y K-means. El 5 complementa el análisis con fórmulas de R y modelos ajustados con `lm()`. |

En el ejemplo 3 se pueden examinar por separado la forma de **organizar**
los datos (requisito 4) y la forma de **procesarlos** (requisito 3).
