# Solución 4. Priorización de inscripciones

[Volver al enunciado y a los casos de prueba](../../ejercicios/ejercicio-4/README.md)

## Estrategia

El vector inicial contiene los índices de las filas en orden de llegada.
En cada paso insertamos una solicitud en la parte que ya está ordenada.
Al desplazar índices, el nombre y los antecedentes de cada persona
permanecen juntos en la tabla original.

## 1. Comparar dos solicitudes

Se comparan primero las esperas. Si coinciden, gana la persona con menos
talleres completados. Cuando los dos conteos coinciden, la comparación
estricta devuelve falso en ambos sentidos.

```text
FUNCIÓN va_antes(datos, a, b)
    SI datos[a].esperas ≠ datos[b].esperas ENTONCES
        DEVOLVER datos[a].esperas > datos[b].esperas
    FIN SI

    DEVOLVER datos[a].talleres < datos[b].talleres
FIN FUNCIÓN
```

## 2. Ordenar por inserción

Los índices comienzan en 1. La condición del ciclo comprueba el límite
antes de consultar la posición correspondiente.

```text
FUNCIÓN priorizar(datos)
    n ← NÚMERO_DE_FILAS(datos)
    SI n < 2 ENTONCES
        DEVOLVER datos
    FIN SI

    indices ← [1, 2, ..., n]

    PARA i DESDE 2 HASTA n HACER
        actual ← indices[i]
        j ← i - 1

        MIENTRAS j >= 1 HACER
            SI NO va_antes(datos, actual, indices[j]) ENTONCES
                SALIR DEL MIENTRAS
            FIN SI
            indices[j + 1] ← indices[j]
            j ← j - 1
        FIN MIENTRAS

        indices[j + 1] ← actual
    FIN PARA

    DEVOLVER FILAS_EN_ORDEN(datos, indices)
FIN FUNCIÓN
```

## 3. Consultar los dos primeros puestos

```text
ALGORITMO MostrarPrioridad
    LEER solicitudes
    lista ← priorizar(solicitudes)
    ESCRIBIR lista
    PARA i DESDE 1 HASTA MÍNIMO(2, NÚMERO_DE_FILAS(lista)) HACER
        ESCRIBIR lista[i].nombre
    FIN PARA
FIN ALGORITMO
```

## Seguimiento del grupo completo

La última columna muestra solo la parte que ya está ordenada después
de incorporar a cada persona.

| Se incorpora | Motivo de su posición | Parte ordenada |
|---|---|---|
| Lara | Es la primera solicitud | Lara |
| Zoe | Tiene más esperas que Lara | Zoe, Lara |
| Ana | Empata con Zoe y llegó después | Zoe, Ana, Lara |
| Hugo | Tiene dos esperas y ningún taller | Hugo, Zoe, Ana, Lara |
| Omar | Tiene cero esperas | Hugo, Zoe, Ana, Lara, Omar |
| Inés | Supera a Omar en esperas y a Lara por tener menos talleres | Hugo, Zoe, Ana, Inés, Lara, Omar |

Los índices finales son `[4, 2, 3, 6, 1, 5]`. Los dos cupos corresponden
a **Hugo y Zoe**. Hugo tiene las mismas dos esperas que Zoe y Ana, pero
ha completado menos talleres. El segundo cupo depende del orden de llegada.

## Por qué funciona

Antes de cada inserción, la parte izquierda ya está ordenada. El algoritmo
desplaza a la derecha solo las solicitudes de menor prioridad que la
actual. En cuanto encuentra una de prioridad mayor o igual, inserta la
actual justo después. Esa comparación estricta hace estable el ordenamiento
por inserción [\[1\]](#ref-1). Por ejemplo, si Zoe llegó antes que Ana y
ambas empatan, Ana nunca adelanta a Zoe.

Con la entrada `[Ana, Zoe]` ambas conservan su posición. Si se cambiara
el operador `<` por `<=` al comparar talleres, la última persona en llegar
adelantaría a la primera. En el grupo completo, Ana desplazaría a Zoe y
se quedaría con el segundo cupo. El caso de empate en orden inverso
también detecta este error.

## Costo del algoritmo

Si la entrada ya está ordenada, cada solicitud nueva requiere una sola
comparación y el tiempo crece de forma lineal, O(n). En el peor caso,
cada inserción desplaza todas las solicitudes anteriores. Con seis filas
puede haber hasta 1 + 2 + 3 + 4 + 5 = 15 desplazamientos. En general, el
máximo es n(n − 1)/2 y el tiempo es O(n²) [\[1\]](#ref-1).

El vector de índices ocupa O(n) espacio adicional. La tabla de salida se
construye una sola vez al seleccionar las filas en el orden final.

## Referencias

<a id="ref-1"></a>
[1] R. Sedgewick y K. Wayne, “Algorithms and Data Structures Cheatsheet,” *Algorithms*, 4.ª ed., Princeton University, s. f. [En línea]. Disponible en <https://algs4.cs.princeton.edu/cheatsheet/>. Consultado el 29 dic. 2026.
