# Auditoría de accesibilidad · Firma de operación (Banco Lumen, web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 5 · 🟡 2 · Moderado: 4 · ⚪ 1 · Leve: 1

**Motivo:** hay 11 incumplimientos A/AA confirmados y una línea roja.

**Línea roja: foco invisible.** El campo del código tiene `input.code { outline:none }` y ningún estilo de foco que lo sustituya.

**Resumen:** con teclado no se ve dónde está el foco en el único campo de la tarea. Con lector de pantalla, ese campo no tiene nombre. El error «Error 4012» no dice qué pasó ni qué hacer. Además, cuatro textos que importan para completar la tarea no tienen contraste suficiente.

**Cumplimiento:** como es un producto bancario, los hallazgos AA suponen un riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle hay que confirmarlo con Compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS en línea. Permite comprobar marcado, estilos, nombres accesibles y foco declarado. No permite comprobar cómo funciona con tecnologías de apoyo.
- **Plataforma:** web.
- **Alcance:** una pantalla, `pantallas/pantalla-firma.html`. Es el paso de firma con código de un solo uso (OTP). No se han entregado ni la pantalla anterior ni la de resultado.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-firma.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
Contrastes calculados con `scripts/contraste.py`.

| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible | `input.code` | `outline:none` sin `:focus`/`:focus-visible` alternativo. Es el único campo del paso obligatorio. | 🔴 4 · Crítico | Añadir `input.code:focus-visible { outline:2px solid #0b3d6e; outline-offset:2px }` o un token de foco ≥3:1 sobre #ffffff [rápido] |
| 2 | 1.3.1 Info y relaciones · 3.3.2 Etiquetas o instrucciones · 4.1.2 Nombre, función, valor | `input.code` | Sin `<label>` ni `aria-label`. El único texto es `placeholder="······"`, y el lector lo lee como puntos o no lo lee. La instrucción `p.help` no está asociada al campo. | 🟠 3 · Mayor | `<label for="otp">Código de firma</label>` visible y `aria-describedby="otp-help otp-timer otp-error"` [rápido] |
| 3 | 3.3.1 Identificación de errores (A) | `div.error` «Error 4012» | El texto no describe el error ni cómo corregirlo. No está asociado al campo, y el campo no tiene `aria-invalid`. | 🟠 3 · Mayor | Usar un mensaje en texto claro («El código no es correcto. Revísalo o pide uno nuevo»), `aria-invalid="true"` en el campo y enlace por `aria-describedby`. El código interno puede ir aparte [rápido] |
| 4 | 1.4.3 Contraste mínimo | `p.help` | #b4b4b4 sobre #ffffff = 2,07:1 a 13 px. Es la instrucción de la tarea (dónde llega el código). | 🟠 3 · Mayor | Usar el token de texto secundario ≥4,5:1 (p. ej. el #555 que ya usa `.ref`, 7,46:1) [rápido] |
| 5 | 1.4.3 Contraste mínimo | `div.timer` | #999999 sobre #ffffff = 2,85:1 a 12 px. Dice cuándo caduca el código. | 🟠 3 · Mayor | Usar un token ≥4,5:1 [rápido] |
| 6 | 1.4.3 Contraste mínimo | `a.link` «¿No has recibido el código?» | #8aa4c0 sobre #ffffff = 2,58:1 a 12 px. Es la única vía para recuperarse si no llega el código. | 🟠 3 · Mayor | Usar el token de enlace ≥4,5:1 (p. ej. #0b3d6e, 11,01:1) [rápido] |
| 7 | 1.4.3 Contraste mínimo | `div.error` | #e53935 sobre #ffffff = 4,23:1 a 12 px | 🟡 2 · Moderado | Usar el token de error ≥4,5:1 (rojo más oscuro) [rápido] |
| 8 | 1.4.11 Contraste sin texto | `input.code` sin `.err` | Borde #e3e3e3 sobre #ffffff = 1,28:1. No se ve el límite del campo. | 🟡 2 · Moderado | Usar un borde de campo ≥3:1 sobre el fondo [rápido] |
| 9 | 4.1.2 Nombre, función, valor | `button.icon-btn` «&#8592;» | El nombre accesible es la flecha. Según el lector, dice «flecha izquierda» o nada. | 🟡 2 · Moderado | `aria-label="Volver"`; marcar la flecha con `aria-hidden="true"` [rápido] |
| 10 | 4.1.3 Mensajes de estado | `button.btn` | `onclick` cambia el texto a «Procesando...» sin región `role="status"`. Puede no anunciarse. | 🟡 2 · Moderado | Añadir un contenedor `role="status"` que reciba «Procesando la firma…» [rápido] |
| 11 | 3.1.1 Idioma de la página | `<html>` | Sin atributo `lang` | ⚪ 1 · Leve | `<html lang="es">` [rápido] |

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 1.3.5: «one-time-code» no está entre los propósitos de entrada de WCAG.
- 2.5.7: no hay arrastre.

