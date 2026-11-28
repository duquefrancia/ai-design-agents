He leído el código y calculado los contrastes con el script de la skill. Este es el informe.

# Auditoría de accesibilidad · Firma de operación (Banco Lumen, web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 4 · 🟡 2 · Moderado: 5 · ⚪ 1 · Leve: 1

**Motivo:** hay 11 incumplimientos A/AA confirmados y una línea roja.

**Línea roja: el campo del código no muestra el foco.** `input.code` tiene `outline:none` y ningún estilo alternativo. Es el único campo obligatorio de la firma.

**Resumen:**
- Con teclado no se ve dónde se escribe.
- Con lector de pantalla, el campo no tiene nombre.
- El error no dice qué ha fallado.
- El estado «Procesando» no se anuncia.
- Las instrucciones tienen un contraste de 2,07:1.

**Cumplimiento:** son hallazgos A/AA en un servicio bancario para consumidores, con riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle hay que confirmarlo con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS en línea. No hay JavaScript, salvo dos `onclick`.
- **Plataforma:** web móvil (`viewport` a ancho de dispositivo, `max-width:420px`).
- **Alcance:** una pantalla, la firma con código de un solo uso. No se han entregado ni la pantalla anterior (resumen) ni la posterior (resultado).
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-firma.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible | `input.code` | `outline:none` sin estilo de foco alternativo. El borde por defecto (#e3e3e3) tampoco cambia al recibir el foco | 🔴 4 · Crítico | Añadir `input.code:focus-visible{outline:2px solid #0b3d6e;outline-offset:2px}` o un equivalente con ≥3:1 sobre #fff [rápido] |
| 2 | 3.3.2 Etiquetas o instrucciones · 4.1.2 Nombre, función, valor | `input.code` | No tiene `<label>`, `aria-label` ni `aria-labelledby`. Solo `placeholder="······"`. El texto de ayuda (`p.help`) no está asociado | 🟠 3 · Mayor | Añadir `<label for="codigo">Código de firma</label>` visible y `aria-describedby` que apunte a `p.help`, al temporizador y al error [rápido] |
| 3 | 1.4.3 Contraste mínimo | `p.help` («Introduce el código…») | #b4b4b4 sobre #fff = **2,07:1**, a 13 px. Es la instrucción de la tarea | 🟠 3 · Mayor | Usar el token de texto secundario ≥4,5:1. #555 ya se usa en `.ref` (7,46:1) [rápido] |
| 4 | 3.3.1 Identificación de errores | `div.error` «Error 4012» | El texto no dice qué falla (código incorrecto, caducado, bloqueado…). No está asociado al campo ni hay `aria-invalid` | 🟠 3 · Mayor | Texto descriptivo, por ejemplo «El código no es correcto. Te quedan N intentos». Añadir `aria-invalid="true"` en el input y enlazar el error con `aria-describedby`. El texto final depende de reglas de negocio que no están en la entrada [medio] |
| 5 | 4.1.3 Mensajes de estado | `button.btn` | `onclick="this.textContent='Procesando...'"` cambia el texto sin `role="status"` ni región viva. Un lector de pantalla puede no anunciar que la firma está en curso | 🟠 3 · Mayor | Anunciar el estado en un contenedor `role="status"` que exista antes de inyectar el texto. Marcar el botón con `aria-disabled="true"` mientras se procesa [rápido] |
| 6 | 1.4.11 Contraste de elementos no textuales | `input.code` (borde) | #e3e3e3 sobre #fff = **1,28:1**. Es el único límite visible del campo | 🟡 2 · Moderado | Borde ≥3:1, por ejemplo #767676 [rápido] |
| 7 | 1.4.3 Contraste mínimo | `div.timer` «El código caduca en 0:45» | #999 sobre #fff = **2,85:1**, a 12 px | 🟡 2 · Moderado | Token ≥4,5:1 [rápido] |
| 8 | 1.4.3 Contraste mínimo | `a.link` «¿No has recibido el código?» | #8aa4c0 sobre #fff = **2,58:1**, a 12 px. Es la única vía de recuperación | 🟡 2 · Moderado | Token de enlace ≥4,5:1, por ejemplo #0b3d6e (11,01:1) [rápido] |
| 9 | 1.4.3 Contraste mínimo | `div.error` | #e53935 sobre #fff = **4,23:1**, a 12 px | 🟡 2 · Moderado | Token de error ≥4,5:1, por ejemplo #c62828 [rápido] |
| 10 | 4.1.2 Nombre, función, valor | `button.icon-btn` («←») | El nombre accesible es el carácter `&#8592;`. Se anuncia como «flecha izquierda» o de forma inconsistente, sin decir la función | 🟡 2 · Moderado | `aria-label="Volver"` y el carácter con `aria-hidden="true"` [rápido] |
| 11 | 3.1.1 Idioma de la página | `<html>` | Falta `lang` | ⚪ 1 · Leve | `<html lang="es">` [rápido] |

Los 11 hallazgos son [rápido] salvo el n.º 4 [medio].

**Comprobado sin hallazgo (🟢 0 · Sin problemas detectados):**
- **2.5.8 Tamaño del objetivo.** `.icon-btn` mide 20×20 px, pero cumple por la excepción de espaciado: no hay otro objetivo dentro del círculo de 24 px.
- **3.3.8 Autenticación accesible.** El campo no bloquea el pegado.
- **Contrastes que pasan:** blanco sobre #0b3d6e en la cabecera y en el botón (11,01:1) y `.ref` (7,46:1).

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 1.1.1: no hay imágenes.
- 2.5.7: no hay arrastre.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | 1 Fraude · 5 SCA | `div.box` | Se firma sin ver importe, destinatario ni la finalidad del código. Solo aparece una referencia de 19 dígitos | 🟠 3 · Mayor | Económico | Mostrar en texto el resumen de lo que se autoriza (importe y destinatario) y la finalidad del código. Confirmar el requisito con seguridad y compliance |
| R2 | 2 Estados inciertos | `button.btn` | Tras pulsar sigue activo: se puede volver a pulsar | 🟡 2 · Moderado | Operativo o continuidad del servicio | Bloquear la reactivación en la interfaz y pedir a desarrollo evidencia de protección frente a reintentos en el servicio |
| R3 | 4 Lenguaje | `div.error` | Un código interno sin acción posible | 🟡 2 · Moderado | Operativo o continuidad del servicio | Mensaje con causa y siguiente paso (cubierto en parte por el hallazgo 4) |

## 5. No verificable
- **Anuncio real en VoiceOver, TalkBack y NVDA.** Requiere una prueba en vivo.
- **Color del placeholder y anillos de foco por defecto** de `.btn`, `.icon-btn` y `.link`. Dependen del navegador. Hay que medirlos en un render real (2.4.7 y 1.4.11).
- **2.4.11 Foco no oscurecido.** La cabecera `sticky` podría tapar el elemento con foco al desplazarse. Requiere probarlo con zoom.
- **1.4.10 Reflow y 1.4.4 Redimensionar texto.** Por el CSS parecen viables, pero hay que comprobarlo a 320 px y con zoom al 200 %.
- **Si el error se inyecta dinámicamente.** En el HTML ya viene presente al cargar. Si llega tras enviar, también aplica 4.1.3.
- **3.3.7 Entrada redundante.** Depende del flujo completo, que no se ha entregado.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Firmar solo con teclado:** ¿se ve el foco en el campo, en «Firmar» y en el enlace?
- **Con lector de pantalla:** ¿oye qué campo es, a qué móvil llegó el código, el tiempo restante, el error y el estado «Procesando», y después el resultado?
- **Con zoom al 200 % y a 320 px:** ¿siguen visibles el temporizador y el enlace de reenvío sin desplazamiento horizontal?
- **Persona mayor o con poca soltura digital:** ante «Error 4012», ¿sabe qué hacer?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Si el temporizador avanza y qué pasa a 0:00. Si se puede pedir otro código sin perder la operación (`a.link` tiene `href="#"`) | 2.2.1 Tiempo ajustable | Entregar el comportamiento implementado. Documentar si se aplica la excepción de seguridad al token. Implementar «Reenviar código» que conserve el contexto |
| Pantalla anterior con el resumen revisable y posibilidad de corregir o cancelar | 3.3.4 Prevención de errores | Entregar el paso de confirmación previo para auditarlo |
| Pantalla de resultado (éxito, rechazo, sin confirmar) y su anuncio | 4.1.3 Mensajes de estado · 2.4.3 Orden del foco | Entregar la pantalla de resultado y probarla con lector de pantalla en preproducción, con datos sintéticos |

## 8. Observaciones
- **`input.code`:** añadir `autocomplete="one-time-code"` e `inputmode="numeric"`. Facilita el autorrelleno y el teclado numérico.
- **`input.code`:** con `maxlength="6"`, si se pega «123 456» el código se corta. Hay que normalizar los espacios.
- **`div.ref`:** agrupar los 19 dígitos (por ejemplo, de 4 en 4). Así se leen y se comparan mejor, también con lector de pantalla.
- **Estructura:** no hay `h1`, la página empieza en `h2`. La cabecera es un `div`; usar `<header>`, y `<title>` más específico («Firma de operación · Banco Lumen»).
- **`.icon-btn`:** 20×20 px está por debajo de los 44×44 pt de Apple HIG si la pantalla va dentro de una app iOS. Ampliar el área táctil.
