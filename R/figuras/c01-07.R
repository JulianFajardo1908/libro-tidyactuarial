# C01-07-B-r01.R
# Figura §1.7: Interés simple (10 % anual, C = COP 10 000 000)
# Dos paneles coordinados: capital acumulado A(n) y tasa efectiva anual i_n
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


C <- 10000000                                      # capital inicial (COP)
i <- 0.10                                      # tasa simple anual (10 %)
anios <- 1:10                                  # horizonte de 10 años

datos_simple <- tibble(
  n = anios,
  capital = C * (1 + i * n),                   # crecimiento lineal A(n) = C(1 + in)
  tasa_efectiva = i / (1 + i * (n - 1))        # i_n = i / [1 + i(n - 1)]
)

bandas <- tibble(xmin = c(1, 5, 9), xmax = c(3, 7, 10))

# Panel A: Capital acumulado (millones de COP)
p_capital <- ggplot(datos_simple, aes(x = n, y = capital / 1e6)) +
  geom_rect(
    data = bandas, inherit.aes = FALSE,
    aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf),
    fill = colores_libro[["azul"]], alpha = 0.05
  ) +
  geom_line(colour = colores_libro[["azul"]], linewidth = 1.1) +
  geom_point(colour = colores_libro[["azul"]], size = 2.5) +
  scale_x_continuous(breaks = seq(1, 10, by = 1)) +
  scale_y_continuous(labels = function(x) format(x, big.mark = " ", scientific = FALSE)) +
  labs(
    title = "A. Capital acumulado A(n)",
    subtitle = "Un millón de pesos más cada año",
    x = "Año (n)",
    y = "Millones de COP"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

# Panel B: Tasa efectiva del año n (porcentaje decreciente)
p_tasa <- ggplot(datos_simple, aes(x = n, y = tasa_efectiva * 100)) +
  geom_rect(
    data = bandas, inherit.aes = FALSE,
    aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf),
    fill = colores_libro[["verde"]], alpha = 0.05
  ) +
  geom_hline(yintercept = i * 100, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.8) +
  geom_line(colour = colores_libro[["verde"]], linewidth = 1.1, linetype = "longdash") +
  geom_point(colour = colores_libro[["verde"]], size = 2.5) +
  annotate(
    "text", x = 9.8, y = 10.25, label = "Tasa simple del 10 %",
    hjust = 1, colour = colores_libro[["oro"]], fontface = "bold", size = 3
  ) +
  scale_x_continuous(breaks = seq(1, 10, by = 1)) +
  scale_y_continuous(limits = c(4.5, 11.0), labels = function(x) paste0(x, " %")) +
  labs(
    title = "B. Tasa efectiva del año",
    subtitle = "El saldo crece y el interés es fijo",
    x = "Año (n)",
    y = "Tasa efectiva anual (%)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.title = element_text(colour = colores_libro[["verde"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

# Dos paneles con las dependencias del libro.
grid::grid.newpage()
for (j in 1:2) {
  panel <- list(p_capital, p_tasa)[[j]]
  print(panel, vp = grid::viewport(x = (j - 0.5) / 2, width = 0.5))
}
