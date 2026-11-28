Estoy redactando el informe. No voy a renderizar la pantalla: la revisión se basa en el código.

# Auditoría de accesibilidad · Transferencia realizada (web)

## 1. Estado de aprobación
**Pendiente de verificación** · 🔴 4 · Crítico: 0 · 🟠 3 · Mayor: 0 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

**Motivo:** el código no tiene ningún incumplimiento A/AA confirmado. No apruebo la pantalla porque falta evidencia esencial. No se puede comprobar si el lector de pantalla anuncia el resultado (4.1.3, 2.4.3) ni cómo se ve la pantalla con reflow y zoom (1.4.10, 1.4.4). La aprobación queda retenida hasta resolver la «Evidencia necesaria».

**Líneas rojas:** ninguna.

**Resumen:** la pantalla está bien construida. Tiene título, idioma, landmarks, `h1` y `h2`, y el resumen va en una lista `dl`. Los contrastes pasan, el foco es visible y los objetivos tienen buen tamaño. El riesgo está en lo que el HTML estático no enseña: cómo llega la persona a esta pantalla y qué oye.

**Cumplimiento:** es un servicio bancario para consumidores. Afectan la European Accessibility Act y la Ley 11/2023. El detalle está por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS en línea. No hay JavaScript.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el estado de éxito del resultado de una transferencia. No he recibido los pasos anteriores ni los estados de rechazo, pendiente o resultado no confirmado.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-resultado.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
No hay hallazgos confirmados.

**Aspectos revisados, 🟢 0 · Sin problemas detectados (según el código):**

| Criterio | Evidencia |
|---|---|
| 1.4.3 Contraste mínimo | Texto `#1c1b19`/`#fff` 17,21:1 · `dt` `#595959`/`#fff` 7,00:1 · mensaje `#1c1b19`/`#e7f4ec` 15,20:1 · cabecera y botón `#fff`/`#0b3d6e` 11,01:1 · enlace `#0b3d6e`/`#fff` 11,01:1 |
| 1.4.11 Contraste no textual | Icono `#1f6b3f`/`#e7f4ec` 5,74:1 · trazo `#fff`/`#1f6b3f` 6,50:1 · contorno de foco `#0b3d6e`/`#fff` 11,01:1 |
| 2.4.7 Foco visible | `.btn:focus-visible` y `.link:focus-visible` con contorno de 3 px y separación de 3 px. No hay `outline: none` |
| 2.4.11 Foco no oculto | La cabecera no es fija y no hay capas superpuestas |
| 2.5.8 Tamaño del objetivo | Botón: alto mínimo 48 px y ancho completo. Enlace: 44 px de alto |
| 1.4.1 Uso del color | El éxito se dice con texto: el `h1` y el mensaje. El icono es decorativo (`aria-hidden="true"`) |
| 1.1.1 Contenido no textual | El SVG decorativo está oculto a tecnologías de apoyo |
| 1.3.1 Información y relaciones | Hay `header`, `main`, `h1` y `h2`, y el resumen va en `dl` con pares `dt`/`dd` |
| 2.4.2 Título de página | «Transferencia realizada · Banco Lumen» |
| 2.4.4 Propósito de los enlaces | «Descargar justificante (PDF, 40 KB)» dice qué hace, el formato y el tamaño |
| 2.5.3 Etiqueta en el nombre | El nombre accesible coincide con el texto visible |
| 3.1.1 Idioma de la página | `lang="es"` |
| 2.4.1 Saltar bloques | La cabecera solo tiene la marca y hay landmarks. No hace falta un enlace para saltar |

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 1.3.5, 3.3.1, 3.3.2, 3.3.3, 3.3.7 y 3.3.8: no hay campos ni autenticación en esta pantalla.
- 2.5.1, 2.5.4 y 2.5.7: no hay gestos, movimiento ni arrastre.
- 2.2.x, 2.3.1 y 1.4.2: no hay tiempo, animación ni audio.
- 1.4.13: no hay contenido al pasar el ratón.
- 3.3.4: corresponde al paso de confirmación, que no está en el alcance.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| 1 | Estados inciertos | `h1` «Transferencia realizada» y «El dinero llegará hoy.» | Se promete el abono el mismo día. No consta si es una transferencia inmediata ni qué hito confirma el servicio: orden ejecutada, cargo o abono | 🟡 2 · Moderado | Legal o normativo [legal] | Que el texto refleje el hito real que confirma el servicio. Validarlo con negocio y compliance. Es una pregunta abierta, no un dato confirmado [medio] |
| 2 | Estados inciertos | Acciones finales (`button.btn`, `a.link`) | No hay forma de ver la operación en movimientos ni de pedir ayuda si hay un error | 🟡 2 · Moderado | Operativo o continuidad del servicio | Añadir un enlace a la operación en movimientos y una vía de ayuda, en la misma posición que en el resto del flujo (relacionado con 3.2.6) [medio] |

