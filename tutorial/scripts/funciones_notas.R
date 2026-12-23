# Capítulo 5. Funciones para trabajar con calificaciones.

# Cada nota debe tener un peso. Se aceptan proporciones o porcentajes.
calcular_promedio <- function(notas, pesos) {
  stopifnot(
    is.numeric(notas), is.numeric(pesos),
    length(notas) > 0, length(notas) == length(pesos),
    all(is.finite(notas)), all(is.finite(pesos)),
    all(pesos >= 0), sum(pesos) > 0
  )
  stats::weighted.mean(notas, pesos)
}

# El mínimo de 4,0 es una regla del ejemplo y se puede cambiar.
determinar_estado <- function(promedio, minimo = 4.0) {
  if (promedio >= minimo) "Aprobado" else "Reprobado"
}

# Esta función actúa como procedimiento. Su propósito es mostrar el resultado.
mostrar_resultado <- function(nombre, promedio, minimo = 4.0) {
  estado <- determinar_estado(promedio, minimo)
  cat(sprintf("%s | Promedio %.2f | %s\n", nombre, promedio, estado))
}
