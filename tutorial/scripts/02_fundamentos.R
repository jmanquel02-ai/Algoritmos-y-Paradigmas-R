# Tutorial de programación en R
# Capítulo 3 - Fundamentos del lenguaje

# 3.1 Variables y asignación
nombre <- "Jonathan"
carrera <- "Ingeniería Civil Informática"
anio_ingreso <- 2024L
estudiante <- TRUE

print(nombre)
print(carrera)
print(anio_ingreso)
print(estudiante)

# 3.2 Variables predefinidas y palabras reservadas
radio <- 5
area <- pi * radio^2

print(area)

NOTA_APROBACION <- 4.0

# 3.3 Tipos de datos
print(typeof(nombre))
print(typeof(carrera))
print(typeof(anio_ingreso))
print(typeof(estudiante))

# Diferencia entre double e integer
print(typeof(2024))
print(typeof(2024L))

# 3.4 Operadores aritméticos
a <- 10
b <- 3

print(a + b)
print(a - b)
print(a * b)
print(a / b)
print(a ^ b)
print(a %% b)
print(a %/% b)

# 3.5 Operadores relacionales
nota <- 5.5
aprobado <- nota >= NOTA_APROBACION

print(aprobado)

# 3.6 Operadores lógicos
asistencia <- 85
aprobado <- nota >= 4.0 && asistencia >= 75

print(aprobado)

# 3.7 Conversión de tipos
texto <- "2024"
numero <- as.integer(texto)

print(numero)
print(typeof(numero))

# 3.8 Valores especiales
print(10 / 0)
print(0 / 0)
print(is.na(NA))
print(is.null(NULL))

# 3.9 Operaciones vectorizadas
notas <- c(4.5, 5.0, 3.5, 6.0)
notas_actualizadas <- notas + 0.5

print(notas_actualizadas)

# 3.10 Actividad de comprobación
nota1 <- 5.0
nota2 <- 4.5
nota3 <- 6.0

# Calcular promedio ponderado
promedio <- nota1 * 0.30 +
  nota2 * 0.30 +
  nota3 * 0.40

aprobado <- promedio >= NOTA_APROBACION

# Mostrar resultados
print(paste("Estudiante:", nombre))
print(paste("Carrera:", carrera))
print(paste("Año de ingreso:", anio_ingreso))
print(paste("Promedio:", promedio))
print(paste("Aprobado:", aprobado))

# Alternativa vectorizada
calificaciones <- c(5.0, 4.5, 6.0)
ponderaciones <- c(0.30, 0.30, 0.40)

promedio_vectorizado <- sum(calificaciones * ponderaciones)

print(promedio_vectorizado)

# Verificación de resultados
stopifnot(isTRUE(all.equal(promedio, 5.25)))
stopifnot(isTRUE(all.equal(promedio, promedio_vectorizado)))
stopifnot(aprobado)

print("Todas las comprobaciones fueron exitosas.")