# C01-08a-B-r01.R
# Figura §1.8: Interés simple vs. compuesto al 8 % (horizonte 30 años y zoom 0-2 años)
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


i <- 0.08                                      # tasa anual del 8 %

# Panel A: Horizonte largo (0 a 30 años)
datos_30 <- tibble(
  t = seq(0, 30, by = 0.25),
  Compuesto = (1 + i)^t,
  Simple = 1 + i * t
) |>
  pivot_longer(-t, names_to = "Ley", values_to = "a_t")

p_largo <- ggplot(datos_30, aes(x = t, y = a_t, colour = Ley, linetype = Ley)) +
  annotate("rect", xmin = 0, xmax = 2, ymin = -Inf, ymax = Inf, fill = colores_libro[["oro"]], alpha = 0.09) +
  geom_line(linewidth = 1.1) +
  scale_colour_manual(values = c("Compuesto" = colores_libro[["azul"]], "Simple" = colores_libro[["verde"]])) +
  scale_linetype_manual(values = c("Compuesto" = "solid", "Simple" = "longdash")) +
  labs(
    title = "A. Horizonte de 30 años (8 %)",
    subtitle = "La banda indica los dos primeros años",
    x = "Tiempo t (años)",
    y = "Factor de acumulación a(t)",
    colour = NULL, linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

# Panel B: Ampliación primeros 2 años (0 a 2 años)
datos_2 <- tibble(
  t = seq(0, 2, by = 0.02),
  Compuesto = (1 + i)^t,
  Simple = 1 + i * t
) |>
  pivot_longer(-t, names_to = "Ley", values_to = "a_t")

p_zoom <- ggplot(datos_2, aes(x = t, y = a_t, colour = Ley, linetype = Ley)) +
  annotate("rect", xmin = 0, xmax = 1, ymin = -Inf, ymax = Inf, fill = colores_libro[["verde"]], alpha = 0.06) +
  annotate("rect", xmin = 1, xmax = 2, ymin = -Inf, ymax = Inf, fill = colores_libro[["azul"]], alpha = 0.06) +
  geom_vline(xintercept = 1, colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.8) +
  geom_line(linewidth = 1.1) +
  geom_point(data = tibble(t = c(0, 1), a_t = c(1, 1.08)), inherit.aes = FALSE,
             aes(x = t, y = a_t), colour = colores_libro[["oro"]], size = 2.6) +
  annotate("text", x = 0.5, y = 1.16, label = "0 < t < 1:\nSimple mayor",
           colour = colores_libro[["verde"]], fontface = "bold", size = 2.9) +
  annotate("text", x = 1.5, y = 1.02, label = "t > 1:\nCompuesto mayor",
           colour = colores_libro[["azul"]], fontface = "bold", size = 2.9) +
  scale_colour_manual(values = c("Compuesto" = colores_libro[["azul"]], "Simple" = colores_libro[["verde"]])) +
  scale_linetype_manual(values = c("Compuesto" = "solid", "Simple" = "longdash")) +
  labs(
    title = "B. Ampliación: primeros 2 años",
    subtitle = "Coinciden en t = 0 y t = 1",
    x = "Tiempo t (años)",
    y = "Factor de acumulación a(t)",
    colour = NULL, linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

# Dos paneles con las dependencias del libro.
grid::grid.newpage()
for (j in 1:2) {
  panel <- list(p_largo, p_zoom)[[j]]
  print(panel, vp = grid::viewport(x = (j - 0.5) / 2, width = 0.5))
}
