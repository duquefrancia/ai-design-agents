Tengo el HTML y los contrastes calculados. Redacto el informe.

# Auditoría de accesibilidad · Cola de revisión del agente de empleo (`05-fdr-panel-agente-empleo.html`)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 3 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

Motivo: hay 4 incumplimientos A/AA confirmados y 2 líneas rojas.

**Líneas rojas:**
- **Foco invisible.** `.btn:focus{outline:none}` no tiene ningún estilo alternativo. Afecta a los tres botones «Revisar», que son la acción principal de la pantalla.
- **El color es lo único que indica el estado.** `span.punto` (`.p-ok`, `.p-aviso`, `.p-no`) tiene `aria-hidden="true"` y no lleva texto ni leyenda.

Resumen: con teclado no se ve qué oferta se va a abrir. El estado de cada oferta solo se transmite con color. El botón de icono no tiene nombre. Los metadatos de cada oferta no se leen bien por falta de contraste.

## 2. Entrada, alcance y trazabilidad
- Tipo de entrada: HTML y CSS en línea, sin JavaScript.
- Plataforma: web. Se aplica WCAG 2.2 AA.
- Alcance: 1 pantalla, la cola de revisión. La pantalla de revisión de una oferta y el envío de la candidatura quedan fuera.
- Consecuencia económica o legal: no la hay en esta pantalla, porque «Revisar» solo abre la oferta. El envío de candidaturas, que lleva datos personales, está fuera del alcance.
- Trazabilidad: fecha 2026-11-20 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/05-fdr-panel-agente-empleo.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible (AA) | `button.btn` «Revisar» (×3) | `.btn:focus{outline:none}` (línea 32). La regla `:focus-visible` de la línea 33 solo cubre `.chip` y `.icono-btn`. | 🔴 4 · Crítico | Quitar `outline:none` y añadir `.btn` a la regla `:focus-visible`. Sobre el botón negro, usar `outline-offset:2px` para que el anillo `--fdr-color-border-focus` quede sobre el fondo blanco (6,28:1). [rápido] |
| 2 | 1.4.1 Uso del color (A) · 1.3.1 Información y relaciones (A) | `span.punto.p-ok / .p-aviso / .p-no` | El estado solo se codifica con verde, ámbar o rojo. El elemento tiene `aria-hidden="true"` y la pantalla no tiene leyenda ni texto. Un lector de pantalla no anuncia nada. | 🟠 3 · Mayor | Añadir una etiqueta de texto visible junto al punto, p. ej. «Buen encaje», «Revisar con cuidado» o «Encaje bajo». El significado real de cada color está por confirmar. Mantener el punto como refuerzo. [rápido] |
| 3 | 4.1.2 Nombre, función y valor (A) · 1.1.1 Contenido no textual (A) | `button.icono-btn` | El SVG tiene `aria-hidden` y el botón no tiene texto, `aria-label` ni `title`. El lector anuncia «botón» a secas. El icono parece de ordenación, pero eso no se puede confirmar. | 🟠 3 · Mayor | Añadir `aria-label` con la función real, p. ej. «Ordenar por encaje». Si es un conmutador, exponer el estado (`aria-pressed`, o el orden actual en el nombre). Sacarlo del `role="group"` «Filtrar por estado», porque no es un filtro. [rápido] |
| 4 | 1.4.3 Contraste mínimo (AA) | `p.meta` (empresa, modalidad, fecha) | `#b0b0b0` sobre `#ffffff` da 2,17:1 a 14 px (necesita 4,5:1). Además es un color fijo, no un token. | 🟠 3 · Mayor | Usar `--fdr-color-text-secondary` (#5c564e, 7,25:1) o `--fdr-color-text-tertiary` (#6b6b6b, 5,33:1). [rápido] |

No aplica:
- 1.2.x: la pantalla no tiene audio ni vídeo.
- 3.3.x: no hay formularios ni entrada de datos.
- 2.2.x: no hay límites de tiempo en el código.
- 2.5.7: no hay arrastre.

Contrastes comprobados sin problema:

| Elemento | Colores | Ratio |
|---|---|---|
| `.intro` y `.encaje` | #5c564e sobre blanco | 7,25:1 |
| `.nota` | #6b6b6b sobre blanco | 5,33:1 |
| `.overline` | #b51f64 sobre blanco | 6,28:1 |
| `.btn` | #f2f2f0 sobre #111 | 16,85:1 |
| Chip activo | #f2f2f0 sobre #111 | 16,85:1 |
| Borde de chips e icono (1.4.11) | #858585 | 3,69:1 |
| Punto verde | — | 3,82:1 |
| Punto ámbar | — | 4,07:1 |
| Punto rojo | — | 7,22:1 |
| Anillo de foco de chips | #b51f64 | 6,28:1 |

Otras comprobaciones correctas:
- Tamaño de los objetivos (2.5.8): chips de 32 px de alto y botones de 40 px. Todos superan los 24×24 px.
- Estructura: tiene `lang="es"`, `<title>`, `<main>`, un `h1` y un `h2` por oferta.

## 5. No verificable
- **Comportamiento de los filtros y de la ordenación.** No hay JavaScript. No se puede saber si `aria-pressed` se actualiza ni si el cambio de resultados se anuncia (4.1.3). Hace falta el prototipo funcional.
- **Reflow a 320 px y zoom al 200 % (1.4.10, 1.4.4).** El CSS usa `flex-wrap` y no fija anchos rígidos, pero no se ha renderizado. Hace falta probarlo en el navegador.
- **Espaciado de texto (1.4.12).** No se ha aplicado el bookmarklet de prueba.
- **Foco no oculto (2.4.11).** No hay elementos fijos en pantalla, pero no se ha verificado en vivo.
- **Anuncio real en NVDA, VoiceOver y TalkBack.** Hace falta una prueba en vivo.
- **Destino de «Revisar».** La pantalla siguiente y el retorno a la cola no se han entregado.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Solo con teclado:** recorrer la cola y abrir la segunda oferta. ¿Se sabe en todo momento qué botón tiene el foco?
- **Con lector de pantalla:** ¿se distingue qué ofertas recomienda el agente y cuáles no, sin ver los colores?
- **Con lector de pantalla:** activar el filtro «Pendientes». ¿Se anuncia el cambio y cuántas ofertas quedan?
- **Con zoom al 200 % y a 320 px de ancho:** ¿la `.fila` se reorganiza sin cortar el encaje ni el botón?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Lógica de los filtros: actualización de `aria-pressed` y anuncio de resultados | 4.1.2 · 4.1.3 | Entregar el prototipo con JS, o implementar `role="status"` con el número de resultados |
| Renderizado a 320 px y con zoom al 200 % | 1.4.10 · 1.4.4 | Probar en el navegador y adjuntar capturas |
| Función real del botón de icono | 4.1.2 · 2.4.6 | Confirmarla con producto para darle el nombre correcto |

## 8. Observaciones
- **Botones «Revisar» con nombre idéntico** (×3). Se distinguen por el `h2` de su tarjeta, así que no es un incumplimiento confirmado. Mejora: `aria-describedby` que apunte al `h2` de cada oferta, o texto oculto «Revisar Senior Product Designer».
- **Los filtros son una selección única pero se exponen como conmutadores independientes** (`aria-pressed`). Mejora: valorar el uso de `role="radiogroup"` o radios nativos.
- **`ul` con `list-style:none`.** Safari con VoiceOver puede dejar de anunciar la lista. Mejora: añadir `role="list"` al `<ul>`.
- **`.btn` en mayúsculas con `letter-spacing:.08em`.** Es conforme, pero cuesta más leerlo. Mejora: pasar a mayúscula inicial.
- **Pregunta abierta para producto:** ¿qué umbral de encaje corresponde a cada color? Es necesario saberlo para redactar las etiquetas del hallazgo 2.

Los cuatro arreglos son [rápido] y cierran las dos líneas rojas. Ninguno se da por corregido hasta repetir la prueba.
