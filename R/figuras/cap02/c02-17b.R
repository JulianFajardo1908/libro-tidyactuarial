# C02-17b-B-r01.R
# Ficha 22 · §2.17 Aproximaciones de Taylor y errores con signo (ancla: tangente-y-error-taylor)
# V(i) = 1000/(1+i)^2 + 2500/(1+i)^5 | Punto de expansión: i_0 = 5 % | Evaluación hasta 6 %
# Errores en 6 %: primer orden = -2.8507, segundo orden = +0.0612
# Estilo oficial: Estilo B (bandas suaves), paleta Capítulo 2

library(ggplot2)
library(tibble)
library(tidyr)
library(patchwork)

V_f   <- function(i)  1000 / (1 + i)^2 + 2500 / (1 + i)^5
dV_f  <- function(i) -2000 / (1 + i)^3 - 12500 / (1 + i)^6
d2V_f <- function(i)  6000 / (1 + i)^4 + 75000 / (1 + i)^7

i0 <- 0.05
h  <- 0.01

# Panel A: V(i) y recta tangente en i = 5 %
d_top <- tibble(
  i = seq(0.03, 0.08, length.out = 301),
  `Valor directo V(i)` = V_f(i),
  `Tangente en 5 %` = V_f(i0) + dV_f(i0) * (i - i0)
) |>
  pivot_longer(-i, names_to = "Serie", values_to = "valor")

p_top <- ggplot(d_top, aes(x = i * 100, y = valor, colour = Serie, linetype = Serie)) +
  annotate("rect", xmin = 5, xmax = 6, ymin = -Inf, ymax = Inf, fill = colores_libro[["oro"]], alpha = 0.09) +
  geom_line(linewidth = 1.15) +
  annotate("point", x = 5, y = V_f(i0), colour = colores_libro[["azul"]], size = 3.0) +
  scale_colour_manual(values = c("Valor directo V(i)" = colores_libro[["azul"]], "Tangente en 5 %" = colores_libro[["rojo"]])) +
  scale_linetype_manual(values = c("Valor directo V(i)" = "solid", "Tangente en 5 %" = "longdash")) +
  scale_y_continuous(labels = function(x) format(x, big.mark = " ", scientific = FALSE)) +
  labs(
    title = "A. Valor presente y tangente en el 5 %",
    subtitle = "Banda dorada [5 %, 6 %]: zona ampliada para los errores con signo en el panel B",
    x = "Tasa efectiva anual (%)",
    y = "Valor presente",
    colour = NULL, linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "top",
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

# Panel B: Errores con signo (aproximación - valor directo) de 5 % a 6 %
d_err <- tibble(
  i = seq(i0, i0 + h, length.out = 201),
  `Primer orden` = (V_f(i0) + dV_f(i0) * (i - i0)) - V_f(i),
  `Segundo orden` = (V_f(i0) + dV_f(i0) * (i - i0) + 0.5 * d2V_f(i0) * (i - i0)^2) - V_f(i)
) |>
  pivot_longer(-i, names_to = "Orden", values_to = "error")

err1_6 <- (V_f(i0) + dV_f(i0) * h) - V_f(i0 + h)                      # -2.8507
err2_6 <- (V_f(i0) + dV_f(i0) * h + 0.5 * d2V_f(i0) * h^2) - V_f(i0 + h) # +0.0612

p_err <- ggplot(d_err, aes(x = i * 100, y = error, colour = Orden, linetype = Orden)) +
  annotate("rect", xmin = 5, xmax = 6, ymin = -Inf, ymax = 0, fill = colores_libro[["rojo"]], alpha = 0.04) +
  annotate("rect", xmin = 5, xmax = 6, ymin = 0, ymax = Inf, fill = colores_libro[["verde"]], alpha = 0.04) +
  geom_hline(yintercept = 0, colour = colores_libro[["gris"]], linetype = "dotted", linewidth = 0.8) +
  geom_line(linewidth = 1.2) +
  annotate("point", x = 6, y = err1_6, shape = 21, fill = "white", colour = colores_libro[["rojo"]], size = 3.0, stroke = 1.3) +
  annotate("point", x = 6, y = err2_6, shape = 16, colour = colores_libro[["azul"]], size = 3.0) +
  annotate("text", x = 6.02, y = err1_6, label = sprintf("%+.4f", err1_6),
           hjust = 0, colour = colores_libro[["rojo"]], fontface = "bold", size = 3.1) +
  annotate("text", x = 6.02, y = err2_6 + 0.14, label = sprintf("%+.4f", err2_6),
           hjust = 0, colour = colores_libro[["azul"]], fontface = "bold", size = 3.1) +
  scale_colour_manual(values = c("Primer orden" = colores_libro[["rojo"]], "Segundo orden" = colores_libro[["azul"]])) +
  scale_linetype_manual(values = c("Primer orden" = "longdash", "Segundo orden" = "solid")) +
  coord_cartesian(xlim = c(5.0, 6.20), ylim = c(-3.2, 0.55)) +
  labs(
    title = "B. Error con signo (aproximación menos valor directo)",
    subtitle = "En el 6 %, el primer orden subestima en 2.8507 y el segundo sobrestima en 0.0612",
    x = "Tasa efectiva anual (%)",
    y = "Error con signo",
    colour = NULL, linetype = NULL
  ) +
  theme_minimal(base_family = "sans", base_size = 10.5) +
  theme(
    panel.grid.minor = element_blank(),
    legend.position = "bottom",
    plot.title = element_text(colour = colores_libro[["azul"]], face = "bold", size = 10.5),
    plot.subtitle = element_text(colour = colores_libro[["gris"]], size = 9)
  )

p_top / p_err
