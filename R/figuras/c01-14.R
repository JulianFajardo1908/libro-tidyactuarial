# C01-14-B-r01.R
# Figura §1.14: Comparación de tasas efectivas anuales y diferencias monetarias frente a Fondo Alpha
# Capital inicial: USD 25 000 | Horizonte: 6 años
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


# Usar las cotizaciones ya valoradas en el ejemplo, sin redondeos intermedios.
datos_inv <- resultados_integrador |>
  transmute(
    alternativa = factor(alternativa, levels = rev(alternativa)),
    tasa_ea = 100 * tasa_efectiva,
    dif_alpha = valor_futuro - valor_futuro[alternativa == "Fondo Alpha"],
    destacada = ifelse(alternativa == "Fondo Alpha", "Mejor", "Otra")
  )
stopifnot(round(datos_inv$dif_alpha[datos_inv$alternativa == "Banco Capital"], 2) == -32.76)

# Panel A: Tasas efectivas anuales equivalentes
p_tasas <- ggplot(datos_inv, aes(x = tasa_ea, y = alternativa, colour = destacada)) +
  geom_point(size = 3, show.legend = FALSE) +
  geom_text(aes(label = sprintf("%.4f %%", tasa_ea)),
            hjust = -0.16, size = 2.8, fontface = "bold", colour = colores_libro[["gris"]]) +
  scale_colour_manual(values = c("Mejor" = colores_libro[["verde"]], "Otra" = colores_libro[["azul"]])) +
  coord_cartesian(xlim = c(6.10, 6.35)) +
  labs(
    title = "A. Tasa efectiva anual",
    subtitle = "Cuatro ofertas comparables",
    x = "Tasa E.A. (%)",
    y = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.y = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

# Panel B: Diferencia monetaria frente a Fondo Alpha (en t = 6 años)
p_dif <- ggplot(datos_inv, aes(x = dif_alpha, y = alternativa, colour = destacada)) +
  geom_vline(xintercept = 0, colour = colores_libro[["verde"]], linetype = "dotted", linewidth = 0.9) +
  geom_segment(aes(x = 0, xend = dif_alpha, y = alternativa, yend = alternativa),
               linewidth = 1.4, show.legend = FALSE) +
  geom_point(size = 2.8, show.legend = FALSE) +
  geom_text(
    aes(label = ifelse(dif_alpha == 0, "Referencia", sprintf("USD %.2f", dif_alpha))),
    hjust = 1.12, show.legend = FALSE, size = 3.0, fontface = "bold"
  ) +
  scale_colour_manual(values = c("Mejor" = colores_libro[["verde"]], "Otra" = colores_libro[["oro"]])) +
  coord_cartesian(xlim = c(-425, 20)) +
  labs(
    title = "B. Brecha frente al Fondo Alpha",
    subtitle = "Al cabo de seis años",
    x = "Diferencia (USD)",
    y = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.y = element_blank(),
    axis.text.y = element_blank(),
    plot.title = element_text(colour = colores_libro[["oro"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

# Dos paneles con las dependencias del libro.
grid::grid.newpage()
for (j in 1:2) {
  panel <- list(p_tasas, p_dif)[[j]]
  print(panel, vp = grid::viewport(x = (j - 0.5) / 2, width = 0.5))
}
