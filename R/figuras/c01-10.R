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
           fill = "#885A0C", alpha = 0.06) +
  annotate("rect", xmin = 0, xmax = 0.40, ymin = -Inf, ymax = Inf,
           fill = "#1F4E79", alpha = 0.05) +
  geom_hline(yintercept = 0, colour = "#43576A", linewidth = 0.5, alpha = 0.6) +
  geom_vline(xintercept = 0, colour = "#43576A", linewidth = 0.5, alpha = 0.6) +
  # Recta identidad (verde discontinuo largo)
  geom_line(aes(y = identidad, linetype = "Recta identidad (d = i)"),
            colour = "#196653", linewidth = 0.95) +
  # Curva d = i / (1 + i) (azul sólido)
  geom_line(aes(y = d, linetype = "Tasa efectiva de descuento d = i / (1 + i)"),
            colour = "#1F4E79", linewidth = 1.2) +
  annotate("point", x = 0, y = 0, colour = "#885A0C", size = 2.6) +
  annotate("text", x = -0.16, y = 0.09, label = "i < 0 (i > -1):\nd < i < 0",
           colour = "#885A0C", fontface = "bold", size = 3.1) +
  annotate("text", x = 0.22, y = -0.22, label = "i > 0:\n0 < d < i",
           colour = "#1F4E79", fontface = "bold", size = 3.1) +
  scale_linetype_manual(values = c(
    "Tasa efectiva de descuento d = i / (1 + i)" = "solid",
    "Recta identidad (d = i)" = "longdash"
  )) +
  scale_x_continuous(labels = function(x) paste0(round(x * 100), " %")) +
  scale_y_continuous(labels = function(x) paste0(round(x * 100), " %")) +
  labs(
    x = "Tasa efectiva de interés (i)",
    y = "Tasa efectiva de descuento (d)",
    subtitle = "Para i > −1, la igualdad d = i solo se cumple en el origen.",
    linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.subtitle = element_text(colour = "#43576A", size = 9.5)
  )

print(grafico)
