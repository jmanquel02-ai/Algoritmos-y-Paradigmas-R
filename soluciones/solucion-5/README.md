# Solución 5. Asignación de participantes a talleres

[Volver al enunciado y a los casos de prueba](../../ejercicios/ejercicio-5/README.md)

## Estrategia

Primero se validan todas las entradas. Después se ordenan las solicitudes
con la [función de prioridad del ejercicio 4](../solucion-4/README.md).
La función debe trasladar las filas completas, incluidas las dos preferencias.

El reparto sigue una estrategia voraz. En cada turno se elige la mejor
opción disponible para la persona actual. Esa decisión es definitiva.
Por eso conviene distinguir dos objetivos, respetar el turno de cada
persona y ocupar la mayor cantidad posible de cupos.

## 1. Validar antes de asignar

El vector `cupos` contiene los tres nombres válidos. Cada solicitud
debe usar dos nombres distintos de ese vector. Se revisan ambas columnas
antes de descontar el primer cupo, incluso si nadie necesita recurrir a
su segunda opción.

```text
FUNCIÓN validar(datos, cupos)
    PARA CADA valor EN cupos HACER
        SI NO ES_FINITO(valor) O valor < 0 O NO ES_ENTERO(valor) ENTONCES
            ERROR "Los cupos deben ser enteros finitos no negativos"
        FIN SI
    FIN PARA

    PARA CADA fila EN datos HACER
        SI fila.primera NO PERTENECE A NOMBRES(cupos) O
           fila.segunda NO PERTENECE A NOMBRES(cupos) ENTONCES
            ERROR "La solicitud contiene un taller desconocido"
        FIN SI
        SI fila.primera = fila.segunda ENTONCES
            ERROR "Las dos preferencias deben ser distintas"
        FIN SI
    FIN PARA
FIN FUNCIÓN
```

## 2. Reservar como máximo un cupo por persona

`SIN_ASIGNAR` representa un valor de texto faltante. En R corresponde
a `NA_character_`. En el pseudocódigo, `disponibles[opcion]` consulta
el taller por nombre.

```text
FUNCIÓN asignar_talleres(datos, cupos)
    validar(datos, cupos)
    detalle ← priorizar(datos)
    disponibles ← COPIAR(cupos)
    detalle.asignado ← REPETIR(SIN_ASIGNAR, NÚMERO_DE_FILAS(detalle))

    PARA CADA ÍNDICE i DE detalle EN ORDEN HACER
        opciones ← [detalle[i].primera, detalle[i].segunda]
        PARA CADA opcion EN opciones HACER
            SI disponibles[opcion] > 0 ENTONCES
                detalle[i].asignado ← opcion
                disponibles[opcion] ← disponibles[opcion] - 1
                SALIR DEL CICLO DE OPCIONES
            FIN SI
        FIN PARA
    FIN PARA

    pendientes ← ES_FALTANTE(detalle.asignado)
    espera ← SELECCIONAR(detalle.nombre, pendientes)
    comprobar(datos, cupos, detalle, disponibles, espera)
    DEVOLVER LISTA(detalle, disponibles, espera)
FIN FUNCIÓN
```

El ciclo interior termina en cuanto se reserva un lugar. El ciclo exterior
continúa con la siguiente persona. Si ambas opciones están llenas, se
conserva el valor faltante. Filtrar la tabla al final mantiene la espera
en orden de prioridad.

## 3. Comprobar el reparto

`VERIFICAR` detiene la ejecución si la condición es falsa. En R se puede
implementar con `stopifnot()`. Se comparan los saldos de cada taller
porque una suma global podría ocultar un descuento en el taller equivocado.

```text
FUNCIÓN comprobar(datos, cupos, detalle, disponibles, espera)
    VERIFICAR NÚMERO_DE_FILAS(detalle) = NÚMERO_DE_FILAS(datos)
    VERIFICAR SIN_REPETICIONES(detalle.nombre)
    VERIFICAR MISMO_CONJUNTO(detalle.nombre, datos.nombre)
    asignados ← 0
    usados ← VECTOR_DE_CEROS_CON_NOMBRES_DE(cupos)

    PARA CADA fila EN detalle HACER
        SI NO ES_FALTANTE(fila.asignado) ENTONCES
            VERIFICAR fila.asignado PERTENECE A [fila.primera, fila.segunda]
            usados[fila.asignado] ← usados[fila.asignado] + 1
            asignados ← asignados + 1
        FIN SI
    FIN PARA

    PARA CADA taller EN NOMBRES(cupos) HACER
        VERIFICAR disponibles[taller] >= 0
        VERIFICAR usados[taller] + disponibles[taller] = cupos[taller]
    FIN PARA
    VERIFICAR asignados + LONGITUD(espera) = NÚMERO_DE_FILAS(datos)
FIN FUNCIÓN
```

