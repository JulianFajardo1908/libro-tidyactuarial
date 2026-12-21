# C01-13b-B-r01.R
# Figura §1.13: Dos paneles coordinados para fuerza de interés escalonada y acumulación continua
# Cambios de régimen en t = 2 y t = 5; intervalo destacado [1, 6]
# Estilo oficial: Estilo B (bandas suaves), paleta TidyActuarial


# Tramos de la fuerza de interés escalonada delta(t)
tramos_delta <- tibble(
  x = c(0, 2, 5),
  xend = c(2, 5, 6),
  delta = c(3.5, 4.5, 4.0)                     # en porcentaje anual
)

# Curva continua de acumulación a(t) = exp(integral_0^t delta(u) du)
t_grid <- seq(0, 6, by = 0.02)
int_delta <- ifelse(
  t_grid < 2,
  0.035 * t_grid,
  ifelse(
    t_grid < 5,
    0.035 * 2 + 0.045 * (t_grid - 2),
    0.035 * 2 + 0.045 * 3 + 0.040 * (t_grid - 5)
  )
)
datos_a <- tibble(t = t_grid, a_t = exp(int_delta))

# Panel A: Fuerza de interés escalonada
p_delta <- ggplot() +
  geom_rect(data = tramos_delta,
            aes(xmin = pmax(1, x), xmax = xend, ymin = 0, ymax = delta),
            fill = colores_libro[["verde"]], alpha = 0.10) +
  geom_vline(xintercept = c(2, 5), colour = colores_libro[["gris"]], linetype = "dotted", linewidth = 0.7) +
  geom_segment(
    data = tramos_delta,
    aes(x = x, xend = xend, y = delta, yend = delta),
    colour = colores_libro[["verde"]], linewidth = 1.2, linetype = "longdash"
  ) +
  geom_point(data = tramos_delta, aes(x = x, y = delta), colour = colores_libro[["verde"]], size = 2.5) +
  geom_point(data = tramos_delta[1:2, ], aes(x = xend, y = delta),
             colour = colores_libro[["verde"]], fill = "white", shape = 21, size = 2.5, stroke = 1.1) +
  scale_x_continuous(breaks = 0:6) +
  scale_y_continuous(limits = c(0, 5.0), labels = function(x) paste0(x, " %")) +
  labs(
    title = "A. Fuerza de interés",
    subtitle = "Área sombreada de 1 a 6 años",
    x = "Tiempo t (años)",
    y = "δ(t) (%)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.title = element_text(colour = colores_libro[["verde"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

# Panel B: Función de acumulación continua a(t)
p_acum <- ggplot(datos_a, aes(x = t, y = a_t)) +
  annotate("rect", xmin = 0, xmax = 2, ymin = -Inf, ymax = Inf, fill = colores_libro[["azul"]], alpha = 0.05) +
  annotate("rect", xmin = 2, xmax = 5, ymin = -Inf, ymax = Inf, fill = colores_libro[["verde"]], alpha = 0.05) +
  annotate("rect", xmin = 5, xmax = 6, ymin = -Inf, ymax = Inf, fill = colores_libro[["oro"]], alpha = 0.06) +
  geom_vline(xintercept = c(2, 5), colour = colores_libro[["gris"]], linetype = "dotted", linewidth = 0.7) +
  geom_line(colour = colores_libro[["azul"]], linewidth = 1.2) +
  geom_point(
    data = tibble(t = c(2, 5), a_t = c(exp(0.07), exp(0.205))),
    aes(x = t, y = a_t), colour = colores_libro[["oro"]], size = 2.6
  ) +
  scale_x_continuous(breaks = 0:6) +
  labs(
    title = "B. Función de acumulación a(t)",
    subtitle = "Cambia de pendiente en 2 y 5",
    x = "Tiempo t (años)",
    y = "a(t)"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 11),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9.5)
  )

# Dos paneles con las dependencias del libro.
grid::grid.newpage()
for (j in 1:2) {
  panel <- list(p_delta, p_acum)[[j]]
  print(panel, vp = grid::viewport(x = (j - 0.5) / 2, width = 0.5))
}