**Revisado sin hallazgos:**
- 🟢 0 · Contraste de `.ref` (7,46:1), del texto principal (15,91:1) y del botón «Firmar» (11,01:1).
- 🟢 0 · 1.4.1: el error no depende solo del color, porque hay texto.
- 🟢 0 · 2.5.8: el botón atrás mide 20×20 px, pero cumple por la excepción de espaciado.
- 🟢 0 · 3.3.8: el pegado no está bloqueado en el código entregado.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG ni cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Fraude y suplantación | `div.box` | Se firma viendo solo una referencia de 19 dígitos. No aparecen importe, destinatario ni tipo de operación. | 🟠 3 · Mayor (🔴 4 · Crítico si no hay un resumen accesible antes de firmar) | Económico | Mostrar en texto qué se firma: importe, destinatario y concepto [medio] |
| R2 | Fraude y suplantación | `p.help` | El texto no dice para qué sirve el código («para firmar esta transferencia de X €»). | 🟡 2 · Moderado | Económico | Indicar la finalidad del código y avisar de no compartirlo [rápido] |
| R3 | Estados inciertos | `button.btn` | Tras pulsar no se desactiva ni hay control de doble envío. No se sabe qué pasa después. | 🟡 2 · Moderado | Operativo o continuidad del servicio | Desactivar durante el envío y pedir evidencia de idempotencia en el servicio [medio] |
| R4 | Lenguaje del sector | `div.error` | Un código interno («4012») no permite saber qué hacer. | 🟡 2 · Moderado | Operativo o continuidad del servicio | Ya se cubre con el arreglo del hallazgo 3 |

## 5. No verificable
- **Anuncio real con NVDA, VoiceOver o TalkBack.** Requiere probarlo en vivo.
- **Comportamiento del contador de 0:45.** No hay script. No se sabe si se actualiza, si se anuncia ni qué ocurre al caducar.
- **Qué hace `a.link` (`href="#"`).** No se sabe si reenvía el código, si avisa del reenvío ni si reinicia el plazo.
- **Pantalla anterior, de revisión.** Hace falta para 3.3.4 y para el riesgo R1.
- **Pantalla de resultado de la firma.** Hace falta para 4.1.3 y para saber si queda claro que la firma se hizo.
- **Visibilidad del foco por defecto del navegador** en `button.icon-btn` (fondo #0b3d6e) y en `button.btn`. Depende del navegador.
- **2.4.11 Foco no tapado.** La cabecera `sticky` podría tapar el foco al hacer scroll con zoom. Requiere probarlo con zoom al 200 % y en 320 px.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Firmar solo con teclado:** ¿se ve siempre el foco? ¿Se llega a «¿No has recibido el código?»?
- **Con lector de pantalla:** ¿se oye el nombre del campo, la instrucción, el tiempo que queda y el error al llegar al campo? ¿Se oyen el procesamiento y el resultado?
- **Pegar el código desde el SMS y usar el autorrelleno en iOS y Android.**
- **Con zoom al 200 % y con baja visión:** ¿se leen el contador, el error y el enlace de reenvío?
- **Dejar que caduque el código con una persona que va más despacio:** ¿puede pedir otro sin perder la operación?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Qué pasa cuando el contador llega a 0:00 y si se puede pedir otro código o ampliar el plazo | 2.2.1 Tiempo ajustable | Comportamiento del contador y del reenvío. Si se alega la excepción de seguridad, documentarla |
| Pantalla de revisión previa con importe y destinatario | 3.3.4 Prevención de errores (legales, financieros, datos) | Entregar el paso anterior del flujo |
| Pantalla o mensaje de resultado de la firma | 4.1.3 Mensajes de estado | Entregar la pantalla de resultado o el mecanismo que lo anuncia |
| Destino real de `a.link` | 2.1.1 Teclado · 4.1.3 Mensajes de estado | Implementar el reenvío y confirmar que se anuncia |

## 8. Observaciones
- **Autorrelleno del código** (`input.code`): añadir `autocomplete="one-time-code"` e `inputmode="numeric"` para facilitar el autorrelleno y mostrar el teclado numérico.
- **Título de la página** (`<title>`): «Firma» es poco preciso. Mejor «Firma de operación · Banco Lumen».
- **Encabezados** (`div.top`): no hay `h1`. Poner el nombre o el título de la tarea como `h1` y la cabecera como `<header>`.
- **Número de móvil** (`p.help`): «**47» se lee como «asterisco asterisco 47». Mejor «el móvil que termina en 47».
- **Referencia** (`div.ref`): 19 dígitos seguidos se leen mal. Agruparlos visualmente o permitir copiarlos.
