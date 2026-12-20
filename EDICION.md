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
| [2. Ecuaciones de valor](02-ecuaciones-valor.qmd) | Muestra parcial en revisión | Pendiente |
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

### 2026-12-19 · Integración gráfica del capítulo 1 para revisión del autor

Julián autorizó proceder con la integración de la propuesta de Gemini (estilo B). Se incorporan once diagramas y ocho gráficos en R. La aprobación visual definitiva sigue pendiente. El recurso de §2.8 se reserva para el capítulo 2.

- En §1.7 se conserva el ejemplo de COP 10 millones del texto. En §1.14 la diferencia frente al Fondo Alpha se calcula antes de redondear (USD 32.76 para Banco Capital). En §1.16 se separan el planteamiento y la solución.
- La guía de §1.17 distingue básico, intermedio, avanzado y desafío actuarial. La desigualdad estricta de §1.18 requiere m > 1. La probabilidad de supervivencia se distingue de la de fallecimiento.
- Los SVG editables de imagenes/cap01 se usan en HTML. Para impresión, regenerar el PDF vectorial homónimo con librsvg al modificar cada SVG. Los gráficos ocultos de R/figuras usan los paquetes del libro y grid. Se emplean familias tipográficas de sustitución para portabilidad.
- Conservar los entornos, los cuadros de auditoría y el código docente. Verificar las compilaciones, el tamaño de lectura en móvil y la composición impresa antes de publicar. Sin autorización para fusionar ni publicar.
