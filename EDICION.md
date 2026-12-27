# Edición completa 3.0

**Matemática actuarial con R y tidyactuarial · Julián Mauricio Fajardo**

El libro conserva sus archivos originales. Git guarda el historial y el borrador de revisión reúne las decisiones. Esta edición del manuscrito es independiente de la versión del paquete de R.

## Cómo se aprueba

Cada propuesta identifica capítulo, sección, cambio y evidencia. Julián puede aprobar por sección y por criterio, pedir ajustes o dejar un punto abierto. Cada decisión se registra aquí con fecha, alcance y referencia a la revisión. Un cambio posterior que afecte lo aprobado reabre el criterio correspondiente. La aprobación de una muestra no se extiende al capítulo ni autoriza integrar o publicar el libro.

## Criterios de lectura

- **Lectura.** Comprobar que el lector identifica el problema, anticipa el resultado y puede explicar la respuesta sin consultar el código.
- **Estilo.** Mantener la voz del autor, jerarquía de subtítulos, símbolos y convenciones. Conservar diferencias justificadas entre temas.
- **Redacción.** Revisar referentes, transiciones y precisión terminológica. Evitar repeticiones y preguntas sin propósito.
- **Matemáticas.** Declarar hipótesis, unidades, signos y dominio. Justificar cada transformación, contrastar el resultado por una segunda vía y revisar casos límite.
- **R.** Mostrar las operaciones que enseñan el método. Ocultar el formato y las pruebas internas. Ejecutar con la versión documentada del paquete y comparar antes de redondear.
- **Composición.** Revisar web a 360, 768 y 1280 px y PDF a tamaño real cuando corresponda. Comprobar márgenes, fórmulas, tablas, gráficos, texto alternativo y legibilidad en escala de grises.

## Voz del autor y continuidad de Paola

**Criterio del autor.** Paola es la protagonista de la obra. Su historia debe avanzar con las decisiones que toma. Para revisar una escena, identificar qué sabe al entrar, qué debe decidir y qué podrá hacer después. Cuando el desarrollo formal se entiende por sí solo, dejarlo respirar.

**Voz del autor · Edición de intervención mínima.** Conservar la narración del manuscrito, el registro universitario y la continuidad de Paola. Ajustar solo cuando se pueda identificar una mejora de claridad, precisión o lectura. Evitar añadir escenas para ilustrar un rasgo personal. Mantener los materiales de referencia fuera del repositorio.

En la muestra escrita, el autor dirige la atención a un detalle de la gráfica, explica por qué escoge un procedimiento y recupera situaciones conocidas para formular otra pregunta matemática. Aplicar estos recursos donde aporten algo. Evitar repetir fórmulas de tratamiento al lector de manera mecánica.

**Prueba de lectura pendiente.** Capítulo 2, sustitución de obligaciones. Tras el diagrama, señalar la posición de los dos pagos respecto de la fecha focal antes de justificar la acumulación y el descuento. Conservar la escena inicial y el desenlace. Evaluar este ajuste antes de extenderlo.

**Datos establecidos en el capítulo 1.** Paola tiene 40 años, vive en Bogotá, es contadora, trabaja en el área actuarial de una aseguradora, cursa un posgrado en actuaría y prepara el examen FM de la SOA. Aprovechar su formación contable al interpretar los resultados. Consultar al autor antes de añadir hechos biográficos.

| Capítulos | Hilo existente | Qué verificar al editar |
|---|---|---|
| 1 y 2 | De mover un capital a renegociar dos pagos. | Abrir con la decisión de Paola y volver al mismo dilema al comprobar la equivalencia. |
| 3 a 5 | El crédito del carro, las cuotas y los pagos que varían con el tiempo. | Recuperar en el 5 la oferta que escogió en el ejercicio del 3. Recordar los datos esenciales para quien no resolvió el ejercicio. |
| 6 a 8 | Bonos, comité de inversiones y obligaciones del seguro educativo. | Distinguir valorar la cartera de decidir si protege los compromisos de la compañía. |
| 9 y 12 | Dos solicitudes de renta vitalicia. | Mantener edades y supuestos. Anunciar en el 9 qué pregunta sobre la mesada espera hasta el 12. |
| 10 a 13 | Del seguimiento de perros asegurados al precio del amparo. | Distinguir los datos observados, la estimación de supervivencia, el valor del beneficio y la prima. |
| 11 a 14 | Seguro temporal del cliente de 40 años. | Conservar capital, plazo y periodicidad. Al volver al año 5, precisar si la prima de ese instante ya se pagó. |

### Lectura de enlace entre los capítulos 1 y 2 · Pendiente de aprobación

El cierre del capítulo 1 plantea el problema. Al abrir el 2, Paola anota 2 000 y se detiene a considerar al acreedor. Al cerrar el ejemplo vuelve a la hoja con 1 980.08 y explica la diferencia. Revisar si este gesto y la pregunta al lector suenan naturales. Es una escena didáctica propuesta para el libro.

**Revisión matemática independiente.** En la anticipación del capítulo 1, la renta unitaria y el valor de las primas se distinguen por el factor P. Para un capital unitario pagadero al cierre del año de fallecimiento y primas anuales anticipadas mientras viva el asegurado, el principio de equivalencia de primas netas da P × äₓ = Aₓ. Pendiente de aprobación independiente de la narrativa.

## Seguimiento del manuscrito

La primera inspección de estructura no equivale a una revisión de contenido. Ningún capítulo cuenta aún con aprobación integral. Las aprobaciones parciales se detallan al final.

