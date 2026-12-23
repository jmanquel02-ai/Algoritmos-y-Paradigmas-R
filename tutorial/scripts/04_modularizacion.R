# Tutorial de programación en R
# Capítulo 5. Modularización
# Ejecutar desde la raíz del proyecto de RStudio.

source("tutorial/scripts/funciones_notas.R", encoding = "UTF-8")

# Las dos personas tienen las mismas ponderaciones.
pesos <- c(30, 30, 40)
promedio_jonathan <- calcular_promedio(c(5.0, 4.5, 6.0), pesos)
promedio_ana <- calcular_promedio(c(3.0, 4.0, 3.5), pesos)

mostrar_resultado("Jonathan", promedio_jonathan)
mostrar_resultado("Ana", promedio_ana)

# ¿Qué cambia si se exige un promedio mínimo de 5,5?
cat("Con un mínimo de 5.50\n")
mostrar_resultado("Jonathan", promedio_jonathan, minimo = 5.5)

# Comparar con el cálculo del capítulo 3 y probar el límite de aprobación.
stopifnot(
  isTRUE(all.equal(promedio_jonathan, 5.25)),
  isTRUE(all.equal(promedio_ana, 3.50)),
  isTRUE(all.equal(calcular_promedio(c(5, 4.5, 6), pesos / 100), promedio_jonathan)),
  determinar_estado(4.0) == "Aprobado",
  determinar_estado(promedio_ana) == "Reprobado",
  determinar_estado(promedio_jonathan, minimo = 5.5) == "Reprobado"
)
cat("Todas las comprobaciones fueron exitosas.\n")
