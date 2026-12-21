# C01-12a-B-r01.R
# Figura §1.12: Convergencia de i^(m) y d^(m) hacia delta = ln(1.08) (i = 8 % E.A.)
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


i <- 0.08                                      # tasa efectiva anual del 8 %
delta <- log(1 + i)                            # fuerza de interés constante ≈ 0.076961
m_vals <- c(1, 2, 4, 12, 52, 365)              # frecuencias de conversión

datos_conv <- tibble(
  m = m_vals,
  `i^(m) (nominal interés)` = m * ((1 + i)^(1 / m) - 1) * 100,
  `d^(m) (nominal descuento)` = m * (1 - (1 + i)^(-1 / m)) * 100
) |>
  pivot_longer(-m, names_to = "Serie", values_to = "tasa")

grafico <- ggplot(datos_conv, aes(x = m, y = tasa, colour = Serie, linetype = Serie)) +
  # Bandas suaves Estilo B separando la zona superior (> delta) y la inferior (< delta)
  annotate("rect", xmin = 1, xmax = 365, ymin = delta * 100, ymax = 8.15,
           fill = colores_libro[["azul"]], alpha = 0.05) +
  annotate("rect", xmin = 1, xmax = 365, ymin = 7.30, ymax = delta * 100,
           fill = colores_libro[["verde"]], alpha = 0.05) +
  geom_hline(yintercept = delta * 100, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.9) +
  geom_line(linewidth = 1.1) +
  geom_point(size = 2.6) +
  annotate("text", x = 365, y = delta * 100 + 0.055,
           label = sprintf("δ = ln(1.08) ≈ %.4f %%", delta * 100),
           hjust = 1, colour = colores_libro[["oro"]], fontface = "bold", size = 3.1) +
  scale_x_log10(breaks = m_vals, labels = as.character(m_vals)) +
  scale_colour_manual(values = c(
    "i^(m) (nominal interés)" = colores_libro[["azul"]],
    "d^(m) (nominal descuento)" = colores_libro[["verde"]]
  )) +
  scale_linetype_manual(values = c(
    "i^(m) (nominal interés)" = "solid",
    "d^(m) (nominal descuento)" = "longdash"
  )) +
  labs(
    x = "Frecuencia de conversión m (escala logarítmica)",
    y = "Tasa anual (%)",
    subtitle = "Para i = 8 % E.A. y m > 1, d < d^(m) < δ < i^(m) < i",
    colour = NULL, linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

print(grafico)
