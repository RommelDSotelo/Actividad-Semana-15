# Practica Calificada - Semana 15
# Autor: Rommel Delgado Sotelo

# 1. Importar los datos
datos <- read.csv("datos/practica.csv")

# 2. Visualizar los datos
print(datos)

# 3. Verificar columnas e identificadores
stopifnot(
  identical(names(datos), c("id", "horas", "puntaje")),
  !anyNA(datos$id),
  !anyDuplicated(datos$id)
)

# 4. Validar los rangos
stopifnot(
  all(datos$horas >= 0, na.rm = TRUE),
  all(datos$puntaje >= 0 & datos$puntaje <= 20,
      na.rm = TRUE)
)

# 5. Identificar datos faltantes
print(colSums(is.na(datos)))

# 6. Seleccionar registros completos
completos <- complete.cases(datos[, c("horas", "puntaje")])
datos_limpios <- datos[completos, ]

# 7. Verificar los registros
cat("Registros originales:", nrow(datos), "\n")
cat("Registros analizados:", nrow(datos_limpios), "\n")
cat("Registro excluido:", datos$id[!completos], "\n")


# 8. Calcular estadisticos descriptivos
resumen <- data.frame(
  variable = c("Horas", "Puntaje"),
  n = nrow(datos_limpios),
  media = c(
    mean(datos_limpios$horas),
    mean(datos_limpios$puntaje)
  ),
  desviacion_estandar = c(
    sd(datos_limpios$horas),
    sd(datos_limpios$puntaje)
  )
)

print(resumen)

# 9. Grafico de dispersion
plot(
  datos_limpios$horas,
  datos_limpios$puntaje,
  main = "Horas de practica y puntaje",
  xlab = "Horas semanales de practica",
  ylab = "Puntaje obtenido",
  pch = 19,
  col = "blue"
)

abline(
  lm(puntaje ~ horas, data = datos_limpios),
  col = "red",
  lwd = 2
)

# 10. Correlacion de Pearson
correlacion <- cor.test(
  datos_limpios$horas,
  datos_limpios$puntaje,
  method = "pearson",
  alternative = "two.sided",
  conf.level = 0.95
)

print(correlacion)

# 11. Crear carpeta de resultados
dir.create("resultados", showWarnings = FALSE)

# 12. Guardar resumen estadistico
write.csv(
  resumen,
  "resultados/resumen.csv",
  row.names = FALSE
)

# 13. Guardar grafico de dispersion
png(
  "resultados/dispersion.png",
  width = 1200,
  height = 800,
  res = 120
)

plot(
  datos_limpios$horas,
  datos_limpios$puntaje,
  main = "Horas de practica y puntaje",
  xlab = "Horas semanales de practica",
  ylab = "Puntaje obtenido",
  pch = 19,
  col = "blue"
)

abline(
  lm(puntaje ~ horas, data = datos_limpios),
  col = "red",
  lwd = 2
)

dev.off()

# 14. Guardar correlacion de Pearson
capture.output(
  {
    cat("Registros originales:", nrow(datos), "\n")
    cat("Registros analizados:", nrow(datos_limpios), "\n")
    cat("Registro excluido:", datos$id[!completos], "\n")
    cat("Nivel de significancia: 0.05\n")
    print(correlacion)
  },
  file = "resultados/correlacion.txt"
)

# 15. Guardar informacion de la sesion
capture.output(
  sessionInfo(),
  file = "resultados/sesion.txt"
)