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

## Seguimiento del manuscrito

La primera inspección de estructura no equivale a una revisión de contenido. Ningún capítulo tiene aprobación del autor en esta edición.

| Capítulo | Estado editorial | Aprobación |
|---|---|---|
| [1. Tasas de interés y valor del dinero](01-tasas-interes.qmd) | Por revisar | Pendiente |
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

## Primera lectura · Capítulo 2 · Revisión 13d53a9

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

La tabla compara el cálculo algebraico y el paquete por separado en las dos fechas. Las pruebas usan tolerancia absoluta de 0.00000001 antes de redondear. Falta la inspección visual de las salidas compiladas.

## Decisiones del autor

Sin decisiones de contenido registradas. La creación de la rama y del borrador solo inicia la revisión.
