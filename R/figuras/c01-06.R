# C01-06-B-r01.R
# Figura §1.6: Función de acumulación escalonada vs. continua (i = 10 % E.A.)
# Estilo oficial: Estilo B (bandas suaves anuales), paleta TidyActuarial


i <- 0.10                                      # tasa efectiva anual del 10 %
t_eval <- 2.5                                  # instante intermedio de contraste

# Malla continua para a(t) = 1.10^t
curva_continua <- tibble(
  t = seq(0, 4, by = 0.01),
  a_t = (1 + i)^t
)

# Segmentos horizontales para la función escalonada a(t) = 1.10^floor(t)
tramos_escalonada <- tibble(
  x = 0:3,
  xend = 1:4,
  y = (1 + i)^(0:3)
)

# Puntos cerrados (continuidad por la derecha) y abiertos (extremo izquierdo del salto)
puntos_cerrados <- tibble(
  t = 0:4,
  a_t = (1 + i)^(0:4)
)

puntos_abiertos <- tibble(
  t = 1:4,
  a_t = (1 + i)^(0:3)
)

# Bandas suaves alternadas por año (Estilo B)
bandas_anuales <- tibble(
  xmin = c(0, 2),
  xmax = c(1, 3)
)

# Valores exactos en t = 2.5
val_esc_25 <- (1 + i)^floor(t_eval)            # 1.10^2 = 1.2100
val_con_25 <- (1 + i)^t_eval                   # 1.10^2.5 ≈ 1.2691

grafico <- ggplot() +
  # Bandas suaves verticales por año (Estilo B)
  geom_rect(
    data = bandas_anuales,
    aes(xmin = xmin, xmax = xmax, ymin = -Inf, ymax = Inf),
    fill = colores_libro[["gris"]], alpha = 0.05
  ) +
  # Guía vertical en t = 2.5
  geom_vline(
    xintercept = t_eval,
    colour = colores_libro[["oro"]], linetype = "dotted", linewidth = 0.7
  ) +
  # Curva continua 1.10^t (azul sólido)
  geom_line(
    data = curva_continua,
    aes(x = t, y = a_t),
    colour = colores_libro[["azul"]], linewidth = 1.1
  ) +
  # Función escalonada 1.10^floor(t) (verde discontinuo largo)
  geom_segment(
    data = tramos_escalonada,
    aes(x = x, xend = xend, y = y, yend = y),
    colour = colores_libro[["verde"]], linewidth = 1.05, linetype = "longdash"
  ) +
  # Extremos cerrados (relleno verde) y abiertos (blanco con borde verde)
  geom_point(
    data = puntos_cerrados,
    aes(x = t, y = a_t),
    colour = colores_libro[["verde"]], fill = colores_libro[["verde"]], shape = 21, size = 2.6
  ) +
  geom_point(
    data = puntos_abiertos,
    aes(x = t, y = a_t),
    colour = colores_libro[["verde"]], fill = "white", shape = 21, size = 2.6, stroke = 1.1
  ) +
  # Puntos destacados en t = 2.5
  geom_point(
    aes(x = c(t_eval, t_eval), y = c(val_esc_25, val_con_25)),
    colour = colores_libro[["oro"]], size = 2.8
  ) +
  # Etiquetas directas en t = 2.5
  annotate(
    "text", x = t_eval - 0.08, y = val_con_25 + 0.045,
    label = sprintf("Continua ≈ %.4f", val_con_25),
    hjust = 1, colour = colores_libro[["azul"]], fontface = "bold", size = 3.2
  ) +
  annotate(
    "text", x = t_eval + 0.08, y = val_esc_25 - 0.04,
    label = sprintf("Escalonada = %.4f", val_esc_25),
    hjust = 0, colour = colores_libro[["verde"]], fontface = "bold", size = 3.2
  ) +
  scale_x_continuous(breaks = c(0, 1, 2, 2.5, 3, 4), labels = c("0", "1", "2", "2.5", "3", "4")) +
  scale_y_continuous(limits = c(0.95, 1.52), breaks = seq(1.0, 1.5, by = 0.1)) +
  labs(
    x = "Tiempo t (años)",
    y = "Función de acumulación a(t)",
    subtitle = "Acreditación anual y acumulación continua al 10 % E.A."
  ) +
  theme_minimal(base_family = "sans", base_size = 11) +
  theme(
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_blank(),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 10)
  )

print(grafico)