## 5. No verificable
- **Anuncio del resultado con lector de pantalla.** `role="status"` está en un contenido que ya existe al cargar la página. Si es una página nueva, el título y el `h1` dan el contexto y basta. Si se inyecta en una SPA, el contenedor con el rol llega junto con el texto y puede que no se anuncie. Hace falta saber cómo se carga y probarlo con NVDA y VoiceOver.
- **Gestión del foco al llegar.** En una SPA, el foco debería ir al `h1` o al mensaje. Falta el JavaScript.
- **Reflow a 320 px y zoom al 200 %.** El código no usa anchos fijos y la rejilla `dl` es `auto 1fr`. Aun así, no he renderizado la pantalla.
- **Botón «Volver al inicio».** Es `type="button"` y no tiene manejador. Su comportamiento real no se puede comprobar.
- **Accesibilidad del PDF del justificante.** No se ha entregado. Hay que comprobar si es un PDF etiquetado, su orden de lectura y su idioma.
- **Coherencia con el resto del flujo** (3.2.3, 3.2.4 y 3.2.6). Solo hay una pantalla.
- **Estados de pendiente, rechazo y resultado no confirmado.** No se han entregado. La regla de cierre 3 dice que manda el flujo completo.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Lector de pantalla (NVDA + Firefox, VoiceOver + Safari iOS):** tras confirmar, ¿oyen «Transferencia realizada», el importe y el destinatario sin buscarlos? ¿Leen bien la referencia «2026 1016 8374 9201» y «Terminada en 4821»?
- **Solo teclado:** ¿dónde está el foco al llegar? ¿Se llega a «Volver al inicio» y al justificante, y el foco se ve en ambos?
- **Zoom al 200 % y ventana de 320 px:** ¿el resumen se lee sin scroll horizontal?
- **Descarga del justificante con lector de pantalla:** ¿el PDF se puede leer y en orden?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo (conseguirla o implementarla) |
|---|---|---|
| Cómo se llega a la pantalla: página nueva o contenido inyectado | 4.1.3 Mensajes de estado · 2.4.3 Orden del foco | Pedir a desarrollo el JS o la ruta real. Si es una SPA, el contenedor `role="status"` debe existir antes de inyectar el texto, o el foco debe pasar al `h1` con `tabindex="-1"` |
| Anuncio real con lector de pantalla | 4.1.3 | Grabación o registro con NVDA y VoiceOver en preproducción y con una operación de prueba |
| Render a 320 px y con zoom al 200 % | 1.4.10 Reflow · 1.4.4 Redimensionar texto | Capturas en el navegador a esos tamaños |
| Comportamiento de «Volver al inicio» | 2.1.1 Teclado · 4.1.2 Nombre, función, valor | Entregar el manejador, o convertirlo en `<a href>` (ver observaciones) |
| Pantallas de rechazo, pendiente y resultado no confirmado | 4.1.3 · 1.4.1 · 2.4.3 | Entregar esos estados para auditarlos con el mismo método |
| PDF del justificante | 1.3.1 · 1.3.2 · 1.1.1 | Entregar el PDF generado con datos sintéticos |

## 8. Observaciones
- **«Volver al inicio»** (`button.btn`) es navegación. Un `<a href>` con el mismo estilo se anuncia como enlace, funciona sin JS y permite abrirlo en otra pestaña.
- **Lectura de la referencia** (`dd.ref`). Para que el lector de pantalla no la lea como cifras largas, valorad dar un nombre accesible que la lea por grupos, o dígito a dígito. Hay que validarlo con pruebas con usuarios.
- **Estilos en línea en `h2` y `p`.** Movedlos a tokens semánticos del design system, como pide la regla del proyecto. No afecta a la accesibilidad.