| Capítulo | Estado editorial | Aprobación |
|---|---|---|
| [1. Tasas de interés y valor del dinero](01-tasas-interes.qmd) | Primera lectura de §§1.1–1.19 aprobada · 20 ejercicios | Pendiente de revisión de la composición y cierre final |
| [2. Ecuaciones de valor](02-ecuaciones-valor.qmd) | §§2.1–2.22 aprobadas en primera ronda · 3 problemas tipo FM y 22 ejercicios | Pendientes ejecución, composición y cierre |
| [3. Anualidades ciertas de nivel](03-anualidades-ciertas.qmd) | Por revisar | Pendiente |
| [4. Anualidades ciertas variables y continuas](04-anualidades-variables-continuas.qmd) | Por revisar | Pendiente |
| [5. Amortización de préstamos](05-amortizacion-prestamos.qmd) | Por revisar | Pendiente |
| [6. Bonos](06-bonos.qmd) | Por revisar | Pendiente |
| [7. Duración, convexidad e inmunización](07-duracion-convexidad-inmunizacion.qmd) | Por revisar | Pendiente |
| [8. Estructura temporal de tasas, curvas spot y tasas forward](08-curvas-spot-forward.qmd) | Por revisar | Pendiente |
| [9. Sobrevida, tablas de vida y modelos de mortalidad](09-supervivencia-tablas-vida.qmd) | Por revisar | Pendiente |
| [10. Kaplan–Meier, censura y tablas de vida empíricas](10-kaplan-meier.qmd) | Por revisar | Pendiente |
| [11. Seguros de vida](11-seguros-vida.qmd) | Por revisar | Pendiente |
| [12. Anualidades contingentes de vida](12-anualidades-contingentes-vida.qmd) | Por revisar | Pendiente |
| [13. Primas de seguros de vida](13-primas-seguros-vida.qmd) | Por revisar | Pendiente |
| [14. Reservas de seguros de vida](14-reservas-seguros-vida.qmd) | Por revisar | Pendiente |

## Primera lectura · Capítulo 2 · Base 13d53a9 y enlace narrativo

**Alcance.** Definición de ecuación de valor, ejemplo de sustitución de obligaciones y guía de cinco preguntas. El resto del capítulo queda pendiente.

| Criterio | Evidencia para la decisión | Decisión de Julián |
|---|---|---|
| Lectura | Separar los dos contratos y plantear si 2 000 es justo. | Pendiente |
| Estilo | Usar una igualdad breve y preguntas numeradas en lugar de dos recuadros extensos. | Pendiente |
| Redacción | Explicar el efecto opuesto de anticipar y aplazar con los importes de Paola. | Pendiente |
| Matemáticas | Tasa efectiva anual constante, pagos ciertos y fecha focal en el año 2. Verificación abajo. | Pendiente |
| R | Dejar visibles los traslados, ocultar dibujo y verificaciones. Comprobar ejecución en la compilación. | Pendiente |
| Composición | Verificar el nuevo diagrama y la tabla en las dos ediciones compiladas. | Pendiente |

### Verificación independiente

Con factor anual 53/50, la igualdad en el año 2 da X = 848 + 60000/53 = 104944/53. Al descontar al año 0, ambos calendarios valen 262360000/148877. Se muestran 1 980.08 y 1 762.26. A tasa cero el pago es 2 000. La diferencia con 2 000 depende de los importes y de la tasa, no solo de que haya pagos a ambos lados de la fecha focal.

