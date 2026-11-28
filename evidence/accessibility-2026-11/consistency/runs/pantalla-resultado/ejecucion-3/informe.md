Sigo: ya tengo el HTML y los contrastes calculados. Redacto el informe.

# Auditoría de accesibilidad · Transferencia realizada (Banco Lumen, web)

## 1. Estado de aprobación
**Pendiente de verificación** · 🔴 4 · Crítico: 0 · 🟠 3 · Mayor: 0 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

**Motivo:** no encuentro ningún incumplimiento A/AA en el código. Pero falta evidencia esencial sobre el flujo: cómo se llega a esta pantalla, qué anuncia el lector de pantalla y si el justificante PDF es accesible. La aprobación queda retenida hasta tener la «Evidencia necesaria».

No hay líneas rojas.

**Resumen:** el marcado es sólido. Tiene semántica correcta, foco visible, contrastes holgados y objetivos de 44–48 px. El éxito no depende del color. Lo que queda abierto no se puede ver en el HTML.

**Cumplimiento:** es una operación con dinero para consumidores. Entra en el ámbito de la EAA y la Ley 11/2023. Compliance debe confirmar el alcance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS en línea.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el resultado de una transferencia. No he recibido los pasos anteriores, el destino de «Volver al inicio» ni el PDF.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-resultado.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
No hay ningún incumplimiento A/AA confirmado en el código.

**Lo comprobado (🟢 0 · Sin problemas detectados):**

| Criterio WCAG | Evidencia |
|---|---|
| 1.1.1 Contenido no textual | El SVG del icono lleva `aria-hidden="true"` y `focusable="false"`. El éxito también se dice en texto. |
| 1.3.1 Información y relaciones | Usa `header`, `main`, un `h1`, un `h2` y un `dl` con pares `dt`/`dd` para el resumen. |
| 1.4.1 Uso del color | El éxito se comunica con texto y título además del verde. El enlace está subrayado. |
| 1.4.3 Contraste mínimo | Cuerpo `#1c1b19`/`#ffffff`: 17,21:1. Cabecera `#ffffff`/`#0b3d6e`: 11,01:1. Mensaje de estado `#1c1b19`/`#e7f4ec`: 15,20:1. `dt` `#595959`/`#ffffff`: 7,00:1. Enlace `#0b3d6e`/`#ffffff`: 11,01:1. Cálculo hecho con `scripts/contraste.py`. |
| 1.4.11 Contraste no textual | Botón `#0b3d6e` sobre blanco: 11,01:1. Contorno de foco: 11,01:1. Icono `#1f6b3f`/`#e7f4ec`: 5,74:1. |
| 2.4.2 Titulado de páginas | `<title>Transferencia realizada · Banco Lumen</title>` |
| 2.4.6 Encabezados y etiquetas | «Transferencia realizada» y «Resumen de la operación» son descriptivos. |
| 2.4.4 Propósito de los enlaces | «Descargar justificante (PDF, 40 KB)» indica la acción, el formato y el peso. |
| 2.4.7 Foco visible | `.btn:focus-visible` y `.link:focus-visible` tienen contorno de 3 px con desplazamiento de 3 px. No hay ningún `outline: none`. |
| 2.4.11 Foco no oculto (mínimo) | No hay elementos fijos ni pegajosos que tapen el foco. |
| 2.5.8 Tamaño del objetivo (mínimo) | `.btn` tiene `min-height: 48px` y ancho completo. `.link` tiene `min-height: 44px`. |
| 3.1.1 Idioma de la página | `lang="es"` |
| 4.1.2 Nombre, función, valor | `<button>` y `<a href>` son nativos y su nombre es el texto visible. |
| Zoom (1.4.4) | El `viewport` no bloquea el zoom (no hay `maximum-scale` ni `user-scalable=no`). |

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 3.3.1, 3.3.2, 3.3.3 y 3.3.7: no hay formulario.
- 3.3.4: la prevención de errores se evalúa en el paso de confirmación, que está fuera del alcance.
- 3.3.8: no hay autenticación en esta pantalla.
- 2.2.x: no se ve ningún límite de tiempo en esta pantalla. Si la sesión caduca, entra en «No verificable».

