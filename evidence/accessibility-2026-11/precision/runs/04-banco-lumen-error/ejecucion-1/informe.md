Ya tengo el código y los contrastes calculados. Redacto el informe.

# Auditoría de accesibilidad · Error de transferencia, Banco Lumen (web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 2 · 🟠 3 · Mayor: 1 · 🟡 2 · Moderado: 1 · ⚪ 1 · Leve: 0

**Motivo:** hay 4 incumplimientos A/AA confirmados en el código y una línea roja.

**Línea roja: foco invisible.** El botón «Reintentar la transferencia» tiene `.btn-reintentar:focus{outline:none;box-shadow:none}` y no tiene estilo alternativo. Es la acción principal de la pantalla.

**Resumen:**
- Quien navega con teclado no ve el foco en «Reintentar».
- Quien tiene baja visión lee con dificultad el aviso que explica qué pasó («No se ha enviado dinero»).
- El lector de pantalla no anuncia el nombre del campo del código.

**Cumplimiento:** en un banco real, los hallazgos AA supondrían un riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle lo confirmaría compliance. Banco Lumen es ficticio.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML + CSS en línea.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el estado de error por código caducado del flujo de transferencia. No se han entregado los pasos anterior y posterior.
- **Trazabilidad:** fecha 2026-11-20 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/04-banco-lumen-error.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible (AA) | `button.btn-reintentar`, «Reintentar la transferencia» | Línea 23: `outline:none`. Línea 24: `:focus{outline:none;box-shadow:none}`. La regla `:focus-visible` de la línea 29 no incluye este botón. | 🔴 4 · Crítico (ancla: foco invisible en paso obligatorio) | Quitar las líneas 23 y 24. Añadir `.btn-reintentar:focus-visible{outline:3px solid var(--bl-color-brand);outline-offset:3px}`. El contorno #0b3d6e sobre #ffffff da 11,01:1. [rápido] |
| 2 | 1.4.3 Contraste mínimo (AA) | `.aviso p`: «El código de verificación ha caducado. No se ha enviado dinero…» | Texto #e57373 sobre #fdecea a 16 px y peso normal: **2,61:1**. El mínimo es 4,5:1. Además el color está fijo en el código, no viene de un token. | 🔴 4 · Crítico (ancla Mayor + escalado) | Usar `color:var(--bl-color-text)` (#1c1b19) o `var(--bl-color-danger)` (#b3261e sobre #fdecea: 5,72:1). Eliminar el valor fijo. [rápido] |
| 3 | 1.3.1 Información y relaciones (A) · 4.1.2 Nombre, función y valor (A) | `<label for="cod">` y `<input id="codigo">` | El `for` apunta a un id que no existe. El campo se queda sin nombre accesible: el lector anuncia solo «campo de texto». Hacer clic en la etiqueta tampoco lleva el foco al campo. | 🟠 3 · Mayor (ancla: label ausente en el formulario del flujo principal) | Cambiar a `for="codigo"`. [rápido] |
| 4 | 2.5.8 Tamaño del objetivo (mínimo) (AA) | `.ayuda a.icono`: «Llamar a atención al cliente» y «Abrir el chat de ayuda» | Cada enlace mide 18×18 px, con `gap:2px`. Los centros están a 20 px. Los círculos de 24 px se solapan, así que no se cumple la excepción por espaciado. | 🟡 2 · Moderado | Dar a cada enlace al menos 24×24 px (en táctil, mejor 44×44) y un espacio ≥ 8 px. Añadir texto visible («Llamar», «Chat») junto al icono. [rápido] |

**Cadena de escalado del #2.** El texto ilegible es el único sitio de la pantalla que dice que no se ha enviado dinero y qué hacer. Si no se lee, la persona no sabe si se envió o no, y puede repetir la operación o abandonarla. La baja visión afecta de forma desproporcionada a personas mayores, y esta pantalla aparece en un momento de estrés. Por eso sube de 🟠 3 a 🔴 4.

