# Auditoría de accesibilidad · Firma de operación (`pantallas/pantalla-firma.html`)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 6 · 🟡 2 · Moderado: 2 · ⚪ 1 · Leve: 1

**Motivo:** hay 10 incumplimientos A/AA confirmados en el código. Uno de ellos es una línea roja.

**Línea roja: el foco del campo del código no se ve.** El estilo `input.code{outline:none}` quita el indicador de foco y no pone otro. Es el único campo de la tarea.

**Resumen:** la tarea se puede hacer con teclado, pero sin ver dónde está el foco. El campo no tiene nombre accesible y el error no dice qué ha fallado. Las instrucciones, el tiempo que queda y la forma de pedir otro código no tienen contraste suficiente. Tras pulsar «Firmar», el lector de pantalla no anuncia nada.

**Cumplimiento:** en banca para consumidores, estos hallazgos AA son un riesgo frente a la European Accessibility Act y la Ley 11/2023. La firma está sujeta a SCA (PSD2 / RDL 19/2018). El alcance concreto debe confirmarlo compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML + CSS en línea, sin JavaScript aparte de dos `onclick`.
- **Plataforma:** web.
- **Alcance:** una pantalla, el paso de firma con código de un solo uso. No se han recibido el paso anterior (resumen) ni el siguiente (resultado).
- **Trazabilidad:** fecha 2026-11-22 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-firma.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible (AA) | `input.code` | `outline:none` sin `:focus`/`:focus-visible` alternativo. Además, el borde normal es #e3e3e3 | 🔴 4 · Crítico | Añadir `input.code:focus-visible{outline:2px solid <token-foco>; outline-offset:2px}`, con ≥3:1 sobre #fff [rápido] |
| 2 | 1.3.1 Información y relaciones · 3.3.2 Etiquetas o instrucciones · 4.1.2 Nombre, función, valor (A) | `input.code` | Sin `<label>`, sin `aria-label` y sin `aria-labelledby`. Solo tiene `placeholder="······"`. La instrucción `p.help` no está vinculada al campo | 🟠 3 · Mayor | Añadir `<label for="otp">Código de firma (6 dígitos)</label>` visible y `aria-describedby="help timer error"` [rápido] |
| 3 | 3.3.1 Identificación de errores (A) · 3.3.3 Sugerencias ante errores (AA) · 1.3.1 (A) | `div.error` «Error 4012» | El texto no dice qué falló ni qué hacer. No está vinculado al campo. Falta `aria-invalid="true"` | 🟠 3 · Mayor | Usar un texto como «El código no es correcto. Revisa el SMS o pide otro». Poner `aria-invalid="true"` y `aria-describedby` en el input [rápido] |
| 4 | 4.1.3 Mensajes de estado (AA) | `button.btn` | `onclick="this.textContent='Procesando...'"`: el texto cambia sin `role="status"` ni región viva | 🟠 3 · Mayor | Añadir un contenedor `role="status"` que reciba «Procesando la firma…» y luego el resultado [rápido] |
| 5 | 1.4.3 Contraste mínimo (AA) | `p.help` «Introduce el código…» | #b4b4b4 sobre #fff = **2,07:1**, 13 px | 🟠 3 · Mayor | Usar el token de texto secundario ≥4,5:1, p. ej. #555 (7,46:1, ya usado en `.ref`) [rápido] |
| 6 | 1.4.3 Contraste mínimo (AA) | `a.link` «¿No has recibido el código?» | #8aa4c0 sobre #fff = **2,58:1**, 12 px. Es la vía para recuperarse | 🟠 3 · Mayor | Usar el token de enlace ≥4,5:1, p. ej. #0b3d6e (11:1). Subir a ≥14 px y subrayar [rápido] |
| 7 | 1.4.3 Contraste mínimo (AA) | `div.timer` «El código caduca en 0:45» | #999 sobre #fff = **2,85:1**, 12 px. Es un dato esencial | 🟠 3 · Mayor | Usar el token secundario ≥4,5:1 [rápido] |
| 8 | 1.4.3 Contraste mínimo (AA) | `div.error` | #e53935 sobre #fff = **4,23:1**, 12 px | 🟡 2 · Moderado | Usar un token de error ≥4,5:1 (p. ej. #c62828) y añadir un icono con texto [rápido] |
| 9 | 1.4.11 Contraste sin texto (AA) | `input.code` sin error | Borde #e3e3e3 sobre #fff = **1,28:1**. Los límites del campo no se perciben | 🟡 2 · Moderado | Usar un token de borde de campo ≥3:1 [rápido] |
| 10 | 3.1.1 Idioma de la página (A) | `<html>` | Falta el atributo `lang` | ⚪ 1 · Leve | `<html lang="es">` [rápido] |