## 5. No verificable
- **Anuncio real del resultado.** El `role="status"` envuelve contenido que ya está presente al cargar. Si la pantalla es una página nueva, el título y el `h1` dan el contexto y la región viva sobra. Si se inyecta sin recargar (SPA), puede que no se anuncie nada. Hace falta saber cómo se llega aquí y probarlo con un lector de pantalla.
- **Foco al llegar.** No sé dónde queda el foco tras confirmar en el paso anterior. Hace falta el flujo completo.
- **«Volver al inicio».** Es `type="button"` y no tiene ningún manejador en el archivo. No puedo comprobar que haga algo. Hace falta el JS o el build.
- **Justificante PDF.** No he recibido `justificante-2026-1016.pdf`. Es un documento emitido con datos de la operación. Hace falta el PDF.
- **Reflow y espaciado de texto.** En el CSS no hay alturas fijas que recorten contenido. La rejilla `auto 1fr` y `max-width: 420px` deberían adaptarse a 320 px. Falta comprobarlo en un render real.
- **Modo oscuro y alto contraste.** No hay `prefers-color-scheme`. No sé si la app aplica temas por otra vía. En el modo de colores forzados de Windows, `outline` se conserva.
- **Coherencia entre lo mostrado y el servicio.** «Transferencia realizada… El dinero llegará hoy» tiene que corresponder al estado real de la orden. No es un criterio WCAG. Lo debe confirmar desarrollo o negocio.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Con NVDA y VoiceOver, confirmar una transferencia en un entorno de pruebas con datos sintéticos.** ¿Oye «Transferencia realizada», el importe y el destinatario sin tener que buscarlos? ¿Dónde queda el foco?
- **Solo con teclado.** ¿Llega al botón y al enlace en orden? ¿Ve el foco en los dos? ¿«Volver al inicio» lleva al inicio?
- **Con lector de pantalla, en el resumen.** ¿Cómo lee la referencia «2026 1016 8374 9201»: como cifras sueltas o como números grandes («dos mil veintiséis»)? ¿Se puede copiar o dictar a soporte?
- **Con zoom al 200 % y a 320 px de ancho.** ¿Se ve todo el resumen sin scroll horizontal?
- **Al abrir el justificante con un lector de pantalla.** ¿Tiene etiquetas, el orden de lectura es correcto y figuran el importe, el destinatario y la referencia?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Cómo se llega a esta pantalla (página nueva o inyección en SPA) y qué anuncia el lector de pantalla | 4.1.3 Mensajes de estado · 2.4.3 Orden del foco | Entregar el paso de confirmación y su transición. Grabar o registrar la prueba con NVDA o VoiceOver. Si es SPA, mover el foco al `h1` con `tabindex="-1"` o inyectar el texto en una región viva que ya exista. |
| Comportamiento de «Volver al inicio» | 2.1.1 Teclado · 4.1.2 Nombre, función, valor | Entregar el JS o un build ejecutable. Si solo navega, usar `<a href>` en lugar de `<button>`. |
| Justificante PDF emitido | 1.3.1 · 1.3.2 · 1.1.1 aplicados al documento | Entregar una muestra con datos sintéticos. Revisarla con PAC o con el comprobador de Acrobat y con un lector de pantalla. |
| Render a 320 px, 200 % de zoom y con el espaciado de texto modificado | 1.4.10 Reflow · 1.4.12 Espaciado del texto | Hacer capturas o probarlo en un navegador sobre el build real. |

## 8. Observaciones
- **`role="status"` en contenido estático (`div.estado`).** Si la pantalla es una página nueva, es redundante. Si es SPA, no basta, porque la región tiene que existir antes de que cambie su contenido. Hay que decidir según la primera fila de «Evidencia necesaria».
- **«Volver al inicio» es un `<button>`.** Si solo navega, un `<a>` es la semántica esperable. No hay incumplimiento confirmado.
- **Referencia `dd.ref`.** El agrupado en bloques de 4 ayuda visualmente. Hay que confirmar cómo la lee cada lector, porque se dicta a soporte.
