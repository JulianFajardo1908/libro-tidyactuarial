# C01-10-B-r01.R
# Figura §1.10: Comparación entre la recta identidad y d = i / (1 + i), con i > -1
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


datos_d <- tibble(
  i = seq(-0.30, 0.40, by = 0.005),
  d = i / (1 + i),                             # tasa efectiva de descuento equivalente
  identidad = i                                # recta de referencia d = i
)

grafico <- ggplot(datos_d, aes(x = i)) +
  # Bandas suaves Estilo B: tasas negativas vs. positivas
  annotate("rect", xmin = -0.30, xmax = 0, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["oro"]], alpha = 0.06) +
  annotate("rect", xmin = 0, xmax = 0.40, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["azul"]], alpha = 0.05) +
  geom_hline(yintercept = 0, colour = colores_libro[["gris"]], linewidth = 0.5, alpha = 0.6) +
  geom_vline(xintercept = 0, colour = colores_libro[["gris"]], linewidth = 0.5, alpha = 0.6) +
  geom_line(
    data = tidyr::pivot_longer(datos_d, -i, names_to = "serie",
                               values_to = "valor"),
    aes(y = valor, colour = serie, linetype = serie), linewidth = 1.1
  ) +
  annotate("point", x = 0, y = 0, colour = colores_libro[["oro"]], size = 2.6) +
  annotate("text", x = -0.16, y = 0.09, label = "i < 0 (i > -1):\nd < i < 0",
           colour = colores_libro[["oro"]], fontface = "bold", size = 3.1) +
  annotate("text", x = 0.22, y = -0.22, label = "i > 0:\n0 < d < i",
           colour = colores_libro[["azul"]], fontface = "bold", size = 3.1) +
  scale_colour_manual(
    values = c(d = colores_libro[["azul"]], identidad = colores_libro[["verde"]]),
    labels = c(d = "Tasa efectiva de descuento d = i / (1 + i)",
               identidad = "Recta identidad (d = i)")
  ) +
  scale_linetype_manual(
    values = c(d = "solid", identidad = "longdash"),
    labels = c(d = "Tasa efectiva de descuento d = i / (1 + i)",
               identidad = "Recta identidad (d = i)")
  ) +
  scale_x_continuous(labels = function(x) paste0(round(x * 100), " %")) +
  scale_y_continuous(labels = function(x) paste0(round(x * 100), " %")) +
  labs(
    x = "Tasa efectiva de interés (i)",
    y = "Tasa efectiva de descuento (d)",
    subtitle = "Para i > −1, la igualdad d = i solo se cumple en el origen.",
    colour = NULL,
    linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

print(grafico)
