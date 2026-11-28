# Auditoría de accesibilidad · Firma de operación (`pantallas/pantalla-firma.html`)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 6 · 🟡 2 · Moderado: 3 · ⚪ 1 · Leve: 1

**Motivo:** hay 11 incumplimientos A/AA confirmados y una línea roja.

**Línea roja: foco invisible.** `input.code` tiene `outline:none` y no hay ningún estilo `:focus` que lo sustituya. Es el único campo de un paso obligatorio.

**Resumen:** con teclado no se ve cuándo el campo del código tiene el foco. Con lector de pantalla el campo no tiene nombre y el error dice solo «Error 4012». El texto de ayuda, el temporizador y el enlace de reenvío no tienen contraste suficiente. El aviso «Procesando…» no se anuncia.

**Cumplimiento:** la pantalla tiene incumplimientos AA en un servicio bancario de firma. Eso supone riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle está por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS en línea. Permite revisar el marcado, los estilos, los nombres accesibles y el foco declarado. No permite ver cómo se comporta con tecnologías de apoyo.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el paso de firma con código de un solo uso. No se han entregado ni el paso anterior (resumen de la operación) ni el siguiente (resultado).
- **Cobertura:** Parcialmente evaluado. Lo que falta está en las secciones 5 y 7.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-firma.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible | `input.code` | `outline:none` sin `:focus` ni `:focus-visible` que lo sustituya. Al recibir el foco, el borde sigue igual (`#e3e3e3`, o `#e53935` con `.err`). | 🔴 4 · Crítico (línea roja) | Quitar `outline:none` o añadir `:focus-visible` con un contorno de 2 px o más y contraste de 3:1 o más frente al blanco y frente al borde de error. [rápido] |
| 2 | 3.3.2 Etiquetas o instrucciones · 4.1.2 Nombre, función, valor · 1.3.1 Información y relaciones | `input.code` | No tiene `<label>`, `aria-label` ni `aria-labelledby`. El placeholder `······` no le da nombre. El texto `.help` no está asociado al campo. | 🟠 3 · Mayor | Añadir `<label for="codigo">Código de firma</label>` visible y `aria-describedby` que apunte a `.help` y `.timer`. [rápido] |
| 3 | 1.4.3 Contraste mínimo | `p.help` («Introduce el código…») | `#b4b4b4` sobre `#ffffff` = 2,07:1 a 13 px. Es la instrucción de la tarea. | 🟠 3 · Mayor | Usar el token de texto secundario con 4,5:1 o más (como `#555`, que da 7,46:1). [rápido] |
| 4 | 1.4.3 Contraste mínimo | `div.timer` («El código caduca en 0:45») | `#999999` sobre `#ffffff` = 2,85:1 a 12 px. Indica cuánto tiempo queda. | 🟠 3 · Mayor | Usar un token de 4,5:1 o más y subir el tamaño a 14 px o más. [rápido] |
| 5 | 1.4.3 Contraste mínimo | `a.link` («¿No has recibido el código?») | `#8aa4c0` sobre `#ffffff` = 2,58:1 a 12 px. Es la única vía para recuperar el código. | 🟠 3 · Mayor | Usar el token de enlace con 4,5:1 o más, subrayado y 14 px o más. [rápido] |
| 6 | 3.3.1 Identificación de errores · 3.3.3 Sugerencias ante errores | `div.error` («Error 4012») | El texto no dice qué ha fallado ni cómo corregirlo. Tampoco está asociado al campo: no hay `aria-invalid` ni `aria-describedby`. | 🟠 3 · Mayor | Escribir qué pasó y qué hacer («El código no es correcto. Revísalo o pide uno nuevo»). Añadir `aria-invalid="true"` y `aria-describedby` en el input. El código interno, si hace falta, va como referencia secundaria. [medio] |
| 7 | 4.1.3 Mensajes de estado | `button.btn` (`onclick="this.textContent='Procesando...'"`) | El cambio a «Procesando…» no está en ninguna región viva y no hay mecanismo para anunciar el resultado. | 🟠 3 · Mayor | Anunciar «Procesando firma» en un contenedor con `role="status"`. Definir cómo se comunican el éxito, el rechazo y el resultado no confirmado. [medio] |
| 8 | 1.4.3 Contraste mínimo | `div.error` | `#e53935` sobre `#ffffff` = 4,23:1 a 12 px. | 🟡 2 · Moderado | Usar un token de error con 4,5:1 o más y añadir un icono con texto alternativo. [rápido] |
| 9 | 1.4.11 Contraste no textual | `input.code` sin `.err` | El borde `#e3e3e3` sobre `#ffffff` da 1,28:1. Es lo único que delimita el campo. Con `.err`, `#e53935` da 4,23:1 y sí pasa. | 🟡 2 · Moderado | Usar un token de borde de campo con 3:1 o más. [rápido] |
| 10 | 2.4.6 Encabezados y etiquetas · 4.1.2 Nombre, función, valor | `button.icon-btn` (`&#8592;`) | El nombre accesible es el carácter «←» y no dice qué hace el botón. Cómo lo lee cada lector no es verificable con esta entrada. | 🟡 2 · Moderado | Añadir `aria-label="Volver"` y marcar la flecha con `aria-hidden="true"`. [rápido] |
| 11 | 3.1.1 Idioma de la página | `<html>` | No tiene atributo `lang`. | ⚪ 1 · Leve | Poner `<html lang="es">`. [rápido] |