## Seguimiento del caso principal

Cada saldo corresponde al final del turno de la persona indicada.

| Turno | Decisión | R | SQL | Git |
|---|---|---:|---:|---:|
| Inicio | Cupos originales | 1 | 1 | 3 |
| Hugo | Obtiene R, su primera opción | 0 | 1 | 3 |
| Zoe | R está lleno y obtiene SQL | 0 | 0 | 3 |
| Ana | SQL y R están llenos. Queda en espera | 0 | 0 | 3 |
| Inés | Obtiene Git | 0 | 0 | 2 |
| Lara | Obtiene Git | 0 | 0 | 1 |
| Omar | R y SQL están llenos. Queda en espera | 0 | 0 | 1 |

Se asignaron cuatro de los cinco cupos. Los cuatro participantes
asignados y las dos personas en espera suman las seis solicitudes.
Ni Ana ni Omar eligieron Git, de modo que su último cupo queda libre.

## Qué comprueba cada variación

- **Capacidad suficiente.** Con tres cupos de R, uno de SQL y dos de Git,
  las seis personas reciben su primera preferencia.
- **Capacidad cero.** La lista de espera reproduce el orden de prioridad.
- **Empate.** Si Ana se inscribe antes que Zoe, obtiene SQL. Zoe encuentra
  ambas opciones llenas y espera junto con Omar.
- **Tabla vacía.** Se conserva la estructura de la tabla y la capacidad inicial.
- **Cambio de orden de los talleres.** Los nombres permiten descontar el
  cupo correcto aunque Git aparezca primero en el vector.
- **Entrada inválida.** Si Lara elige un taller inexistente como primera
  opción, intentar consultar su saldo puede provocar un error de índice.
  La prueba exige el mensaje de taller desconocido para distinguir las
  dos causas. Si la segunda opción de Hugo es inválida, el reparto podría
  pasarla por alto porque Hugo obtiene R. Validar antes de repartir
  permite detectar ambos casos.

## Costo del algoritmo

Sea n la cantidad de solicitudes. Con tres talleres fijos y dos preferencias
por persona, la asignación examina como máximo 2n opciones. Validar las
entradas y recorrer las asignaciones también tiene costo lineal. Para
comprobar nombres únicos y pertenencia a conjuntos se supone una tabla
de búsqueda con acceso constante en promedio.

El ordenamiento estable por inserción del ejercicio 4 conserva los empates
en orden de llegada. Requiere O(n²) tiempo en el peor caso y O(n) si las
solicitudes ya están ordenadas [\[1\]](#ref-1). Al incluir esta etapa,
el costo total en el peor caso es O(n²). Los índices, el
detalle y la lista de espera requieren O(n) espacio. El saldo de los
tres talleres ocupa espacio constante.

## Respuesta a la pregunta de reflexión

Si Hugo aceptara Git, Zoe podría recibir R y Ana, SQL. Inés y Lara
completarían los tres cupos de Git junto con Hugo. Solo Omar quedaría
en espera. Se ocuparían los cinco puestos.

Para lograr ese reparto habría que permitir que Hugo cediera su primera
opción aun cuando tenía cupo al llegar su turno. El cambio beneficiaría
a Zoe, que pasaría de SQL a R, y a Ana, que saldría de la lista de espera.
El algoritmo solicitado da prioridad a la elección de Hugo. Este caso
muestra por qué esa regla puede dejar una vacante.

## Referencias

<a id="ref-1"></a>
[1] R. Sedgewick y K. Wayne, “Algorithms and Data Structures Cheatsheet,” *Algorithms*, 4.ª ed., Princeton University, s. f. [En línea]. Disponible en <https://algs4.cs.princeton.edu/cheatsheet/>. Consultado el 29 dic. 2026.
