# Auditoría de accesibilidad · Firma de operación (Banco Lumen, web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 6 · 🟡 2 · Moderado: 3 · ⚪ 1 · Leve: 1

**Motivo:** 11 incumplimientos A/AA confirmados y una línea roja.

**Línea roja: el foco del campo del código no se ve.** `input.code` tiene `outline:none` y no hay ningún estilo de foco que lo sustituya.

**Resumen:** quien usa teclado no ve dónde está al escribir el código. Quien usa lector de pantalla oye un campo sin nombre y un error que no explica nada («Error 4012»). Además, al pulsar «Firmar» no oye que la operación se está procesando. Casi todos los textos secundarios no llegan al contraste mínimo.

**Cumplimiento:** los hallazgos AA suponen un riesgo bajo la Ley Europea de Accesibilidad (EAA) y la Ley 11/2023. El alcance concreto está por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS en línea. Se puede comprobar el marcado, los estilos y los nombres accesibles. No se puede comprobar cómo funciona con tecnologías de apoyo.
- **Plataforma:** web (WCAG 2.2 AA).
- **Alcance:** 1 pantalla, en su estado de error (`input.code.err` y `div.error` visibles). Es una firma de operación con código de un solo uso y tiene consecuencia económica, así que se aplicaron los criterios de producto regulado.
- **Trazabilidad:** 2026-11-25 · skill auditing-accessibility 0.8.0 · `pantallas/pantalla-firma.html` · responsable: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible (AA) | `input.code` | `outline:none` sin `:focus` ni `:focus-visible` alternativo. Es el único campo de un paso obligatorio | 🔴 4 · Crítico | Quitar `outline:none` o añadir `:focus-visible` con un contorno de 2 px y al menos 3:1 sobre `#fff` (p. ej. `#0b3d6e`) [rápido] |
| 2 | 3.3.2 Etiquetas o instrucciones (A) · 1.3.1 Información y relaciones (A) · 4.1.2 Nombre, función, valor (A) | `input.code` | Sin `<label>`, sin `aria-label` y sin `aria-describedby`. Lo único que lo identifica es el placeholder `······`. El texto `p.help` no está asociado al campo | 🟠 3 · Mayor | Añadir `<label for="codigo">Código de firma</label>` visible y asociar `p.help` y `.timer` con `aria-describedby` [rápido] |
| 3 | 3.3.1 Identificación de errores (A) · 3.3.3 Sugerencias ante errores (AA) | `div.error` «Error 4012» | El mensaje no dice qué ha fallado ni qué hacer. No está asociado al campo y falta `aria-invalid` | 🟠 3 · Mayor | Usar un texto que diga qué ha pasado y qué hacer (p. ej. «El código no es correcto. Revísalo o pide uno nuevo»). Añadir `aria-invalid="true"` y enlazar el error con `aria-describedby`. El texto concreto de cada código de error es una pregunta abierta para negocio [medio] |
| 4 | 4.1.3 Mensajes de estado (AA) | `button.btn` (onclick) | `this.textContent='Procesando...'` cambia el texto del botón sin `role="status"`. El lector puede no anunciarlo y la persona no sabe si se ha firmado | 🟠 3 · Mayor | Poner el estado en un contenedor con `role="status"` que ya exista en la página. Marcar el botón con `aria-disabled="true"` mientras se procesa [rápido] |
| 5 | 1.4.3 Contraste mínimo (AA) | `p.help` (instrucción) | `#b4b4b4` sobre `#fff` = **2,07:1** a 13 px | 🟠 3 · Mayor | Usar el token semántico de texto secundario con al menos 4,5:1 (`#555` da 7,46:1, ya se usa en `.ref`) [rápido] |
| 6 | 1.4.3 Contraste mínimo (AA) | `div.timer` | `#999` sobre `#fff` = **2,85:1** a 12 px. Es un dato decisivo: la caducidad | 🟠 3 · Mayor | Usar el mismo token de texto secundario con al menos 4,5:1 [rápido] |
| 7 | 1.4.3 Contraste mínimo (AA) | `a.link` «¿No has recibido el código?» | `#8aa4c0` sobre `#fff` = **2,58:1** a 12 px. Es la vía para recuperar el código | 🟠 3 · Mayor | Usar el token de enlace con al menos 4,5:1 y mantener el subrayado [rápido] |
| 8 | 1.4.3 Contraste mínimo (AA) | `div.error` | `#e53935` sobre `#fff` = **4,23:1** a 12 px | 🟡 2 · Moderado | Usar el token de texto de error con al menos 4,5:1 [rápido] |
| 9 | 1.4.11 Contraste sin texto (AA) | `input.code` (borde en estado normal) | `#e3e3e3` sobre `#fff` = **1,28:1**. El límite del campo casi no se ve. En el estado de error, el borde `#e53935` sí pasa: 4,23:1 | 🟡 2 · Moderado | Usar el token de borde de campo con al menos 3:1 [rápido] |
| 10 | 1.1.1 Contenido no textual (A) · 2.4.6 Encabezados y etiquetas (AA) | `button.icon-btn` «←» | El nombre accesible es el carácter «←», que se lee como «flecha izquierda» y no dice para qué sirve | 🟡 2 · Moderado | Añadir `aria-label="Volver"` y marcar el símbolo con `aria-hidden="true"` [rápido] |
| 11 | 3.1.1 Idioma de la página (A) | `<html>` | Falta `lang` | ⚪ 1 · Leve | `<html lang="es">` [rápido] |

