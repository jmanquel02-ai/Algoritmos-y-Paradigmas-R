# Tutorial de programación en R
# Capítulo 4 - Control de flujo

# 4.1 Estructuras condicionales
nota <- 5.5

if (nota >= 6.0) {
  print("Rendimiento destacado")
} else if (nota >= 4.0) {
  print("Aprobado")
} else {
  print("Reprobado")
}

# 4.2 Condicionales vectorizados
notas <- c(5.5, 3.2, 6.1, 4.0, 2.8)

resultado <- ifelse(notas >= 4.0, "Aprobado", "Reprobado")

print(resultado)

# 4.3 Estructuras iterativas

# Ciclo for
for (nota in notas) {
  print(nota)
}

# Ciclo while
contador <- 1

while (contador <= 5) {
  print(contador)
  contador <- contador + 1
}

# Ciclo repeat
contador <- 1

repeat {
  print(contador)
  
  if (contador == 5) {
    break
  }
  
  contador <- contador + 1
}

# 4.4 Instrucción next
for (nota in notas) {
  
  if (nota < 4.0) {
    next
  }
  
  print(nota)
}

# 4.5 Actividad de comprobación

aprobados <- 0
reprobados <- 0

# Clasificación mediante ciclos y condicionales
for (nota in notas) {
  
  if (nota >= 4.0) {
    aprobados <- aprobados + 1
  } else {
    reprobados <- reprobados + 1
  }
  
}

porcentaje <- aprobados / length(notas) * 100

# Mostrar resultados
print(paste("Aprobados:", aprobados))
print(paste("Reprobados:", reprobados))
print(paste("Porcentaje de aprobación:", porcentaje, "%"))

# Alternativa vectorizada
aprobados_vec <- sum(notas >= 4.0)
reprobados_vec <- sum(notas < 4.0)
porcentaje_vec <- mean(notas >= 4.0) * 100

# Verificación de resultados
stopifnot(aprobados == 3)
stopifnot(reprobados == 2)
stopifnot(porcentaje == 60)

# Comparación entre implementaciones
stopifnot(aprobados == aprobados_vec)
stopifnot(reprobados == reprobados_vec)
stopifnot(isTRUE(all.equal(porcentaje, porcentaje_vec)))

print("Todas las comprobaciones fueron exitosas.")