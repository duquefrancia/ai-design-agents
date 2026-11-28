Tengo el HTML, los contrastes calculados y las referencias de banca. Redacto el informe.

# Auditoría de accesibilidad · Transferencia realizada (web)

## 1. Estado de aprobación
**Pendiente de verificación** · 🔴 4 · Crítico: 0 · 🟠 3 · Mayor: 0 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

**Motivo:** el código no tiene ningún incumplimiento A/AA confirmado. Falta evidencia esencial para una pantalla de resultado de pago: no sé cómo se llega a ella ni qué oye la persona usuaria al llegar (4.1.3 y 2.4.3). Tampoco puedo revisar el justificante PDF. La aprobación queda retenida hasta resolver la «Evidencia necesaria».

**Líneas rojas:** ninguna. Hay foco visible, el éxito no depende solo del color y no hay texto en imagen.

**Resumen:** el marcado es sólido. Hay `h1` y `h2`, landmarks, `dl` para el resumen, foco propio con contraste alto y objetivos de 44–48 px. El riesgo está en lo que el HTML no muestra: cómo se anuncia el resultado y si el justificante es accesible.

**Cumplimiento:** es un producto financiero. Se aplica la European Accessibility Act y la Ley 11/2023, con el detalle por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML + CSS en línea.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el resultado de una transferencia. No he recibido los pasos previos ni el PDF.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-resultado.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
No hay hallazgos. No he encontrado ningún incumplimiento A/AA en el código.

**Contrastes calculados con `scripts/contraste.py`:**

| Par | Ratio | Uso |
|---|---|---|
| `#1c1b19` / `#ffffff` | 17,21:1 | Texto de cuerpo |
| `#595959` / `#ffffff` | 7,00:1 | `dt` |
| `#0b3d6e` / `#ffffff` | 11,01:1 | Enlace, texto del botón, contorno de foco y cabecera |
| `#1c1b19` / `#e7f4ec` | 15,20:1 | Texto del aviso de estado |
| `#1f6b3f` / `#e7f4ec` | 5,74:1 | Icono y borde del aviso |
| `#ffffff` / `#1f6b3f` | 6,50:1 | Marca de verificación del icono |

**🟢 0 · Sin problemas detectados en el código:**
- **Contraste (1.4.3 y 1.4.11):** todos los pares de la tabla superan el mínimo.
- **Uso del color (1.4.1):** el éxito se dice con texto, en el `h1` y en el párrafo, no solo con el verde.
- **Foco visible (2.4.7):** `.btn` y `.link` tienen `:focus-visible` con un contorno de 3 px a 11:1 y `outline-offset`.
- **Tamaño del objetivo (2.5.8):** el botón mide 48 px de alto y el enlace 44 px.
- **Estructura (1.3.1 y 2.4.6):** `h1` → `h2`, `header` y `main`, y `dl/dt/dd` en el resumen.
- **Título e idioma (2.4.2 y 3.1.1):** `<title>` descriptivo y `lang="es"`.
- **Propósito del enlace (2.4.4):** el texto dice qué se descarga, en qué formato y cuánto pesa.
- **Teclado y nombre accesible (2.1.1, 4.1.2 y 2.5.3):** los controles son nativos (`button` y `a`) y su nombre coincide con el texto visible.

**No aplica:**
- **1.2.x:** no hay audio ni vídeo.
- **1.3.5, 3.3.1–3.3.4, 3.3.7 y 3.3.8:** esta pantalla no tiene campos ni autenticación.
- **2.5.1 y 2.5.7:** no hay gestos ni arrastre.
- **2.2.2 y 2.3.1:** no hay contenido en movimiento.
- **1.4.13:** no hay contenido que aparezca al pasar el ratón o al recibir el foco.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación. Si bloquean la aprobación general lo decide el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| 1 | Estados inciertos | `.estado p` | «Hemos enviado… El dinero llegará hoy.» afirma el abono al destinatario. No sé si el servicio lo confirma o si solo confirma que se ejecutó la orden. | 🟡 2 · Moderado | Económico | Pregunta abierta a negocio: ¿qué hito confirma el servicio? Si es la orden, decir «Hemos enviado la orden» y la fecha prevista sin prometerla. [medio] |
| 2 | Estados inciertos | Pantalla completa | Solo se entrega el estado de éxito. No se ven los estados de pendiente, rechazo ni resultado no confirmado. | ⚫ Sin evaluar | Operativo | Entregar esas variantes para auditarlas. |

## 5. No verificable
- **Anuncio del resultado (4.1.3).** `role="status"` envuelve contenido que ya está en el DOM al cargar. Si la pantalla es una página nueva, el anuncio viene del título y del `h1`, y la región no se anuncia. Si se inyecta sin recargar (SPA), depende del orden de inserción y del foco. Hace falta saber cómo se llega a la pantalla y probarlo con un lector.
- **Destino del foco al llegar (2.4.3).** Hace falta el mismo dato.
- **Acción de «Volver al inicio».** Es `type="button"` y no tiene ningún manejador en el HTML. No sé qué hace.
- **Accesibilidad del PDF (1.1.1, 1.3.1 y 1.3.2).** No me lo han entregado.
- **Zoom al 200 %, reflow a 320 px y espaciado de texto (1.4.4, 1.4.10 y 1.4.12).** El código no tiene alturas fijas que recorten ni `overflow: hidden`. Aun así, no lo he probado renderizado. Hay que vigilar el `dl` en dos columnas y el enlace, que mide unos 280 px en un hueco de 288 px.
- **Ayuda coherente y navegación coherente (3.2.6 y 3.2.3).** Hace falta el resto del flujo.
- **Foco no oculto (2.4.11).** No hay elementos fijos en el código. Hay que confirmarlo en la app real.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Con VoiceOver y NVDA, tras confirmar una transferencia de prueba:** ¿oye que se realizó, el importe y el destinatario sin buscarlo? ¿Dónde queda el foco?
- **Solo con teclado:** llegar a «Descargar justificante» y descargarlo. Abrir el PDF con un lector: ¿lee en orden importe, destinatario, fecha y referencia?
- **Con zoom al 200 % y ventana de 320 px:** ¿se lee el resumen sin scroll horizontal?

## 7. Evidencia necesaria

| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Cómo se presenta la pantalla tras confirmar: recarga o inyección en el DOM, y destino del foco | 4.1.3 · 2.4.3 | Que desarrollo lo documente y grabar la prueba con VoiceOver y NVDA en preproducción con datos sintéticos |
| El justificante PDF | 1.1.1 · 1.3.1 · 1.3.2 | Entregar el PDF y comprobar que está etiquetado, tiene orden de lectura e idioma declarado (PAC 2024 o lector) |
| Comportamiento de «Volver al inicio» | 2.4.3 · 3.2.2 | Entregar el manejador o la URL de destino y comprobar adónde va el foco |
| Render a 320 px y al 200 % | 1.4.4 · 1.4.10 · 1.4.12 | Capturas o una prueba en el navegador con el bookmarklet de espaciado de texto |

## 8. Observaciones
- **Referencia.** `dd.ref` usa grupos de cuatro cifras. Un lector puede leer «2026» como «dos mil veintiséis». Hay que comprobar cómo suena y valorar un botón «Copiar referencia». Buena práctica, no es incumplimiento.
- **Botón y enlace.** Si «Volver al inicio» lleva a una pantalla sin acceso al justificante, la persona lo pierde. Hay que confirmar con negocio que se puede recuperar desde los movimientos. Es una pregunta abierta, no una regla conocida.
