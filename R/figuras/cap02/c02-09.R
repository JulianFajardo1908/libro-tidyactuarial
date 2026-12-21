# C02-09-B-r01.R
# Ficha 06 · §2.9 Fecha desconocida de un pago sustituto (ancla: fecha-pago-interseccion)
# F(x) = 12 000 / 1.08^x frente a V₀ = 4 000/1.08 + 7 000/1.08^4 ≈ 8 848.91
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)
library(patchwork)

objetivo <- 4000 / 1.08 + 7000 / 1.08^4       # valor presente original ≈ 8 848.91
raiz <- log(12000 / objetivo) / log(1.08)     # solución única ≈ 3.958003 años

# Panel A: Vista general [0, 4.2] con banda sombreada [3, 4]
d_gen <- tibble(
  x = seq(0, 4.2, length.out = 421),
  valor = 12000 / 1.08^x
)

p_gen <- ggplot(d_gen, aes(x = x, y = valor)) +
  annotate("rect", xmin = 3, xmax = 4, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["oro"]], alpha = 0.09) +
  geom_hline(yintercept = objetivo, colour = colores_libro[["verde"]], linetype = "longdash", linewidth = 0.9) +
  geom_vline(xintercept = 4, colour = colores_libro[["gris"]], linetype = "dotted", linewidth = 0.8) +
  geom_line(colour = colores_libro[["azul"]], linewidth = 1.1) +
  annotate("point", x = raiz, y = objetivo, colour = colores_libro[["rojo"]], size = 2.8) +
  annotate("text", x = 0.1, y = objetivo + 320,
           label = sprintf("V₀ ≈ %.2f", objetivo),
           hjust = 0, colour = colores_libro[["verde"]], fontface = "bold", size = 3.1) +
  scale_y_continuous(labels = function(x) format(x, big.mark = " ", scientific = FALSE)) +
  labs(
    title = "A. Valor presente del pago de 12 000",
    subtitle = "Banda dorada: intervalo [3, 4] donde cambia el signo de F(x) − V₀",
    x = "Plazo x (años)",
    y = "Valor presente"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

# Panel B: Ampliación cerca del cuarto año [3.90, 4.02]
d_zoom <- tibble(
  x = seq(3.90, 4.02, length.out = 121),
  valor = 12000 / 1.08^x
)

p_zoom <- ggplot(d_zoom, aes(x = x, y = valor)) +
  annotate("rect", xmin = 3.90, xmax = 4.00, ymin = -Inf, ymax = Inf,
           fill = colores_libro[["azul"]], alpha = 0.045) +
  geom_hline(yintercept = objetivo, colour = colores_libro[["verde"]], linetype = "longdash", linewidth = 0.9) +
  geom_vline(xintercept = 4.00, colour = colores_libro[["gris"]], linetype = "dotted", linewidth = 0.8) +
  geom_line(colour = colores_libro[["azul"]], linewidth = 1.15) +
  annotate("point", x = raiz, y = objetivo, colour = colores_libro[["rojo"]], size = 3.0) +
  annotate("text", x = raiz + 0.004, y = objetivo + 10,
           label = sprintf("x ≈ %.4f años", raiz),
           hjust = 0, colour = colores_libro[["rojo"]], fontface = "bold", size = 3.2) +
  scale_y_continuous(labels = function(x) format(x, big.mark = " ", scientific = FALSE)) +
  labs(
    title = "B. Ampliación cerca del cuarto año",
    subtitle = "El cruce ocurre en 3.958003 años, estrictamente antes de t = 4",
    x = "Plazo x (años)",
    y = "Valor presente"
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

p_gen / p_zoom
