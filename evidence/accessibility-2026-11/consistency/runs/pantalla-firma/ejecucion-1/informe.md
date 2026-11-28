# Auditoría de accesibilidad · Firma de operación (Banco Lumen, web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 1 · 🟠 3 · Mayor: 6 · 🟡 2 · Moderado: 2 · ⚪ 1 · Leve: 1

Motivo: hay 10 incumplimientos A/AA confirmados y una línea roja.

**Línea roja: foco invisible.** `input.code` tiene `outline:none` y ningún estilo de foco que lo sustituya.

Resumen: el campo del código no tiene etiqueta, su foco no se ve y el error no explica qué pasa. La instrucción, el temporizador y el enlace de recuperación no llegan al contraste mínimo. El lector de pantalla no anuncia que la firma se está procesando.

Cumplimiento: es un servicio bancario para consumidores, así que los hallazgos AA suponen un riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle hay que confirmarlo con compliance.

## 2. Entrada, alcance y trazabilidad
- Tipo de entrada: HTML + CSS en línea, sin JS aparte del `onclick`.
- Plataforma: web.
- Alcance: 1 pantalla, la de firma con código de un solo uso. Se ve en estado de error (`input.code.err`). No tengo los pasos anterior y posterior del flujo.
- Trazabilidad: fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-firma.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 2.4.7 Foco visible | `input.code` | `outline:none` sin `:focus` ni `:focus-visible`. El borde tampoco cambia al recibir el foco. | 🔴 4 · Crítico | Añadir `input.code:focus-visible { outline: 2px solid <token de foco>; outline-offset: 2px }`, con ≥3:1 sobre #fff. [rápido] |
| 2 | 1.3.1 Información y relaciones · 3.3.2 Etiquetas o instrucciones · 4.1.2 Nombre, función, valor | `input.code` | No tiene `<label>`, `aria-label` ni `aria-labelledby`. El placeholder es `······`, sin texto. El lector solo dirá «editar texto». | 🟠 3 · Mayor | Poner un `<label for="codigo">Código de firma (6 dígitos)</label>` visible. Enlazar `p.help` con `aria-describedby`. [rápido] |
| 3 | 3.3.1 Identificación de errores · 3.3.3 Sugerencias ante errores | `div.error` «Error 4012» | El texto no dice qué falla (código incorrecto, caducado…) ni qué hacer. No está asociado al campo y falta `aria-invalid`. | 🟠 3 · Mayor | Usar un texto que diga la causa y la acción, p. ej. «El código no es correcto. Revísalo o pide uno nuevo». Añadir `aria-invalid="true"` y `aria-describedby` hacia el error. El código técnico puede ir aparte. [rápido] |
| 4 | 1.4.3 Contraste mínimo | `p.help` «Introduce el código…» | #b4b4b4 sobre #fff = 2,07:1 (13 px). Es la instrucción esencial de la tarea. | 🟠 3 · Mayor | Usar el token de texto secundario ≥4,5:1. Por ejemplo, el #555 que ya usa `.ref` da 7,46:1. [rápido] |
| 5 | 4.1.3 Mensajes de estado | `button.btn` | `onclick` solo cambia el texto a «Procesando...». No hay `role="status"` y no hay garantía de que se anuncie. | 🟠 3 · Mayor | Añadir una región `role="status"` que anuncie «Procesando la firma» y después el resultado. Marcar el botón con `aria-disabled="true"` mientras procesa. [rápido] |
| 6 | 1.4.3 Contraste mínimo | `div.timer` «El código caduca en 0:45» | #999 sobre #fff = 2,85:1 (12 px). Es información con plazo. | 🟠 3 · Mayor | Usar el token de texto secundario ≥4,5:1. [rápido] |
| 7 | 1.4.3 Contraste mínimo | `a.link` «¿No has recibido el código?» | #8aa4c0 sobre #fff = 2,58:1 (12 px). Es la única vía de recuperación. | 🟠 3 · Mayor | Usar el token de enlace ≥4,5:1. Valorar 14–16 px. [rápido] |
| 8 | 1.4.3 Contraste mínimo | `div.error` | #e53935 sobre #fff = 4,23:1 (12 px, normal). | 🟡 2 · Moderado | Usar el token de error ≥4,5:1 (rojo más oscuro) o subir el texto a ≥14 px en negrita. [rápido] |
| 9 | 1.1.1 Contenido no textual · 4.1.2 Nombre, función, valor | `button.icon-btn` «←» | El nombre accesible es el carácter «←». Unos lectores dirán «flecha izquierda» y otros nada útil. | 🟡 2 · Moderado | Añadir `aria-label="Volver"` y `aria-hidden="true"` en la flecha. [rápido] |
| 10 | 3.1.1 Idioma de la página | `<html>` | Falta el atributo `lang`. | ⚪ 1 · Leve | Poner `<html lang="es">`. [rápido] |

