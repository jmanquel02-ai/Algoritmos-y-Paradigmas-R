# Tutorial de programación en R
# Capítulo 6. Estructuras de datos

# Cargar funciones del capítulo anterior
source("tutorial/scripts/funciones_notas.R", encoding = "UTF-8")

# 1. Vectores
nombres <- c("Jonathan", "Ana", "Diego")
pesos <- c(30, 30, 40)

print(nombres)
print(nombres[1])

# 2. Matrices
notas <- matrix(
  c(5.0, 4.5, 6.0,
    3.0, 4.0, 3.5,
    3.0, 5.0, 4.0),
  nrow = 3,
  byrow = TRUE
)

# Asignar nombres a filas y columnas
rownames(notas) <- nombres
colnames(notas) <- c("Evaluacion_1", "Evaluacion_2", "Evaluacion_3")

print(notas)

# Acceder a una posición específica
print(notas[1, 2])

# Calcular promedios por estudiante
promedios <- apply(notas, 1, calcular_promedio, pesos = pesos)

print(promedios)

# Calcular promedios por evaluación
print(round(colMeans(notas), 2))

# 3. Listas
estudiante <- list(
  nombre = "Jonathan",
  carrera = "Ingeniería Civil Informática",
  anio_ingreso = 2024L,
  notas = notas[1, ]
)

print(estudiante$nombre)
print(estudiante$notas)

# 4. Data frames
curso <- data.frame(
  nombre = nombres,
  promedio = unname(promedios)
)

# Incorporar una nueva columna
curso$estado <- ifelse(
  curso$promedio >= 4.0,
  "Aprobado",
  "Reprobado"
)

# 5. Factores
curso$estado <- factor(
  curso$estado,
  levels = c("Reprobado", "Aprobado")
)

# Mostrar tabla completa
cat("\nRegistro de estudiantes\n")
print(curso)

# Filtrar estudiantes aprobados
aprobados <- curso[curso$promedio >= 4.0, ]

cat("\nEstudiantes aprobados\n")
print(aprobados)

# Recorrer los registros
cat("\nRecorrido de estudiantes\n")

for (i in seq_len(nrow(curso))) {
  cat(curso$nombre[i], "-",
      as.character(curso$estado[i]), "\n")
}

# Resumen estadístico
cat("\nResumen del curso\n")

print(table(curso$estado))

porcentaje <- mean(curso$promedio >= 4.0) * 100

cat("Porcentaje de aprobación:",
    round(porcentaje, 2), "%\n")

# Verificación de resultados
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