**Revisado sin problemas (🟢 0, solo según el código):**
- **Orden del DOM (2.4.3):** sigue la tarea.
- **Teclado (2.1.1):** todos los controles son nativos y se activan con teclado.
- **Autenticación (3.3.8):** no se bloquea el pegado del código.
- **Tamaño de objetivo (2.5.8):** `.icon-btn` mide 20×20 px, pero cumple por la excepción de espaciado, porque no tiene otro objetivo cerca.
- **Contraste correcto:** cabecera (11:1), cuerpo (15,9:1) y `.ref` (7,46:1).

**No aplica:**
- **1.2.x:** no hay audio ni vídeo.
- **1.1.1:** no hay imágenes. La flecha es un carácter de texto.
- **2.5.7:** no hay arrastre.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación. Si bloquean la aprobación general lo decide el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Fraude y suplantación | `div.box` | Se firma sin ver importe, destinatario ni concepto. Solo aparece una referencia de 19 dígitos | 🟠 3 · Mayor | Económico | Mostrar el resumen en texto (importe, destinatario, cuenta) encima del campo [medio] |
| R2 | Estados inciertos | `button.btn` | El botón no se desactiva y no hay estado de resultado. Se puede pulsar dos veces | 🟠 3 · Mayor | Operativo / Económico | Bloquear la reactivación y pedir a desarrollo evidencia de idempotencia en el servicio [estructural] |
| R3 | Autenticación reforzada | `p.help` | No dice para qué es el código ni avisa de que no se comparta | 🟡 2 · Moderado | Económico | Texto como «Código para firmar esta transferencia. Nunca te lo pediremos por teléfono» [rápido] |

## 5. No verificable
- **Lo que anuncian de verdad VoiceOver y NVDA:** hace falta una prueba en vivo.
- **Si el contador baja y qué pasa al caducar (2.2.1):** el HTML no trae script. El enlace de reenvío es `href="#"`. Hace falta el prototipo funcional.
- **Foco por defecto del navegador en `.icon-btn` sobre #0b3d6e y en `.btn`:** depende del navegador. Hay que verlo renderizado.
- **Si la cabecera sticky tapa el foco (2.4.11) y cómo se comporta con zoom al 200 % y reflow a 320 px:** el código parece correcto, pero hace falta verlo renderizado.
- **Color del placeholder:** lo pone el navegador.
- **Pantalla de resultado y recuperación tras un error:** no se han entregado.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Firmar solo con teclado:** ¿se ve el foco en el campo y en el botón?
- **Con lector de pantalla:**
  - ¿Qué oye al entrar en el campo?
  - ¿Entiende el error y sabe qué hacer?
  - ¿Oye «Procesando» y luego el resultado?
- **Con zoom al 200 % y baja visión:** ¿lee el tiempo restante y encuentra cómo pedir otro código?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Comportamiento del contador y del reenvío del código | 2.2.1 Tiempo ajustable | Prototipo funcional. Confirmar si se puede pedir otro código sin perder la operación |
| Paso anterior con el resumen de la operación | 3.3.4 Prevención de errores | Entregar la pantalla de revisión, o mostrar el resumen en esta |
| Pantalla o mensaje de resultado tras firmar | 4.1.3 Mensajes de estado | Entregar los estados de éxito, rechazo y resultado no confirmado |

## 8. Observaciones
- **Botón de volver:** `.icon-btn` con «←» se lee como «flecha izquierda». Añadir `aria-label="Volver"`. Subir la zona táctil a 44×44 px (2.5.5 AAA y HIG).
- **Cifras parcialmente ocultas:** «**47» se lee como «asterisco asterisco 47». Mostrar «terminado en 47» y ocultar los asteriscos al lector de pantalla.
- **Tipo de campo:** añadir `inputmode="numeric"` y `autocomplete="one-time-code"` al input.
- **Referencia:** agrupar los 19 dígitos en bloques para que se puedan leer y dictar.
- **Estructura:** no hay `h1` y la cabecera es un `div`. Usar `<header>` y un `h1`.
- **Título:** el `<title>` «Firma» es poco preciso. Mejor «Firma de operación · Banco Lumen».