Los 10 arreglos son [rápido].

No aplica:
- 1.2.x: no hay audio ni vídeo.
- 1.3.5 Identificar el propósito de la entrada: `one-time-code` no está en la lista de propósitos de WCAG.
- 2.5.7 Movimientos de arrastre: no hay arrastre.

Comprobado sin incumplimiento:
- 2.5.8 Tamaño del objetivo: `button.icon-btn` mide 20×20 px, pero cumple por la excepción de espaciado, porque no hay otro objetivo a menos de 24 px.
- 3.3.8 Autenticación accesible: el código no bloquea el pegado. Falta confirmarlo en el build real (sección 7).

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| R1 | Fraude y suplantación | `div.box` | Se firma sin ver importe, destinatario ni concepto. Solo aparece una referencia de 19 dígitos. | 🟠 3 · Mayor | Económico · [legal] | Mostrar en texto el resumen de lo que se firma, encima del campo. Que compliance confirme el vínculo de la SCA con importe y beneficiario. [medio] |
| R2 | Estados inciertos | `button.btn` | Tras el clic sigue activo, así que se puede pulsar dos veces. No hay estado de resultado. | 🟠 3 · Mayor | Económico | Bloquear la doble activación. Pedir a desarrollo evidencia de idempotencia en el servicio. Definir los estados ejecutada, rechazada y no confirmada. [estructural] |
| R3 | Fraude y suplantación | `p.help` | No dice para qué sirve el código ni avisa de que no hay que compartirlo. | 🟡 2 · Moderado | Económico | Añadir «Este código autoriza [operación]. No lo compartas con nadie, ni con el banco». [rápido] |

## 5. No verificable
- **Anuncios reales en NVDA, VoiceOver y TalkBack.** Hace falta una prueba en vivo.
- **Contraste del foco por defecto en `.btn` (fondo #0b3d6e) y en `.link`.** Depende del navegador. Hace falta renderizarlo.
- **2.4.11 Foco no oculto.** La cabecera `.top` es `sticky`. Hay que probar con zoom al 400 %.
- **1.4.4, 1.4.10 y 1.4.12.** La cabecera tiene `height:56px` fija y el botón mide 20×20 px fijos, así que puede recortar texto. Hay que probar con zoom al 200 %, a 320 px de ancho y con espaciado de texto.
- **Si el temporizador cuenta y cómo lo anuncia.** No hay JS.
- **Si el enlace `href="#"` reenvía el código.** No tiene destino.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Firmar solo con teclado:** ¿se ve dónde está el foco en el campo y en el botón?
- **Con lector de pantalla:**
  - ¿Sabe qué pide el campo y de qué operación se trata?
  - ¿Entiende el error y sabe qué hacer?
  - ¿Oye «procesando» y luego el resultado?
- **Pegar el código desde el SMS y usar el autorrelleno del sistema en iOS y Android.**
- **Con zoom al 200 % y baja visión:** ¿lee la instrucción, el plazo y el enlace de reenvío?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| El paso anterior: si se revisan importe y destinatario antes de firmar. | 3.3.4 Prevención de errores (legales, financieros, datos) | Entregar el paso de resumen, o mostrar el resumen en esta pantalla. |
| Si se puede pedir otro código antes o después de caducar sin perder el contexto, y si se aplica la excepción del token de seguridad. | 2.2.1 Tiempo ajustable | Implementar el reenvío y documentar la excepción con seguridad. |
| El estado inicial del campo, sin `.err`. Su borde #e3e3e3 sobre #fff da 1,28:1. | 1.4.11 Contraste no textual | Confirmar si ese estado se usa. Si se usa, borde ≥3:1. |
| Si el build real bloquea el pegado o el autorrelleno. | 3.3.8 Autenticación accesible (mínimo) | Probarlo en preproducción con datos sintéticos. |

## 8. Observaciones
- No hay `h1`: la página empieza en `h2`, y la cabecera es un `div`. Mejora: `h1` «Firma de operación» y `<header>`.
- `<title>Firma</title>` dice poco. Mejora: «Firma de operación · Banco Lumen».
- El campo no tiene `inputmode="numeric"` ni `autocomplete="one-time-code"`. Añadirlos facilita el teclado numérico y el autorrelleno.
- «\*\*47» se lee «asterisco asterisco 47». Mejora: «terminado en 47», con los asteriscos en `aria-hidden`.
- La referencia de 19 dígitos se lee como una cifra enorme. Mejora: agruparla visualmente y para el lector.
- `button.icon-btn` mide 20×20 px. Cumple 2.5.8 por espaciado, pero conviene 44×44 px por consistencia táctil.