La tabla compara el cálculo algebraico y el paquete por separado en las dos fechas. Las pruebas usan tolerancia absoluta de 0.00000001 antes de redondear. La [compilación previa al enlace narrativo](https://github.com/JulianFajardo1908/libro-tidyactuarial/actions/runs/50108167866) pasó en HTML y PDF. Verificar la nueva compilación y revisar visualmente ambas salidas.

## Decisiones del autor

### 17 de diciembre de 2026 · Capítulo 1 · §1.1 aprobada íntegramente

Julián Mauricio Fajardo aprobó la propuesta completa de «Propósito del capítulo» en la revisión por secciones del [PR #9](https://github.com/JulianFajardo1908/libro-tidyactuarial/pull/9), sobre la [versión c4fc92a](https://github.com/JulianFajardo1908/libro-tidyactuarial/blob/c4fc92a55e71e0b53f07010d880db7613a71ec0c/01-tasas-interes.qmd#L19).

- 1.1-A. Abrir con las dos cotizaciones del primer ejercicio analítico.
- 1.1-B. Presentar la función de acumulación como eje del capítulo.
- 1.1-C. Plantear primero el problema matemático y después usar R y `tidyactuarial` para calcular y verificar.
- 1.1-D. Presentar a Paola a sus 40 años y explicar su motivación académica.
- 1.1-E. Retomar la pregunta en la síntesis (§1.18). La tasa efectiva de la segunda opción es (1 + 0.10/12)^12 − 1 ≈ 10.4713 %, superior al 10.40 % de la primera. Se aprobó el retorno a la pregunta. La redacción de la síntesis se revisará en su turno.
- 1.1-F. Mantener una apertura sobria, sin recuadros, código ni ilustraciones adicionales.

### 17 de diciembre de 2026 · Capítulo 1 · §1.2 aprobada íntegramente

Julián Mauricio Fajardo aprobó la propuesta B de «Perspectiva histórica» (páginas 3 y 4 de la muestra), sobre la [versión b90d124](https://github.com/JulianFajardo1908/libro-tidyactuarial/blob/b90d1248b3b795cfafe7f21c1f910c2a00538299/01-tasas-interes.qmd) del [PR #9](https://github.com/JulianFajardo1908/libro-tidyactuarial/pull/9).

- 1.2-A a C. Redacción histórica, contrato de 3 000 dracmas y comparación de los intereses por viaje. Los cocientes 225/1 000 y 300/1 000 dan 22.5 % y 30 %. La duración es necesaria para anualizarlos.
- 1.2-D y E. Contexto de Éxodo 22:25 y Deuteronomio 23:19-20 y notas bibliográficas de la muestra B.
- 1.2-F y G. Cronología sin escala temporal y recreación artística del mercante griego. Código gráfico oculto. En pantallas estrechas se dispone la cronología en vertical.

### 17 de diciembre de 2026 · Capítulo 1 · §1.3 aprobada íntegramente

Julián Mauricio Fajardo aprobó los seis puntos de «Notación y convenciones» en el [PR #9](https://github.com/JulianFajardo1908/libro-tidyactuarial/pull/9), sobre la [versión d4140ae](https://github.com/JulianFajardo1908/libro-tidyactuarial/blob/d4140ae292dbb773d693feec3dfc524e108ce61d/01-tasas-interes.qmd#L143).

- 1.3-A y B. Introducción y cuatro grupos temáticos sin numeración adicional.
- 1.3-C y D. Incorporar δ(t), d_b, s y n. Conservar j_m para la tasa efectiva del subperiodo e i^(m) para la nominal anual. La correspondencia con la salida del paquete se explica junto a la función.
- 1.3-E. Conservar la pregunta sobre el 12 % para una inversión de COP 10 000 000 y el recuadro de compatibilidad entre tasa y tiempo.
- 1.3-F. Tabla única de dos columnas con símbolos centrados, significados a la izquierda y separadores azules. Mantenerla en una página del tomo impreso.

### 17 de diciembre de 2026 · Capítulo 1 · §1.4 aprobada

Julián Mauricio Fajardo aprobó los cinco puntos de «Pagos ciertos y valor del dinero en el tiempo» en el [PR #9](https://github.com/JulianFajardo1908/libro-tidyactuarial/pull/9), sobre la [versión 81ae2a3](https://github.com/JulianFajardo1908/libro-tidyactuarial/blob/81ae2a3f672cfccc3a79a36b88288fce5185638f/01-tasas-interes.qmd#L250).

- 1.4-A y B. Definición de pago cierto y elección de Paola entre dos fechas para una única bonificación de USD 1 000.
- 1.4-C y E. Condicionar la comparación a la ley financiera. A tasa cero ambos pagos son equivalentes. El recuadro final recoge los importes, las fechas y la ley de valoración.
- 1.4-D. Línea de tiempo de cinco años en azul, verde y dorado. La valoración de A en el año 5 se distingue de las dos ofertas. El autor aprobó incorporar la ilustración. Queda pendiente su valoración visual y decidir si se adopta el diseño en otros capítulos.

### 18 de diciembre de 2026 · Capítulo 1 · Primera ronda completa

Julián Mauricio Fajardo aprobó las propuestas de las §§1.5–1.19 por secciones y solicitó consolidarlas en la rama de edición del [PR #9](https://github.com/JulianFajardo1908/libro-tidyactuarial/pull/9), sobre a16ea63. Las aprobaciones anteriores de §§1.1–1.4 se mantienen. El autor conserva la aprobación académica y visual de la composición definitiva.

| Sección y puntos aprobados | Decisiones |
|---|---|
| 1.5 A–E | Bonificación, interés y rendimiento sobre bases distintas, relación general del intervalo. |
| 1.6 A–G | Proporcionalidad, saltos, tasas negativas, rendimiento nulo, consistencia temporal y reinversión. Tabla de tasas negativas opcional. |
| 1.7 A–I | Dominio del interés simple, tasas por año, conteo de días, DTF, IBR y prorrateo de cupones. |
| 1.8 A–I | Inducción, extensión a tiempos reales, convexidad, capitalización, saldos y comentarios laterales en R. |
| 1.9 A–I | Reciprocidad, bonos y supervivencia, descuento con tasas negativas, funciones del paquete. |
| 1.10 A–G | Descuento efectivo y bancario, restricciones, TCO y letras estadounidenses. |
| 1.11 A–I | Horizonte común, equivalencias, Colombia, Fisher, UVR y primera estandarización. |
| 1.12 A–I | Límites, orden, fuerza instantánea, mortalidad y notación del paquete. |
| 1.13 A–J | Regularidad, fuerza media, integración por intervalos, medidas de rendimiento y raíz numérica. |
| 1.14 A–H | Maestría como aspiración, comparación por entidad, comisión de equilibrio y decisión de Paola. |
| 1.15 A–H | Doce errores, redondeo, modelación y comprobación profesional. |
| 1.16 A–H | Tres regímenes, saldos intermedios, suficiencia y tasa requerida. |
| 1.17 A–H | Cuatro bloques, veinte ejercicios, respuestas seleccionadas y autorización para desarrollar el solucionario. |
| 1.18 A–G y 1.19 A–B | Referencia matemática y computacional, prima neta, reflexión y transición a las ecuaciones de valor. |

**Criterios permanentes.** Consolidar en GitHub al terminar cada capítulo. Conservar los comentarios docentes a la derecha en R, alineados cuando sea posible. Ocultar código de composición, gráficos auxiliares y tablas de auditoría en PDF y HTML. Mantener reproducibles los cálculos. La meta inicial de vivienda de COP 60 millones es parte de los COP 120 millones del capítulo 2.

**Pendientes de producción.** Gemini y Nano Banana 3 se encargan de la propuesta gráfica. Revisar las muestras de la línea de tiempo de §1.16 y del pago sustituto de §2.8, mapas conceptuales, iconos de dificultad, doble página de referencia y adaptación móvil. Las gráficas incorporadas son pruebas reproducibles para revisión del autor. Falta completar el solucionario independiente, revisar las salidas HTML y PDF y resolver las observaciones de maquetación. El primer lanzamiento previsto reúne capítulos 1 y 2. No se ha autorizado fusión ni publicación.

**Siguiente lectura.** Capítulo 2, «Ecuaciones de valor». Conservar el dilema de Paola y su resolución en la fecha focal.

### 19 de diciembre de 2026 · §2.1-A · Propuesta pendiente

Base 90f186f, PR #9. Se contrastaron el cierre del capítulo 1, la apertura del 2, la recuperación de la hoja en §2.8 y el enlace con el 3. Se propone presentar la tasa antes de la pregunta y preguntar directamente si el acreedor aceptaría la oferta por considerarla equivalente. Se conserva el desenlace en §2.8. Sin cambios en el manuscrito ni aprobación de la muestra. Auditoría por secciones pendiente.

### 19 de diciembre de 2026 · §2.1-A aprobada e incorporada localmente

Julián dio su conformidad a la versión presentada. Se verificó que el texto desde §2.2 permanece intacto. Pendientes la muestra de §2.8 y la revisión visual.

### 19 de diciembre de 2026 · §2.2-A pendiente

Se propone ilustrar la comparación mediante la compra de una renta y distinguir el pago cierto del condicionado a la supervivencia. Cotejo con Lewin (2019), pasajes sobre Colson y Witt, Halley (1693) y programa FM de junio de 2026, objetivo 1.d. Registro Folger sin confirmar.

### 19 de diciembre de 2026 · §2.2-A aprobada e incorporada localmente

Se conservaron las cuatro notas bibliográficas, §2.1 y el texto desde §2.3. Pendiente verificar el enlace de Folger.

### 19 de diciembre de 2026 · §2.3-A pendiente

Notación cotejada con el capítulo 1 y §§2.4 y 2.14. Se propone precisar la unidad de j_m, el signo de los flujos y el sentido de los traslados mediante el caso de Paola.

### 19 de diciembre de 2026 · §2.3-A, B y C aprobadas e incorporadas localmente

Se incorporaron tabla, interpretación, preguntas y esquema de flechas en notación matemática editable. Se conservó íntegro el texto desde §2.4. Pendiente revisión visual HTML y PDF.

### 19 de diciembre de 2026 · §2.4-A pendiente

Se propone presentar primero el ejemplo, separar índice y fecha, y abreviar la ayuda de plot_cash_flow(). Cotejo estático con R/plot_cash_flow.R y man/plot_cash_flow.Rd de tidyactuarial 0.2.2. Sin ejecución local de R.

### 19 de diciembre de 2026 · §2.4-A a D aprobadas e incorporadas localmente

Criterio aprobado para el libro al presentar funciones de tidyactuarial — problema financiero, fundamento matemático, código esencial, resultado, interpretación y ficha breve en la primera aparición. Ocultar la configuración estética. En §2.4 se verificó en el código que una sola llamada proporciona los datos del gráfico y que las etiquetas españolas se aplican al mismo objeto. Pendientes ejecución y composición HTML y PDF.

### 19 de diciembre de 2026 · §2.5-A pendiente

Distinguir el valor de una corriente, la diferencia entre calendarios y la condición de equilibrio. Retomar la inversión de §2.4 en f=1. Mantener el desarrollo general y el caso compuesto.

### 19 de diciembre de 2026 · §2.5-A a E e ilustración aprobadas e incorporadas localmente

Se distingue V(f) de D(f) y se plantea la inversión en f=1. Diagrama editable en R con dos traslados y flujos de signo contrario. Texto anterior y posterior intacto. Pendientes ejecución y revisión HTML/PDF.

### 19 de diciembre de 2026 · §2.6-A pendiente

Deducir el cambio de fecha para V y D, precisar la hipótesis de composición y contrastar interés simple desde un origen común con factores locales. Verificación racional exacta en Python para 100 al 10 % durante dos años, 120 frente a 121.

### 19 de diciembre de 2026 · §2.6-A a E e ilustración aprobadas e incorporadas localmente

Se incorporaron la proposición, la demostración para dos fechas, el orden de los valores, la fuerza variable y los recorridos de interés simple. Comprobación exacta independiente en Python de 120, 121 y 120. Pendientes ejecución en R y revisión visual HTML/PDF.

### 19 de diciembre de 2026 · §2.7-A y B pendientes

Precisar la identificación de incógnitas y restricciones. Distinguir los calendarios y comprobar el pago sustituto en el origen. Verificados 1 653.60 y la igualdad en t=0 con fracciones exactas en Python.

### 19 de diciembre de 2026 · §2.7-A y B aprobadas e incorporadas localmente

Se restauró callout-tip para los ejemplos de §§2.4–2.6 y se conservó en §2.7. Se preservan los cuadros de comparación y resultados. Se comprobó el cierre de entornos y la integridad del texto desde §2.8. Pendientes R y renderización.

### 19 de diciembre de 2026 · §2.8 en revisión

Se proponen dos renglones gráficos para distinguir calendarios, explicación del descuento, tasa cero y comentarios docentes. Comprobados con fracciones exactas el pago 104944/53 y el valor presente por ambas vías, al 6 % y al 0 %. Firmas contrastadas con la documentación del paquete. Conservar tabla_comparacion y el cierre de Paola.

### 19 de diciembre de 2026 · §2.8-A a F aprobadas e incorporadas localmente

Se conserva el cuadro automático con sus comprobaciones originales. Diagrama editable en R. Ficha para Gemini y Nano Banana 3 — después del planteamiento, distinguir ambos contratos y evitar una tercera deuda. Dos líneas paralelas, años 1–3 alineados, franja en 2. Arriba 800 en 1 y 1 200 en 3, flechas hacia 2 con factores 1+i y v. Abajo solo X en 2. Texto alternativo en flujo-obligaciones-originales. Revisar etiquetas sin solapamiento, contraste en gris, móvil y PDF. Mantener datos y fórmulas editables. Ejecución y revisión visual pendientes.

### 19 de diciembre de 2026 · §2.9 en revisión

Se propone acotar el plazo antes del despeje, abreviar la ficha de solve_value() y discutir el vencimiento entero. Comprobación independiente en Python, x = 3.9580033689 años y pago equivalente en el año 4 de 12 038.848.

### 19 de diciembre de 2026 · §2.9-A a F aprobadas e incorporadas localmente

Se preservaron el entorno de ejemplo, la ficha y tabla_resultado. Curva y ampliación en ggplot2. Sin cambios desde §2.10. Pendientes R y validación de HTML y PDF.

### 19 de diciembre de 2026 · §2.10 en revisión

Distinguir precio de entrada y valor de la corriente. Verificados con aritmética racional VP 2 370.24124965 y VF 3 557.09298456. Ejemplo opcional de precio 2 300 con VPN 70.24 y VFN 105.41. Conservar figura y tabla_comparacion.

### 19 de diciembre de 2026 · §2.10-A a E aprobadas e incorporadas localmente

Se conserva el diagrama con rótulos en español y el cuadro automático original. Añadidos controles internos del VP y VF por traslados directos. Sin cambios desde §2.11. R y revisión de composición pendientes.

### 19 de diciembre de 2026 · §2.11 en revisión

Se verificaron por cálculo independiente las tasas de la cooperativa y del proyecto. El código original asigna a tir_newton una constante truncada en vez de ejecutar Newton. Propuesta de cálculo iterativo, control de dominio, convergencia y residuo en COP. Falta aprobación.

### 19 de diciembre de 2026 · §2.11-A a G aprobadas e incorporadas localmente

Criterio permanente del autor para el libro — mostrar el planteamiento actuarial y el cálculo esencial. Ocultar ciclos complejos, controles internos y código auxiliar con include: false, composición de tablas y gráficos con echo: false, sin impedir la ejecución. En Newton se muestran la función, la derivada y el primer paso. La tabla utiliza la sucesión calculada. Se conservaron ambos diagramas originales y el cuadro de comparación. Pendiente ejecución R y comprobación visual.

### 19 de diciembre de 2026 · §2.12 pendiente

Se verificaron dos raíces y VPN al 8 %, 15 % y 25 %. Se propone demostrar los signos por factorización y conservar el cuadro automático de irr_flow_multi().

### 19 de diciembre de 2026 · §2.12-A a F aprobadas e incorporadas localmente

Se conserva el diagrama de flujos con subtítulo que evita anticipar las raíces y el cuadro automático de residuos. Perfil de VPN con regiones y cinco tasas. Composición oculta y controles internos. Pendientes ejecución en R y revisión visual.

### 19 de diciembre de 2026 · §2.13 en revisión

Comprobados por diferencias de fechas en Python los plazos 77, 107, 280, 30, 203 y 173 días. Pago equivalente directo el 31 de mayo COP 73 087 250.1711487. Se propone contrastar la oferta en dos fechas y distinguir el redondeo del mínimo en pesos enteros.

### 19 de diciembre de 2026 · §2.13-A a G aprobadas e incorporadas localmente

Se mantienen el diagrama original y tabla_comparacion. Se agrega la línea proporcional de traslados y la comprobación vectorizada en mayo. Sin cambios desde §2.14. Pendientes R y composición.

### 19 de diciembre de 2026 · §2.14 en revisión

Verificados 2 757.201574058572 en el mes 12 y tasa efectiva anual 12.682503 %. Propuesta de contrastar meses y años, distinguir frecuencia de conversión de unidad de tiempo y precisar la perspectiva del acreedor.

### 19 de diciembre de 2026 · §2.14-A a E aprobadas e incorporadas localmente

Se conserva tabla_comparacion con dos filas analíticas frente al cálculo nominal común. Gráfico del acreedor con eje en meses y tiempos en años en R. Pendiente revisión visual y ejecución R.

### 19 de diciembre de 2026 · §2.15 en revisión

Verificadas por sustitución ambas condiciones. Se propone precisar el dominio i > −5/9, separar las raíces de las tasas por año y explicitar la hipótesis de capitalización para fracciones de año.

### 2026-12-19 · Integración gráfica del capítulo 1 para revisión del autor

Julián autorizó proceder con la integración de la propuesta de Gemini (estilo B). Se incorporan once diagramas y ocho gráficos en R. La aprobación visual definitiva sigue pendiente. El recurso de §2.8 se reserva para el capítulo 2.

- En §1.7 se conserva el ejemplo de COP 10 millones del texto. En §1.14 la diferencia frente al Fondo Alpha se calcula antes de redondear (USD 32.76 para Banco Capital). En §1.16 se separan el planteamiento y la solución.
- La guía de §1.17 distingue básico, intermedio, avanzado y desafío actuarial. La desigualdad estricta de §1.18 requiere m > 1. La probabilidad de supervivencia se distingue de la de fallecimiento.
- Los SVG editables de imagenes/cap01 se usan en HTML. Para impresión, regenerar el PDF vectorial homónimo con librsvg al modificar cada SVG. Los gráficos ocultos de R/figuras usan los paquetes del libro y grid. Se emplean familias tipográficas de sustitución para portabilidad.
- Conservar los entornos, los cuadros de auditoría y el código docente. Verificar las compilaciones, el tamaño de lectura en móvil y la composición impresa antes de publicar. Sin autorización para fusionar ni publicar.

### 20 de diciembre de 2026 · §2.15-A a G aprobadas e incorporadas localmente

Se conservan gráfico de flujos y tabla_comparacion. Se añade figura de dos paneles con composición oculta. Comprobados por sustitución 24 y 29.4 millones. Pendientes ejecución de R y renderización. PR #9 abierto en 5bd966e, sin cambios remotos en el capítulo 2 respecto a 90f186f. Incorporada la nota remota del capítulo 1.

### 20 de diciembre de 2026 · §2.16 en revisión

Se propone distinguir saldo exacto de mínimo, reconocer el sistema previo, explicitar que los 60 millones están incluidos y comprobar la independencia de las dos ecuaciones. Determinante 0.0214 y solución exacta en millones X = 750/107, Y = 15/2. Verificación con fracciones exactas en Python.

### 20 de diciembre de 2026 · §2.16-A a G aprobadas e incorporadas localmente

Criterio de autor para todo el libro — lector de nivel matemático intermedio o avanzado. Condensar operaciones rutinarias y desarrollar hipótesis, argumentos e interpretación actuarial. Se preservaron la comprobación de ambas metas, tabla_resultado y las dos ilustraciones propuestas. Se usa aproximación para X en pesos. Pendiente renderizar y revisar la distinción visual de rectas casi coincidentes.

### 20 de diciembre de 2026 · §2.17 en revisión

Las caídas calculadas antes de redondear son 119.74 y 97.11. Propuesta de mantener flujos y fechas fijos, demostrar convexidad y cuantificar el efecto de 100 puntos básicos por Taylor. Sin modificar aún §2.17.

### 20 de diciembre de 2026 · §2.17-A a G aprobadas e incorporadas localmente

Verificados con fracciones exactas los errores absolutos de Taylor 2.8507 y 0.0612. Se conservan el gráfico y tabla_comparacion originales. El panel inferior de la nueva figura muestra errores con signo para distinguir las aproximaciones. Pendiente ejecución de R y revisión de HTML/PDF.

### 20 de diciembre de 2026 · §2.18 pendiente

Propuesta de agrupar los doce errores originales y añadir una comprobación de sensibilidad con flujos fijos. Sin cambios desde §2.18.

### 20 de diciembre de 2026 · §2.18-A a D aprobadas e incorporadas localmente

Verificados el factor 1.2075, la tasa de 9.8863 % y el exceso de COP 250 000. Se conservan entornos de advertencia y se agrega la guía de auditoría.

### 20 de diciembre de 2026 · §2.19 pendiente

Soluciones independientes en Python, n* = 19.8027810210 y tasa nominal anual 5.6716720195 %. Al pasar n de 19 a 20 el segundo aporte pasa de 38 a 40, dos meses de retraso. Propuesta de calcular los valores analíticos del cuadro y precisar la comparación de saldos en el año 14.

### 20 de diciembre de 2026 · §2.19, problema 1

Por indicación de Julián, Paola financia sus propios estudios. Se actualizó el enunciado y se precisó el aplazamiento de uno y dos meses. Las demás propuestas siguen pendientes.

### 20 de diciembre de 2026 · §2.20 en revisión

Se mantienen abiertas las propuestas pendientes de §2.19. Control independiente de los 17 ejercicios mediante álgebra y Python, sin ejecutar R. En el 10, saldo positivo en t=2 de 1.881379 millones tras el pago. En el 15 distinguir malla y dominio continuo con tolerancia en las raíces. En el 16 los casos 2 y 3 exceden el último vencimiento. Propuesta de respuestas seleccionadas y práctica en R intercalada por tema, sin cambiar la numeración. Pendiente de aprobación.

### 20 de diciembre de 2026 · §2.20-A a D aprobadas e incorporadas localmente

22 ejercicios y 15 respuestas seleccionadas. Se ampliaron 10, 12, 15 y 17. En 18, a(t)=A(0,t) por composición. En 19, saldo contractual 80.03744 y saldo con tasa del horizonte 78.917309 millones. En 20, VPN = −100(i−0.10)^2/(1+i)^2. En 21, V segunda derivada = 6 000 000 000 i/(1+i)^7. En 22, cotejo en Python por traslado directo y por valor presente. Días 364 hasta el 31 de diciembre y 365 hasta el cambio de tasa. Valores presentes en los escenarios e y f de 688.301765 y 692.863703 millones, respectivamente. Sin ejecución de R. Soluciones completas reservadas para el solucionario. Pendientes las demás decisiones de §2.19.

### 20 de diciembre de 2026 · §2.21 pendiente

Se propone distinguir valoración y condición de equivalencia, acotar la independencia de fecha focal y conservar el cuadro de funciones.

### 20 de diciembre de 2026 · §2.21-A a D aprobadas e incorporadas localmente

Síntesis con cuadros de incógnitas, funciones y metodología. Se conservó la transición original en espera de decisión.

### 20 de diciembre de 2026 · §2.22 pendiente

Enlace con anualidades ciertas de nivel mediante un plan alternativo de aportes iguales. Revisar en el capítulo 3 la afirmación de que Paola ya hace aportes anuales iguales, pues los aportes adicionales de §2.16 son distintos. Pendientes las demás decisiones de §2.19 y la revisión computacional y visual.

### 20 de diciembre de 2026 · §2.22-A aprobada e incorporada localmente

36 aportes mensuales vencidos como alternativa de ahorro. Verificado el intervalo de exponentes de 0 a 35. Revisar apertura del capítulo 3 cuando corresponda. Sin modificación de GitHub.

### 20 de diciembre de 2026 · Retoma de §2.19

Pendiente aprobación de A–F salvo el ajuste ya incorporado al problema 1. Propuesta G de dos pagos indexados con cambio de tasa en t=3. Comprobación independiente mediante bisección en Python y sustitución en t=0 y t=3. Ningún cambio adicional a §2.19 hasta decisión del autor.

### 20 de diciembre de 2026 · §2.19-A a G aprobadas e incorporadas localmente

Primera ronda de las 22 secciones completada. Paola financia sus estudios. Se verificó por enumeración el máximo n=19 y por sustitución la tasa nominal de 5.671672 %. En el tercero, bisección independiente y control en años 0 y 3, x=2.408789835773387, valores equivalentes de 66 y 76.40325 millones. Cuadros con cálculos sin redondear y código auxiliar oculto.

Auditoría estática — 22 secciones, 88 bloques R sin etiquetas repetidas, 58 entornos, 8 llamadas a tabla_comparacion y 6 a tabla_resultado. Pandoc con bloques R tratados como código estático convirtió 752 expresiones a MathML. Las expresiones aisladas pasaron pdfLaTeX en modo borrador con amsmath y amssymb. Prueba XeLaTeX con fallo de fuentes Latin Modern. Sin R ni Quarto disponibles para ejecutar los bloques, compilar el libro y revisar maquetación HTML y PDF. Pendientes además enlace Folger, revisión de apertura del capítulo 3 y aprobación de cierre antes de actualizar GitHub.

### Pruebas de lectura del capítulo 2 · 20 de diciembre de 2026

Se añadieron seis descripciones alternativas. Encargo de 23 fichas para Gemini, con piloto en 2.8. Se prepararon dos copias estáticas con 22 gráficos reconstruidos y 14 cuadros de control independiente. PDF de lectura con pdfLaTeX, 88 páginas, sin desbordamientos informados tras corregir las proporciones de las figuras. Revisión visual por muestreo. HTML autocontenido con MathML, pendiente de prueba visual en móvil porque Chromium no arrancó. Estas pruebas no sustituyen la ejecución en R ni la revisión de las salidas nativas del libro en Quarto. Se mantienen los pendientes anteriores y no se cierra el capítulo.

### 21 de diciembre de 2026 · Integración gráfica del capítulo 2 para revisión

Julián autorizó subir la revisión y las figuras a la rama editorial. La primera ronda quedó registrada en e093f24. Continúan pendientes la aprobación visual y el cierre del capítulo.

- Se integraron 15 diagramas de Gemini adaptados en imagenes/cap02. Cada SVG tiene su PDF vectorial homónimo para impresión. Regenerarlo con librsvg al editar el original. Se sustituyeron los marcadores de flecha por polígonos explícitos, se ajustó la tipografía y se corrigió la perspectiva del acreedor en §2.14.
- Ocho scripts de R/figuras/cap02 usan ggplot2, tibble, tidyr y patchwork. Se cargan en entornos separados. En §§2.4 y 2.10 se conserva el código docente y se oculta la salida gráfica redundante.
- Control estático de 22 secciones, 91 etiquetas únicas, correspondencia de recursos y revisión monocromática de los 15 PDF vectoriales. Falta ejecutar en R, renderizar con Quarto en HTML y PDF sin reutilizar resultados anteriores, comprobar la lectura móvil y revisar las ocho gráficas generadas. Siguen pendientes el enlace Folger y la transición al capítulo 3. Sin autorización para fusionar ni publicar.

## Capítulo 3 · Edición a fondo

Base: PR 11.

### 25 de diciembre de 2026 · §3.1-A, B y C aprobadas e incorporadas en la copia de trabajo

A: los depósitos iguales pasan a ser el plan alternativo de vivienda (concilia con §2.16). B: párrafo nuevo con las dos preguntas de Paola. C: el recorrido anuncia los periodos de gracia. Quitado: nada. Pendiente: el ejemplo de los ocho años, en §3.6.

### 25 de diciembre de 2026 · §3.2-A a E incorporadas en la copia de trabajo

Aprobadas con «sigue», tras recomendar las cinco. A: enlace con Colson y Witt (cap. 2). B: título de De Witt según la portada de 1671. C: origen de la notación en el Text-Book, parte II. D: exámenes desde 1896 y fusión de 1949; Kellison, «una de las referencias». E: nota de Ulpiano ampliada. Quitado: nada. Sin confirmar: autoría de Sutton en la parte I (1882), ciudad de Kellison; Todhunter 1931 solo por títulos de reseñas.

### 25 de diciembre de 2026 · §3.3-A a E aprobadas e incorporadas en la copia de trabajo

A: cuatro filas nuevas en la tabla de símbolos. B: doble uso de n. C: a^(k) como valor presente. D: por qué j_k y no j_m. E: traducción de la suma de los 36 depósitos. Quitado: nada. Pendiente fuera de este capítulo: el 4 llama P al pago constante.

### 27 de diciembre de 2026 · §3.4-A a D incorporadas en la copia de trabajo

Incorporadas tras «sigamos con el cap 3» (sin comentario punto por punto; reversibles). A: nombre «inmediata» y términos en inglés. B: intervalos regulares en símbolos. C: por qué la suma es geométrica, y J=n. D: caso pequeño de cinco pagos al 6 % (4.2124). Quitado: nada.

### 27 de diciembre de 2026 · Última repasada, §3.5 a §3.15, para revisión

Encargo del autor: incluir `financial_contract()` (tidyactuarial 0.3.0) desde este capítulo y hacer una última repasada antes de publicar.

- §3.5: hipótesis i > -1, i distinto de 0; caso i = 0; identidad 1 = i a + v^n en recuadro con ejemplo; figura c03-05; convenio a_0 = 0.
- §3.6: caso i = 0; el ahorro a ocho años pasa a ser un plan anterior a fijar la compra en tres (cifras iguales).
- §3.7: caso numérico de diferimiento y valor acumulado; la diferencia entre 12 % y 8 % sigue durante las cuotas; cálculo de la TIR de 5.66 % con `irr_flow()`.
- §3.8: fracción del valor que aportan los primeros n pagos.
- §3.9: depósito mensual de Paola con números (COP 401 334); apartado nuevo de `financial_contract()`.
- §3.10: condiciones VP i < R y nR > VP.
- §3.11: errores 12 a 15. §3.12: «Error frecuente» en los tres problemas; «entre 21 y 30 años» en el 2. §3.13: valores de control en los ejercicios 2 a 8 y ejercicio 14. §3.14: fila k corregida, contrato e identidad.

Quitado: nada. Modificado: hipótesis del paso 3, primera frase del ejemplo del ahorro, «Además» por «En nuestro caso» en §3.10, «treinta años» en FM 2 y la fila k de la síntesis. Requiere tidyactuarial >= 0.3.0. Sin confirmar: autoría de Sutton en la parte I.

### 27 de diciembre de 2026 · Continuidad de Paola

El autor decide dejar el problema FM 2 como está y pide conciliar la maestría con el capítulo 1. §3.7: es la misma maestría; la admiten antes de lo previsto, la bonificación de USD 25 000 sigue invertida a seis años y pagaría con otros ahorros. Cifras iguales.

### 27 de diciembre de 2026 · Figuras

Encargo del autor: integrar las seis figuras diseñadas por Gemini. Se comprobaron fecha por fecha contra los datos del capítulo.

- §3.5 c03-05 (reemplaza el borrador), §3.6 c03-06, §3.7 c03-07a, §3.9 c03-09, §3.10 c03-10a, §3.12 c03-12 (en la interpretación del problema 3, para no adelantar la respuesta).
- Ajustes: c03-12 tenía menos de cinco pagos por año en la parte mensual y ahora tiene doce; c03-09 marca las tres conversiones del 1 %; c03-10a acerca el rótulo del octavo pago a su flecha; exponentes más legibles en c03-06 y c03-09.
- Gráficas nuevas en R: deuda de la maestría (§3.7), fracción de la perpetuidad (§3.8) y raíz de la tasa (§3.10).

Quitado: nada. Las cuatro gráficas de `plot_cash_flow()` siguen igual.

### 27 de diciembre de 2026 · Aprobación

El autor aprueba el capítulo 3 completo, con sus figuras («aprobado. esta super»).

### 27 de diciembre de 2026 · Capítulo 4, última repasada, para revisión

Encargo del autor: «sigue el 4 […] hagamosle», con los criterios del capítulo 3. Base: md5 bd101816b7066490ecaa8db54b7e21f3.

- §4.3 (sección nueva): tabla de notación y aviso del cambio de letra: el pago de nivel es R en el capítulo 3; aquí P es el primer pago y R, la intensidad constante.
- §4.5: caso i = 0 e hipótesis i distinto de 0; casos pequeños de (Ia) y (Da) con n = 3.
- §4.6: g > -1; regla de las pensiones iguales al salario mínimo (Ley 100, art. 14); ejemplo nuevo de mesadas con reajuste anual; apartado nuevo de `financial_contract()` con tres rentas; gráficas de la razón descontada y del crecimiento inverso.
- §4.9: caso δ = 0, gráfica de los rectángulos y tamaño real del error de convergencia.
- §4.10: gráfica de la intensidad escalonada; contrato con fuerza por tramos.
- §4.11: errores 12 a 15. §4.12: «Error frecuente» en los tres problemas. §4.13: valores de control en los ejercicios 3 a 8 y 10 a 13; ejercicio 19.
- Continuidad: el fondo de pensiones y el fondo de becas vienen del capítulo 1; el fondo de la matrícula se valora el día en que empieza la carrera, seis años después del capítulo 2; el arriendo del ejercicio 14 es la alternativa a la compra. Cifras iguales.
- Forma: seis títulos según las reglas del libro, cuatro fórmulas que se salían del margen y versión del paquete actualizada a 0.3.0.

Quitado: nada. Requiere tidyactuarial >= 0.3.0. Pendiente: aprobación del autor y cinco figuras de Gemini.

### 27 de diciembre de 2026 · Capítulo 4, figuras

Encargo del autor: integrar las cinco figuras diseñadas por Gemini. Fechas, montos y valores comprobados contra el capítulo.

- §4.5 c04-05a (escalera) y c04-05b (creciente más decreciente), §4.7 c04-07 (fecha focal en t = 2), §4.10 c04-10 (franja de la corriente continua), §4.12 c04-12 (interpretación del problema 3).
- Ajustes de forma: ángulo de a5 en c04-05a, números sobre líneas en c04-05b, monto fuera de la banda en c04-07, espacio tras el subíndice en c04-07 y c04-12, rótulo junto a la retícula en c04-10 y márgenes vacíos en c04-05a y c04-10.

Quitado: nada. Las dos gráficas de `plot_cash_flow()` siguen igual. Pendiente: aprobación del autor.

### 27 de diciembre de 2026 · Aprobación del capítulo 4

El autor aprueba el capítulo 4 completo, con sus figuras («esta perfecto... subelo»). No se publica en la web hasta su última lectura.
