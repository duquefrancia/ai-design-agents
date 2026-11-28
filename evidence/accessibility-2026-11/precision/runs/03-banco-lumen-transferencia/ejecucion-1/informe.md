# Auditoría de accesibilidad · Nueva transferencia (Banco Lumen, web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 2 · 🟡 2 · Moderado: 1 · ⚪ 1 · Leve: 0

**Motivo:** hay 4 incumplimientos A/AA confirmados y una línea roja.

**Línea roja:** el color es lo único que señala el error. `#importe` tiene `class="error"` y solo cambia el borde a rojo. No hay texto de error ni `aria-invalid`.

**Resumen:** quien no distingue el rojo o usa lector de pantalla no sabe que el importe es erróneo ni cómo corregirlo. El campo IBAN no tiene nombre accesible. El texto de ayuda de «Concepto» no es legible.

**Cumplimiento:** es un servicio bancario para consumidores. Los hallazgos AA suponen riesgo bajo la European Accessibility Act y la Ley 11/2023. El alcance concreto está por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML + CSS estático. No hay JavaScript.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el formulario de nueva transferencia. Es el primer paso de un flujo cuyo resto no se ha entregado.
- **Trazabilidad:** fecha 2026-11-20 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/03-banco-lumen-transferencia.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 1.4.1 Uso del color · 3.3.1 Identificación de errores · 3.3.3 Sugerencia ante errores | `input#importe.error` (valor «0») | El error solo se ve por `border:2px solid #b3261e`. No hay mensaje, ni `aria-invalid`, ni `aria-describedby`. Tampoco se dice qué valor es válido. Ancla: error crítico comunicado solo con color. | 🔴 4 · Crítico | Añadir un texto visible con icono, por ejemplo «Introduce un importe mayor que 0 €». Asociarlo con `aria-describedby` y poner `aria-invalid="true"` en el input. Al enviar, mover el foco al primer campo con error o a un resumen de errores. [rápido] |
| 2 | 1.3.1 Información y relaciones · 4.1.2 Nombre, función, valor | `input#iban` | La etiqueta es `<span class="etiqueta">`, no un `<label for="iban">`. El input no tiene nombre accesible: el lector de pantalla anuncia «campo de texto, ES00…». Al hacer clic en la etiqueta no se enfoca el campo. Ancla: label ausente en el flujo principal. | 🟠 3 · Mayor | Cambiar el `span` por `<label for="iban">IBAN del destinatario</label>`. [rápido] |
| 3 | 1.4.3 Contraste mínimo | `p#concepto-ayuda.ayuda-tenue` («Opcional. Lo verá el destinatario.») | `#a0a0a0` sobre `#ffffff` da 2,61:1 a 14 px. El mínimo es 4,5:1. El texto avisa de que el concepto es visible para un tercero, y está en cada transferencia. Por eso sube de Moderado a Mayor. | 🟠 3 · Mayor | Usar el token `--bl-color-text-muted` (`#595959`) y eliminar `.ayuda-tenue`. [rápido] |
| 4 | 2.5.8 Tamaño del objetivo (mínimo) | `button.limpiar` («Borrar importe») | Mide 16×16 px y está superpuesto al `input#importe`. El círculo de 24 px invade otro objetivo, así que la excepción por espaciado no aplica. | 🟡 2 · Moderado | Ampliar el área pulsable a 24×24 px como mínimo (44×44 recomendado) sin agrandar el icono. Añadir `padding-right` al input para que el texto no quede bajo el botón. [rápido] |

Contrastes que pasan, calculados con el script: texto `#1c1b19` 17,21:1 · cabecera y botón `#ffffff` sobre `#0b3d6e` 11,01:1 · borde de input `#767676` 4,54:1 (cumple 1.4.11) · borde de error `#b3261e` 6,54:1 · contorno de foco `#0b3d6e` sobre blanco 11,01:1.

Sin problemas detectados en el código:
- `lang="es"` y `<title>`.
- Landmarks `header` y `main`, y un único `h1`.
- Labels de nombre, importe y concepto.
- `fieldset`/`legend` en el tipo de transferencia.
- Radios de 24×24 px con label.
- `:focus-visible` declarado en inputs, botón principal y botón de limpiar.
- El viewport no bloquea el zoom.
- `aria-label` en el botón de icono, con el SVG `aria-hidden`.

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 2.2.x: el HTML no declara límites de tiempo.
- 2.5.7: no hay arrastre.
- 3.3.8: no hay autenticación en esta pantalla.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG ni cambian el estado de aprobación. Si bloquean la aprobación general lo decide el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| 1 | Fraude y suplantación | `input#nombre` | `autocomplete="name"` pide al navegador el nombre **de la persona usuaria**, no del destinatario. El autorrelleno puede poner su propio nombre como beneficiario. | 🟡 2 · Moderado | Operativo o continuidad del servicio | Usar `autocomplete="off"` o un token propio del dominio (no estándar). 1.3.5 solo cubre datos de la propia persona. [rápido] |

**Pregunta abierta, no es hallazgo:** «Inmediata» viene marcada por defecto. Falta saber si tiene coste o diferencias de revocabilidad frente a la ordinaria. No se puede deducir del HTML.

## 5. No verificable
- **Comportamiento al pulsar «Continuar»**: validación, foco y anuncio de errores. No hay JavaScript. Hace falta probarlo en vivo.
- **Anuncio real** con NVDA, VoiceOver y TalkBack. Requiere tecnologías de apoyo.
- **Reflow a 320 px y espaciado de texto** (1.4.10, 1.4.12). `button.limpiar` usa `top:46px` fijo. Si la etiqueta ocupa dos líneas o crece el interlineado, el botón puede quedar fuera del input. Hay que probarlo renderizado.
- **Pasos siguientes**: resumen, autenticación reforzada, verificación del beneficiario y resultado. No se han entregado.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Con lector de pantalla**, rellenar el formulario: ¿se identifica el campo IBAN? ¿Se oye que el importe es erróneo y por qué?
- **Solo con teclado**: ¿se ve el foco en cada campo, en los radios y en «Borrar importe»? ¿Se llega a «Continuar»?
- **Con baja visión o daltonismo**: ¿se detecta el error del importe sin distinguir el rojo? ¿Se lee la ayuda de «Concepto»?
- **Con zoom al 200 % y a 320 px**: ¿el botón de borrar sigue dentro del campo importe?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Paso de revisión con importe, destinatario e IBAN antes de autorizar | 3.3.4 Prevención de errores (legales, financieros, datos) | Entregar el paso siguiente o confirmar que existe y es accesible. |
| Gestión del foco y anuncio de errores tras enviar | 3.3.1 · 4.1.3 Mensajes de estado | Entregar la versión con JS o probar en un entorno autorizado con datos sintéticos. |
| Renderizado a 320 px y con espaciado de texto ampliado | 1.4.10 · 1.4.12 | Capturas o prueba en navegador con zoom al 400 % y el bookmarklet de text spacing. |
| Verificación del beneficiario: resultados y cómo se comunican sin depender del color | 1.4.1 · 4.1.3 | Entregar la pantalla de resultado de la verificación. Su encaje regulatorio lo valida compliance. |
