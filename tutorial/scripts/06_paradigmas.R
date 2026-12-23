# Tutorial de programación en R
# Capítulo 7. Paradigmas de programación

# Datos de entrada
promedios <- c(
  Jonathan = 5.25,
  Ana = 3.50,
  Diego = 4.00
)

NOTA_APROBACION <- 4.0

# 1. Programación imperativa

cat("\n1. Programación imperativa\n")

total_imperativo <- 0

for (nota in promedios) {
  if (nota >= NOTA_APROBACION) {
    total_imperativo <- total_imperativo + 1
  }
}

cat("Estudiantes aprobados:", total_imperativo, "\n")


# 2. Programación vectorizada

cat("\n2. Programación vectorizada\n")

total_vectorizado <- sum(promedios >= NOTA_APROBACION)

cat("Estudiantes aprobados:", total_vectorizado, "\n")


# 3. Programación funcional

cat("\n3. Programación funcional\n")

# Crear una clausura
crear_criterio <- function(minimo) {
  force(minimo)
  
  function(nota) {
    nota >= minimo
  }
}

# Crear dos criterios de aprobación
aprueba_4 <- crear_criterio(4.0)
aprueba_5 <- crear_criterio(5.0)

# Filter selecciona los elementos que cumplen la condición
aprobados <- Filter(aprueba_4, promedios)

# Map aplica una función a cada elemento
indicadores <- Map(
  function(nota) as.integer(aprueba_4(nota)),
  promedios
)

# Reduce combina los resultados
total_funcional <- Reduce(`+`, indicadores, init = 0)

cat("Estudiantes aprobados:", total_funcional, "\n")

print(aprobados)


# 4. Demostración de clausuras

cat("\n4. Clausuras\n")

cat("Nota 4.0 con mínimo 4.0:", aprueba_4(4.0), "\n")
cat("Nota 4.0 con mínimo 5.0:", aprueba_5(4.0), "\n")


# 5. Programación orientada a objetos mediante S3

cat("\n5. Programación orientada a objetos - S3\n")

# Crear un objeto de clase resumen_curso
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

# Definir un método personalizado de impresión
print.resumen_curso <- function(x, ...) {
  
  cat("Resumen académico\n")
  cat("Total de estudiantes:", x$total, "\n")
  cat("Cantidad de aprobados:", x$cantidad, "\n")
  
  cat("Estudiantes aprobados:",
      paste(x$aprobados, collapse = ", "), "\n")
  
  invisible(x)
}

# Crear el objeto
resumen <- crear_resumen(promedios, aprueba_4)

# Consultar su clase
print(class(resumen))

# Ejecutar el método correspondiente
print(resumen)


# 6. Verificación de resultados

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