**Comprobado sin problemas (🟢 0):**
- `lang="es"`.
- El `<title>` describe el error.
- Jerarquía h1 → h2 correcta.
- El icono del aviso tiene `aria-hidden` y el error también va en texto, no solo en color (1.4.1).
- Los enlaces-icono tienen `aria-label`.
- Los botones y el campo miden 48 px de alto.
- El borde del campo da 4,54:1 y el del botón secundario 11,01:1.
- La cabecera da 11,01:1.
- El foco del campo, de «Cancelar» y de los enlaces está definido en `:focus-visible`.
- No se bloquea el pegado y el campo tiene `autocomplete="one-time-code"` (3.3.8).
- El orden del DOM sigue el de la tarea.
- No hay alturas fijas que rompan el espaciado de texto (1.4.12).

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 2.5.7: no hay arrastre.
- 1.3.5: `one-time-code` no está en la lista de propósitos de WCAG.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Autenticación reforzada | Aviso «Pide un código nuevo» y la etiqueta «Código de verificación nuevo» | El texto pide solicitar un código, pero la pantalla no tiene ningún control para hacerlo. No se sabe si el código nuevo se envía solo. | 🟠 3 · Mayor | Operativo o continuidad del servicio | Añadir el botón «Enviar código nuevo» con confirmación accesible del envío (`role="status"`). Si el envío es automático, decirlo en el aviso. [medio] |
| R2 | Estados inciertos / fraude | «Reintentar la transferencia» | La pantalla no muestra importe, destinatario ni cuenta de destino antes de reintentar. | 🟠 3 · Mayor | Económico | Mostrar en texto el resumen de la operación junto al botón, o llevar a la pantalla de revisión antes de firmar. [medio] |

## 5. No verificable
- **Anuncio real de `role="alert"` al cargar la página.** Muchos lectores no anuncian una alerta que ya está en el DOM al cargar. Hace falta una prueba con NVDA, JAWS y VoiceOver. Si el error llega por navegación a página nueva, el título y el h1 cubren el contexto.
- **Comportamiento de «Reintentar» y «Cancelar».** Los botones son `type="button"` sin script. No se sabe si llevan a revisión o confirmación (3.3.4), ni si se protege la doble activación.
- **Caducidad del código.** No se sabe si se avisó antes de que caducara ni si se pudo ampliar el tiempo (2.2.1). El paso anterior no se ha entregado.
- **Reflow a 320 px, zoom 200 % y modo oscuro.** El CSS no indica problemas, pero no se ha renderizado.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Solo con teclado:** introducir el código y reintentar. ¿Ve dónde está el foco al llegar a «Reintentar»?
- **Con lector de pantalla:** al llegar a la pantalla, ¿oye que no se ha enviado dinero? ¿Oye el nombre del campo y el formato de 6 cifras?
- **Con baja visión o lupa:** ¿lee el aviso sin ampliar el contraste? ¿Encuentra cómo pedir un código nuevo?
- **Con táctil y temblor o motricidad fina:** ¿activa «Llamar» o «Chat» sin pulsar el otro por error?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Pantalla o paso al que lleva «Reintentar», con resumen y confirmación | 3.3.4 Prevención de errores (legales, financieros, datos) | Entregar el paso siguiente o el prototipo navegable. |
| Paso de introducción del código original y su tiempo de caducidad | 2.2.1 Tiempo ajustable | Entregar el paso anterior y la regla de caducidad, o documentar la excepción por seguridad. |
| Mecanismo para pedir un código nuevo | 3.3.8 Autenticación accesible · 2.2.1 | Implementar el control o documentar el envío automático. |
| Anuncio del aviso al cargar | 4.1.3 Mensajes de estado | Probar con lector en navegador real y registrar versión, fecha y resultado. |

## 8. Observaciones
- **Ayuda solo con icono** (`.ayuda`). El nombre accesible es correcto, pero un icono sin texto visible cuesta más de reconocer. Mejora: añadir texto visible.

---

Los cuatro hallazgos se corrigen con cambios de CSS o de atributos, todos [rápido]. Ninguno se da por cerrado sin re-test.