**Sin problemas detectados:**
- 🟢 0 · 1.4.1 Uso del color: el error tiene texto además del borde rojo.
- 🟢 0 · 3.3.8 Autenticación accesible (mínimo): no se bloquea el pegado.
- 🟢 0 · 2.5.8 Tamaño del objetivo (mínimo): el `.icon-btn` mide 20×20 px, pero cumple por la excepción de espaciado porque no tiene otro objetivo a menos de 24 px.

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 2.5.1 y 2.5.7: no hay gestos ni arrastre.
- 3.3.7 Entrada redundante: solo hay un campo y no se repiten datos.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Fraude y autenticación reforzada | `h2` + `div.ref` | Solo se ve una referencia de 19 dígitos. No aparecen el importe, el destinatario ni para qué sirve el código. Se firma sin saber qué se autoriza | 🟠 3 · Mayor | Económico · Legal o normativo [legal] | Mostrar en texto, antes del campo, el importe, el destinatario y el tipo de operación. Compliance debe confirmar el vínculo con importe y beneficiario que exige PSD2 |
| R2 | Estados inciertos | `button.btn` | El botón sigue activo tras pulsarlo y la pantalla no muestra ningún resultado. Riesgo de firmar dos veces | 🟠 3 · Mayor | Económico · Operativo | Impedir la doble activación y pedir a desarrollo pruebas de que el servicio no duplica la operación si se reintenta |

## 5. No verificable
- **Comportamiento real con NVDA, VoiceOver o TalkBack:** hace falta probarlo en vivo.
- **Contraste del foco por defecto** en `button.btn` y `.icon-btn` sobre `#0b3d6e`: depende del navegador. Hay que probarlo en los navegadores del alcance.
- **Contraste del placeholder:** no tiene color declarado y depende del navegador.
- **Reflow a 320 px, zoom al 200 % y espaciado de texto** (1.4.10, 1.4.4 y 1.4.12): la cabecera tiene una altura fija de 56 px y podría recortar el texto. Hay que comprobarlo renderizado.
- **Foco tapado por la cabecera fija** (2.4.11): depende del scroll real.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Solo con teclado:** escribir el código y firmar. ¿Se ve el foco en el campo?
- **Con lector de pantalla:** ¿se entiende qué código pedir y qué operación se firma? ¿Se oye el error y qué hacer? ¿Se oye «Procesando» y después el resultado?
- **Con zoom al 200 % y personas mayores:** ¿se puede leer el temporizador y pedir otro código antes de que caduque, en 45 s?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Qué pasa cuando el temporizador llega a 0. Si el texto «0:45» se actualiza y cómo se anuncia. Qué hace el enlace «¿No has recibido el código?» (ahora `href="#"`) | 2.2.1 Tiempo ajustable (A) | Entregar la lógica del temporizador y del reenvío. Si no se puede pedir otro código ni ampliar el tiempo, el hallazgo es 🟠 3 · Mayor |
| Pantalla anterior con el resumen de la operación | 3.3.4 Prevención de errores (AA) | Entregar el paso de revisión. Si no existe, firmar sin revisión incumple 3.3.4 |
| Pantalla o estado de resultado tras «Firmar» (éxito, rechazo, sin conexión) | 4.1.3 (AA) · 3.3.1 (A) | Entregar los estados de resultado y probarlos con lector de pantalla |
| Pantalla renderizada a 320 px, al 200 % y con espaciado de texto | 1.4.10 · 1.4.4 · 1.4.12 (AA) | Capturas o prueba en navegador |

## 8. Observaciones
- **Botón «Volver»:** subir el área táctil de `.icon-btn` a 44×44 px (2.5.5, AAA; HIG en iOS).
- **Campo del código:** añadir `autocomplete="one-time-code"` e `inputmode="numeric"` para facilitar el autorrelleno y el teclado numérico.
- **Texto «terminado en \*\*47»:** el lector dice «asterisco asterisco». Mejor «terminado en 47».
- **Título de la página:** `<title>Firma</title>` → «Firma de operación · Banco Lumen».
- **Estructura:** la pantalla no tiene `h1` y la cabecera es un `div`. Mejor un `<header>` y un `h1`.

---

Solo he hecho la evaluación: no he guardado ningún informe ni hecho commit.