**No aplica:**
- 1.2.1–1.2.5: no hay audio ni vídeo.
- 1.4.2: no hay audio automático.
- 2.3.1: no hay animación.
- 2.1.4: no hay atajos de teclado.
- 2.5.1, 2.5.4 y 2.5.7: no hay gestos, movimiento ni arrastre.

**🟢 0 · Sin problemas detectados (en el código):**
- Contraste de `.ref` (`#555`, 7,46:1), del texto base (`#222`, 15,91:1) y de la cabecera y el botón (`#fff` sobre `#0b3d6e`, 11,01:1).
- Los controles son nativos (`button`, `input`, `a`), así que se alcanzan con teclado.
- 2.5.8: `.icon-btn` mide 20×20 px. Cumple por la excepción de espaciado, porque no hay otro objetivo en un radio de 24 px.
- 3.3.8: ningún script bloquea el pegado.
- 1.3.4: el CSS no fija la orientación.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Fraude y SCA | Pantalla completa | Se firma viendo solo una referencia de 19 dígitos. No hay importe, destinatario ni tipo de operación. | 🟠 3 · Mayor | Económico · Legal o normativo [legal] | Mostrar en texto el resumen de lo que se firma (importe, destinatario, concepto). Que compliance confirme si aplica la vinculación a importe y beneficiario de PSD2. [medio] |
| R2 | Estados inciertos | `button.btn` | El botón sigue activo después de pulsarlo y no hay estado de resultado. Se puede pulsar dos veces y no queda claro si se firmó. | 🟠 3 · Mayor | Económico | Desactivar el botón con `aria-disabled` mientras se procesa. Pedir a desarrollo evidencia de protección contra reintentos en el servicio y definir los estados del resultado. [estructural] |
| R3 | Fraude | `p.help` | No dice que el código no debe compartirse con nadie. | 🟡 2 · Moderado | Económico | Añadir «No compartas este código con nadie, tampoco con el banco». [rápido] |

## 5. No verificable
- **Comportamiento real del temporizador** (si cuenta hacia atrás, qué pasa a los 0:00, si se anuncia): la entrada es estática. Hace falta una prueba en vivo.
- **Funcionamiento del reenvío:** `href="#"` parece un marcador sin destino. Hace falta la implementación real.
- **Zoom al 200 % y reflow a 320 px:** la cabecera tiene `height:56px` fija y el icono mide 20×20 px fijos, lo que puede recortar texto. Hace falta renderizar la pantalla.
- **2.4.11 Foco no oculto:** la cabecera es `sticky`. Hace falta probar con scroll y zoom.
- **Visibilidad del foco por defecto en `.btn` y `.link`:** depende del navegador.
- **Pasos anteriores y posteriores** (3.3.4, 3.3.7, 3.2.6, 2.4.11): no se han entregado.
- **Anuncios reales con VoiceOver y NVDA:** hace falta una prueba en vivo.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Firmar solo con teclado:** ¿se ve el foco en el campo? ¿Se llega al reenvío?
- **Firmar con VoiceOver o NVDA:** ¿se anuncia el nombre del campo, la instrucción y el tiempo restante? ¿Se oye qué operación se firma? ¿Se oye el resultado?
- **Introducir un código erróneo:** ¿se entiende qué pasó y qué hacer?
- **Dejar caducar el código con lector de pantalla** (en un entorno de prueba y con datos sintéticos): ¿se avisa y se puede pedir otro sin perder la operación?
- **Abrir la pantalla con zoom al 200 % y a 320 px de ancho:** ¿se ve todo el contenido?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Duración real del código, aviso previo a la caducidad y si se puede pedir otro sin perder el contexto | 2.2.1 Tiempo ajustable | Grabar una prueba en preproducción. Si se alega la excepción de seguridad, documentarla con Seguridad. |
| Paso previo con el resumen de la operación y su posibilidad de corrección | 3.3.4 Prevención de errores | Entregar ese paso para auditarlo. |
| Pantalla de resultado (éxito, rechazo, no confirmado) | 4.1.3 Mensajes de estado · 2.4.3 Orden del foco | Entregar ese paso y grabar el anuncio con un lector de pantalla. |
| Render con zoom al 200 % y a 320 px | 1.4.4 Redimensionar texto · 1.4.10 Reflow · 2.4.11 Foco no oculto | Capturas o prueba en un navegador real. |
| Pegado y autorrelleno del código en un dispositivo real | 3.3.8 Autenticación accesible (mínimo) | Probar en iOS y Android con el SMS real de un entorno de prueba. |

## 8. Observaciones
- **Objetivo táctil de `button.icon-btn`:** 20×20 px es menos que 44×44 (2.5.5, nivel AAA). Ampliar el área táctil.
- **`input.code`:** añadir `autocomplete="one-time-code"` e `inputmode="numeric"`. Facilitan el autorrelleno, aunque no son obligación WCAG.
- **Estructura:** la pantalla no tiene `h1`, la cabecera no usa `<header>` y «Banco Lumen» es un `span`. Conviene usar `h1` para «Firma de operación» y `<header>` para la cabecera.
- **`<title>Firma`:** es mejor un título más específico, como «Firma de operación · Banco Lumen».
- **`div.ref`:** el lector lee los 19 dígitos como una cifra enorme. Agruparlos o marcarlos para que se lean dígito a dígito.
