# Auditoría de accesibilidad · Transferencia realizada (web)

## 1. Estado de aprobación
**Pendiente de verificación** · 🔴 4 · Crítico: 0 · 🟠 3 · Mayor: 0 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

**Motivo:** el código no tiene ningún incumplimiento A/AA confirmado. Faltan tres pruebas esenciales para decidir:
- cómo llega la persona a esta pantalla y si el resultado se anuncia;
- si el justificante PDF es accesible;
- cómo se ve la pantalla con zoom y con reflow.

La aprobación queda retenida hasta resolver la «Evidencia necesaria».

**Líneas rojas:** ninguna.

**Resumen:** la estructura, el contraste, el foco y los objetivos táctiles están bien resueltos en el código. El riesgo está en lo que el HTML no muestra: el anuncio del resultado y el documento descargable.

**Cumplimiento:** servicio bancario a consumidores. Le aplican la Ley Europea de Accesibilidad (EAA) y, en España, la Ley 11/2023. El alcance está por confirmar con compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML + CSS en línea, sin JavaScript.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el resultado de una transferencia. No se han entregado los pasos anteriores del flujo.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-resultado.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
No hay hallazgos A/AA confirmados en el código.

Lo que se revisó y no tiene problemas (🟢 0 · Sin problemas detectados):

| Aspecto | Evidencia |
|---|---|
| 3.1.1 Idioma de la página | `<html lang="es">` |
| 2.4.2 Página titulada | `<title>Transferencia realizada · Banco Lumen</title>` |
| 1.3.1 Información y relaciones | Hay `header` y `main`. Los encabezados siguen el orden `h1` → `h2`. El resumen es una lista de definiciones (`dl`/`dt`/`dd`) |
| 1.4.1 Uso del color | El éxito se comunica con texto. El icono es decorativo y tiene `aria-hidden="true"` |
| 1.4.3 Contraste mínimo | Texto sobre blanco: 17,21:1. Texto de los `dt` (#595959): 7,00:1. Texto blanco en la cabecera y el botón: 11,01:1. Texto en el aviso de éxito (#1c1b19 sobre #e7f4ec): 15,20:1. Enlace: 11,01:1 |
| 1.4.11 Contraste sin texto | Borde del aviso: 5,74:1. Contorno de foco (#0b3d6e sobre blanco): 11,01:1 |
| 2.4.7 Foco visible | `.btn` y `.link` tienen `:focus-visible` con contorno de 3 px y separación de 3 px. No se elimina el foco en ningún elemento |
| 2.4.11 Foco no oculto | No hay elementos fijos ni pegajosos que tapen el foco |
| 2.4.4 Propósito de los enlaces | «Descargar justificante (PDF, 40 KB)» dice qué hace, el formato y el tamaño |
| 2.5.8 Tamaño del objetivo | El botón mide como mínimo 48 px de alto y el enlace 44 px. Los dos superan los 24×24 px |
| 2.1.1 Teclado | `<button>` y `<a href>` son elementos nativos y se pueden usar con teclado |

Los contrastes se han calculado con `scripts/contraste.py`.

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 3.3.x: no hay formulario.
- 2.2.x: el código no declara ningún límite de tiempo.
- 2.5.7: no hay arrastre.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| 1 | Estados inciertos / Lenguaje del sector | `h1` y `.estado p` | El título dice «Transferencia realizada» y el texto promete «El dinero llegará hoy». Mezcla dos hitos: la orden ejecutada y el abono al destinatario. El HTML no permite saber si el servicio confirma el abono ese día. | 🟡 2 · Moderado | Operativo o continuidad del servicio | Pregunta abierta para negocio: ¿la transferencia es inmediata y el abono está confirmado? Si no lo está, decir lo que se sabe («Hemos enviado la orden. Suele llegar hoy») e indicar dónde consultar el estado. [medio] |

## 5. No verificable
- **Cómo se llega a la pantalla:** no se sabe si es una carga de página nueva o contenido inyectado. El contenido de `role="status"` que ya está en la carga inicial no suele anunciarse. Si es una página nueva, basta con el título y el `h1`. Hace falta ver la implementación.
- **El justificante PDF:** no se ha entregado el archivo. Hace falta el PDF real.
- **«Volver al inicio»:** el botón no tiene manejador ni destino en el código. Hace falta la implementación.
- **Reflow a 320 px, zoom al 200 % y espaciado de texto:** el CSS no muestra riesgos (`max-width: 420px`, rejilla `auto 1fr`, sin alturas fijas en contenedores con texto). No se ha renderizado.
- **Comportamiento real con VoiceOver, NVDA y TalkBack:** necesita una prueba en vivo.
- **El resto del flujo:** confirmación, firma y errores no se han entregado.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- Con lector de pantalla, completar una transferencia de prueba. ¿Se oye «Transferencia realizada», con el importe y el destinatario, sin buscarlo?
- Con lector de pantalla, leer la referencia «2026 1016 8374 9201». ¿Se puede dictar a atención al cliente, o se lee como cifras grandes («dos mil veintiséis…»)?
- Solo con teclado: descargar el justificante y volver al inicio. ¿Se ve el foco en todo momento?
- Abrir el justificante con un lector de pantalla. ¿Se leen el importe, el destinatario, la fecha y la referencia en orden?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Cómo se llega a esta pantalla tras confirmar: página nueva o inyección | 4.1.3 Mensajes de estado · 2.4.3 Orden del foco | Ver la implementación. Si es SPA, dejar el contenedor `role="status"` vacío en el DOM antes de inyectar el texto, o llevar el foco al `h1` con `tabindex="-1"`. Probar con lector de pantalla |
| El PDF `justificante-2026-1016.pdf` | 1.1.1, 1.3.1, 1.3.2 y 2.4.2 aplicados al documento | Entregar el PDF y comprobar que está etiquetado, tiene título, idioma, orden de lectura y texto real (no una imagen) |
| La pantalla renderizada a 320 px, con zoom al 200 % y con el espaciado de texto ampliado | 1.4.10 Reflow · 1.4.4 Cambio de tamaño del texto · 1.4.12 Espaciado del texto | Capturas o prueba en navegador con esas tres condiciones |

## 8. Observaciones
- **«Volver al inicio» es un `<button>` pero navega:** si su función es ir a otra página, conviene usar `<a href>`. Así el lector de pantalla anuncia «enlace» y la persona puede abrirlo en otra pestaña.
- **Lectura de la referencia:** probar cómo la leen los lectores de pantalla. Si se lee como cifras grandes, valorar una alternativa en texto que se lea dígito a dígito, siempre validada con usuarios.
- **Resultado sin vía de consulta:** no hay ningún enlace a los movimientos ni al detalle de la operación. Si hay dudas sobre el abono, la persona no sabe dónde comprobarlo.
