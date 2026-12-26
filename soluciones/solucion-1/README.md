# Solución 1. ¿Alcanzan los computadores para el taller?

[Volver al enunciado y a los casos de prueba](../../ejercicios/ejercicio-1/README.md)

## Estrategia

Primero se calcula la capacidad del laboratorio en personas. Si la
asistencia supera esa capacidad, la diferencia queda en espera. Solo
quienes participan necesitan un computador.

Después se forman parejas. Cada pareja ocupa un equipo y, si queda una
persona sin pareja, se ocupa un equipo adicional.

## Pseudocódigo

`DIV` representa la división entera y `MOD` representa el resto.

```text
ALGORITMO OrganizarTaller
    LEER estudiantes, equipos
    capacidad ← 2 * equipos

    SI estudiantes > capacidad ENTONCES
        participantes ← capacidad
        en_espera ← estudiantes - capacidad
    SINO
        participantes ← estudiantes
        en_espera ← 0
    FIN SI

    ocupados ← participantes DIV 2
    SI participantes MOD 2 = 1 ENTONCES
        ocupados ← ocupados + 1
    FIN SI

    libres ← equipos - ocupados
    ESCRIBIR ocupados, libres, en_espera
FIN ALGORITMO
```

## Seguimiento con nueve estudiantes y seis equipos

| Paso | Cálculo | Resultado |
|---|---|---|
| Determinar la capacidad | 2 × 6 | 12 puestos |
| Comparar la asistencia con la capacidad | 9 ≤ 12 | 9 participantes y 0 en espera |
| Formar parejas | 9 DIV 2 | 4 parejas |
| Revisar el resto | 9 MOD 2 | 1 estudiante sin pareja |
| Contar computadores ocupados | 4 + 1 | 5 equipos |
| Contar computadores libres | 6 − 5 | 1 equipo |

## Cómo comprobar la solución

Con 13 estudiantes y 6 equipos participan 12 y queda una persona en
espera. Si se formaran parejas con las 13 personas antes de comprobar
la capacidad, el programa pediría un séptimo computador. Con 12 estudiantes
se ocupan los mismos seis equipos y la espera baja a cero.

Hay dos igualdades que deben cumplirse en todos los casos.

- Participantes + personas en espera = estudiantes que llegaron.
- Equipos ocupados + equipos libres = computadores disponibles al comienzo.

Si no hay equipos, la capacidad es cero y todos esperan. Si no hay
estudiantes, se conservan todos los equipos libres. El algoritmo divide
siempre por dos, por lo que ambos casos se resuelven sin dividir por cero.

## Respuesta a la pregunta de reflexión

Con 11 estudiantes se forman cinco parejas y una persona trabaja sola.
Los seis computadores están ocupados, pero queda un puesto junto a esa
persona. Puede incorporarse un estudiante más sin ocupar otro equipo.
