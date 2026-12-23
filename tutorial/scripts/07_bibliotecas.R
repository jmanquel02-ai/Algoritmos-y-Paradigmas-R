# Tutorial de programación en R
# Capítulo 8. Bibliotecas y paquetes

# Comprobar disponibilidad del paquete
if (!requireNamespace("ggplot2", quietly = TRUE)) {
  stop("Instale ggplot2 mediante install.packages('ggplot2')")
}

# Cargar biblioteca
library(ggplot2)

# Consultar versión instalada
cat("Versión de ggplot2:\n")
print(packageVersion("ggplot2"))

# Crear registro de estudiantes
curso <- data.frame(
  nombre = c("Jonathan", "Ana", "Diego"),
  promedio = c(5.25, 3.50, 4.00)
)

# Conservar el orden de los estudiantes
curso$nombre <- factor(
  curso$nombre,
  levels = curso$nombre
)

# Crear función para generar el gráfico
grafico_curso <- function(minimo = 4.0) {
  
  datos <- curso
  
  # Determinar condición de aprobación
  datos$estado <- ifelse(
    datos$promedio >= minimo,
    "Aprobado",
    "Reprobado"
  )
  
  # Crear etiquetas para las barras
  datos$etiqueta <- paste(
    sprintf("%.2f", datos$promedio),
    datos$estado,
    sep = "\n"
  )
  
  # Construcción del gráfico
  ggplot(datos, aes(
    x = nombre,
    y = promedio,
    fill = estado
  )) +
    
    # Línea de aprobación
    geom_hline(
      yintercept = minimo,
      linetype = "dashed",
      color = "#475569",
      linewidth = 0.9
    ) +
    
    # Barras de calificaciones
    geom_col(width = 0.58) +
    
    # Etiquetas interiores
    geom_text(
      aes(
        y = promedio / 2,
        label = etiqueta
      ),
      color = "white",
      fontface = "bold",
      size = 4.5
    ) +
    
    # Colores personalizados
    scale_fill_manual(
      values = c(
        "Aprobado" = "#087F6B",
        "Reprobado" = "#C2413B"
      )
    ) +
    
    # Escala de calificaciones
    scale_y_continuous(
      limits = c(0, 7),
      breaks = 0:7,
      expand = expansion(mult = c(0, 0.05))
    ) +
    
    # Información del gráfico
    labs(
      title = "Rendimiento académico del curso",
      subtitle = paste(
        "Calificación mínima de aprobación:",
        sprintf("%.1f", minimo)
      ),
      x = "Estudiantes",
      y = "Promedio ponderado",
      caption = "Fuente: elaboración propia con datos ficticios."
    ) +
    
    # Tema visual
    theme_minimal(base_size = 13) +
    
    theme(
      plot.title = element_text(
        face = "bold",
        size = 18,
        color = "#17324D"
      ),
      
      plot.subtitle = element_text(
        size = 12,
        color = "#475569"
      ),
      
      axis.text.x = element_text(
        face = "bold",
        size = 12
      ),
      
      panel.grid.major.x = element_blank(),
      panel.grid.minor = element_blank(),
      legend.position = "none",
      
      plot.caption = element_text(
        color = "#64748B",
        size = 10
      )
    )
}

# Generar gráfico
grafico <- grafico_curso(4.0)

# Mostrar gráfico
print(grafico)

# Exportar imagen
ggsave(
  filename = "tutorial/imagenes/07_bibliotecas.png",
  plot = grafico,
  width = 9,
  height = 5.5,
  dpi = 300,
  bg = "white"
)

# Verificación de resultados
stopifnot(
  nrow(curso) == 3,
  sum(curso$promedio >= 4.0) == 2,
  inherits(grafico, "ggplot"),
  file.exists("tutorial/imagenes/07_bibliotecas.png")
)

cat("\nGráfico generado correctamente.\n")
cat("Imagen exportada correctamente.\n")
cat("Todas las comprobaciones fueron exitosas.\n")