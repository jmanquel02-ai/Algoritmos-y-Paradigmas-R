# Ejemplo 3. Inventario forestal de Rucamanque, Temuco.
# Ejecutar desde la raíz del proyecto. Datos de biometrics, treelistinve2.
library(ggplot2)
carpeta <- "ejemplos/ejemplo-3"
arboles <- read.csv(file.path(carpeta, "rucamanque.csv"))

# 1. Cada árbol se identifica por su parcela y su número dentro de ella.
stopifnot(
  nrow(arboles) > 0, !anyNA(arboles[c("parcela", "arbol")]),
  !anyDuplicated(arboles[c("parcela", "arbol")]),
  all(is.finite(arboles$area_m2)), all(arboles$area_m2 > 0),
  all(is.finite(arboles$dap_cm)), all(arboles$dap_cm > 0)
)

# 2. Comparar superficies distintas usando la misma unidad (1 ha = 10 000 m²).
resumir_parcela <- function(datos) {
  superficie <- unique(datos$area_m2)
  stopifnot(length(superficie) == 1)
  cantidad <- nrow(datos)

  data.frame(
    parcela = datos$parcela[1],
    area_m2 = superficie,
    arboles = cantidad,
    dap_medio_cm = mean(datos$dap_cm),
    arboles_ha = cantidad * 10000 / superficie
  )
}

# 3. Separar en grupos, aplicar la función y juntar las filas.
parcelas <- split(arboles, arboles$parcela)
filas <- lapply(parcelas, resumir_parcela)
resumen <- do.call(rbind, filas)

mas_arboles <- resumen$parcela[which.max(resumen$arboles)]
mas_densa <- resumen$parcela[which.max(resumen$arboles_ha)]

cat("Rucamanque | Inventario forestal\n")
cat("Árboles registrados:", nrow(arboles), "| Parcelas:", nrow(resumen), "\n\n")
print(round(resumen, 2), row.names = FALSE)
cat("\nMás árboles registrados: parcela", mas_arboles, "\n")
cat("Mayor densidad: parcela", mas_densa, "\n")

# 4. Verificar los conteos y dos conversiones calculadas a mano.
stopifnot(
  nrow(arboles) == 343, nrow(resumen) == 5,
  sum(resumen$arboles) == nrow(arboles),
  all(resumen$arboles == as.integer(table(arboles$parcela))),
  mas_arboles == 11, mas_densa == 9,
  resumen$arboles_ha[resumen$parcela == 9] == 1360,
  resumen$arboles_ha[resumen$parcela == 11] == 1190
)

# 5. Revisar las alturas de la parcela 9 en una copia de la lista.
local({
  revision <- parcelas
  parcela_9 <- revision[["9"]]
  con_altura <- !is.na(parcela_9$altura_m)
  revision[["alturas_9"]] <- parcela_9[con_altura, , drop = FALSE]

  stopifnot(
    length(revision) == 6,
    nrow(revision[["alturas_9"]]) == 12,
    nrow(revision[["9"]]) == 68
  )

  revision[["alturas_9"]] <- NULL
  stopifnot(identical(revision, parcelas))
})

# 6. Preparar dos paneles, cada uno con su propia escala horizontal.
comparacion <- rbind(
  data.frame(parcela = resumen$parcela, medida = "Árboles contados", valor = resumen$arboles),
  data.frame(parcela = resumen$parcela, medida = "Árboles por hectárea", valor = resumen$arboles_ha)
)
comparacion$medida <- factor(comparacion$medida, levels = unique(comparacion$medida))
comparacion$parcela <- factor(comparacion$parcela, levels = rev(resumen$parcela))

grafico <- ggplot(comparacion, aes(x = valor, y = parcela, fill = medida)) +
  geom_col(width = 0.62, orientation = "y") +
  geom_text(aes(label = valor), hjust = -0.22, fontface = "bold", colour = "#17384A") +
  facet_wrap(~ medida, nrow = 1, scales = "free_x") +
  scale_x_continuous(expand = expansion(mult = c(0, 0.30))) +
  scale_fill_manual(values = c("Árboles contados" = "#377597",
                               "Árboles por hectárea" = "#08785E"), guide = "none") +
  labs(title = "Inventario de Rucamanque",
       subtitle = "Cinco parcelas de distinto tamaño cerca de Temuco",
       x = NULL, y = "Parcela", caption = "Fuente: C. Salas-Eljatib · biometrics, treelistinve2") +
  theme_minimal(base_size = 12) +
  theme(panel.grid.major.y = element_blank(), panel.grid.minor = element_blank(),
        panel.spacing = grid::unit(1.5, "lines"),
        axis.text.y = element_text(face = "bold", colour = "#17384A"),
        strip.text = element_text(face = "bold", colour = "#17384A"),
        plot.title = element_text(face = "bold", colour = "#17384A", size = 18),
        plot.subtitle = element_text(colour = "#385362", margin = margin(b = 10)),
        plot.caption = element_text(colour = "#526978", margin = margin(t = 10)),
        plot.margin = margin(14, 18, 12, 12))

if (interactive()) print(grafico)
salida <- file.path(carpeta, "densidad.png")
ggsave(salida, plot = grafico, width = 9, height = 5, dpi = 180, bg = "white")
stopifnot(file.exists(salida), file.size(salida) > 0)
cat("Gráfico guardado en", salida, "\n")
cat("Todas las comprobaciones fueron exitosas.\n")
