Ya tengo los contrastes calculados y el código revisado. Aquí va el informe.

# Auditoría de accesibilidad · Transferencia realizada (web)

## 1. Estado de aprobación
**Pendiente de verificación** · 🔴 4 · Crítico: 0 · 🟠 3 · Mayor: 0 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

**Motivo:** el código no tiene ningún incumplimiento A/AA confirmado ni ninguna línea roja. Faltan pruebas esenciales para decidir sobre 4.1.3 (anuncio del resultado), 2.1.1 (acción de «Volver al inicio») y la accesibilidad del justificante PDF. La aprobación queda retenida hasta resolver la «Evidencia necesaria».

**Resumen:** la pantalla está bien construida. Tiene semántica correcta, foco visible, contrastes holgados y objetivos de tamaño suficiente. Lo que queda abierto es el comportamiento real, no el marcado.

**Cumplimiento:** es un servicio bancario para consumidores, así que entra en la Ley Europea de Accesibilidad (EAA) y en la Ley 11/2023. El alcance exacto debe confirmarlo compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con CSS integrado. Permite verificar marcado, estilos, nombres accesibles y foco declarado. No permite verificar el comportamiento con tecnologías de apoyo, el JavaScript ni el PDF enlazado.
- **Plataforma:** web.
- **Alcance:** 1 pantalla, el resultado de una transferencia. Los pasos anteriores del flujo (datos, revisión y firma) quedan fuera.
- **Trazabilidad:** fecha 2026-11-25 · skill auditing-accessibility 0.8.0 · objeto evaluado `pantallas/pantalla-resultado.html` · responsable de la revisión: pendiente de asignar.

## 3. Hallazgos
No hay ningún incumplimiento A/AA confirmado en el código.

**Aspectos revisados: 🟢 0 · Sin problemas detectados.** Es la evidencia que sostiene que no hay hallazgos:

| Criterio | Elemento | Evidencia |
|---|---|---|
| 1.4.3 Contraste mínimo | Texto de cuerpo, `dt`, cabecera, botón, enlace, mensaje de estado | #1c1b19/#fff 17,21:1 · #595959/#fff 7,00:1 · #fff/#0b3d6e 11,01:1 · #1c1b19/#e7f4ec 15,20:1 · enlace #0b3d6e/#fff 11,01:1. Calculado con el script. |
| 2.4.7 Foco visible · 1.4.11 Contraste no textual | `.btn:focus-visible`, `.link:focus-visible` | Contorno de 3 px #0b3d6e con 3 px de separación sobre #fff: 11,01:1. No hay `outline: none`. |
| 1.4.1 Uso del color | `.estado` | El éxito se dice en texto («Hemos enviado 250,00 €…»). El icono verde no es el único portador. |
| 1.1.1 Contenido no textual | `svg` | Decorativo: lleva `aria-hidden="true"` y `focusable="false"`. Correcto. |
| 1.3.1 Información y relaciones · 2.4.6 Encabezados | `h1` → `h2`, `dl/dt/dd`, `header`, `main` | Jerarquía y pares dato-valor expresados en el código. |
| 2.4.2 Título · 3.1.1 Idioma | `<title>`, `<html lang="es">` | «Transferencia realizada · Banco Lumen» y `lang="es"`. |
| 2.4.4 Propósito de los enlaces · 2.5.3 Etiqueta en el nombre | `a.link` | «Descargar justificante (PDF, 40 KB)» indica acción, formato y peso. |
| 2.5.8 Tamaño del objetivo | `.btn`, `.link` | El botón mide 48 px de alto y el 100 % de ancho. El enlace mide 44 px de alto. |
| 1.4.10 Reflow · 1.4.4 Redimensionar texto · 1.4.12 Espaciado | `main`, `dl` | Revisado en código: ancho máximo de 420 px, rejilla fluida y sin alturas fijas que recorten texto. El renderizado real no se ha comprobado (ver sección 5). |
| 2.4.3 Orden del foco | Botón → enlace | Sigue el orden del DOM. No hay `tabindex`. |

**No aplica:**
- **1.2.1–1.2.5 y 1.4.2:** no hay audio ni vídeo.
- **1.3.5, 3.3.1–3.3.4 y 3.3.7:** no hay campos de formulario.
- **3.3.8:** no hay autenticación.
- **2.5.1, 2.5.4 y 2.5.7:** no hay gestos, movimiento ni arrastre.
- **1.4.13:** no hay contenido que aparezca al pasar el ratón.
- **2.1.4:** no hay atajos de teclado.
- **2.3.1:** no hay animación.
- **2.4.1:** no hay bloques repetidos que saltar, porque la cabecera solo tiene el nombre del banco.

## 4. Riesgos de producto (fuera de WCAG)
No son incumplimientos WCAG y no cambian el estado de aprobación de accesibilidad. Si bloquean la aprobación general lo decide el orquestador o el quality gate de producto.

| # | Lente | Elemento | Evidencia | Severidad | Categoría de riesgo | Arreglo |
|---|---|---|---|---|---|---|
| 1 | Estados inciertos | `.estado p` | «El dinero llegará hoy» promete el abono. El HTML no dice si la transferencia es inmediata ni qué pasa si el abono se retrasa. **Pregunta abierta:** ¿qué regla de negocio respalda «hoy»? | 🟡 2 · Moderado | Operativo o continuidad del servicio | Ligar el texto al tipo real de transferencia. Si no se garantiza, separar «orden enviada» de «llegada prevista» [medio] |
| 2 | Estados inciertos | `dl` | El resumen no muestra comisiones ni un siguiente paso por si la persona detecta un error. **Pregunta abierta:** ¿hay comisión? ¿Existe una vía para avisar de un destinatario equivocado? | ⚪ 1 · Leve | Económico | Si hay comisión, mostrarla. Si existe una vía de contacto, enlazarla [rápido] |

## 5. No verificable
- **Anuncio del resultado con lector de pantalla.** `role="status"` sobre contenido presente al cargar normalmente no se anuncia. Es correcto si se trata de una página nueva, porque el título y el `h1` lo comunican. Si es una vista que se inyecta (SPA), la región tiene que existir antes de inyectar el texto. La entrada no dice cuál de los dos casos es.
- **Acción de «Volver al inicio».** Es un `type="button"` sin `href` ni manejador en el archivo. Hace falta el JavaScript real o una build.
- **Justificante PDF.** No se ha entregado. Falta saber si tiene etiquetas, orden de lectura, título e idioma.
- **Renderizado real con zoom al 200 %, a 320 px y en modo de alto contraste.** Solo se ha revisado en código.
- **Flujo completo:** la revisión previa y la firma (3.3.4) y la ayuda consistente entre pantallas (3.2.6). Solo se ha entregado este paso.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Con NVDA y VoiceOver, al llegar desde la firma:** ¿la persona oye «Transferencia realizada», el importe y el destinatario sin tener que buscarlos?
- **Solo con teclado:** ¿llega a «Volver al inicio» y a «Descargar justificante», y los dos hacen lo que dicen?
- **Con lector de pantalla:** ¿la referencia «2026 1016 8374 9201» se entiende o se lee como cuatro cifras grandes?
- **Con el PDF descargado:** ¿se leen importe, destinatario y referencia en el orden correcto?

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Cómo se llega a la pantalla (navegación o inyección) y qué anuncia el lector | 4.1.3 Mensajes de estado | Build en preproducción y prueba con NVDA y VoiceOver tras una operación sintética |
| Manejador de «Volver al inicio» | 2.1.1 Teclado · 4.1.2 Nombre, función, valor | Código JS o build. Si solo navega, usar un `<a href>` con aspecto de botón |
| Justificante PDF | 1.1.1 · 1.3.1 · 1.3.2 · 2.4.2 · 3.1.1 (aplicados al documento) | Entregar un PDF de muestra con datos sintéticos y revisarlo con PAC y un lector de pantalla |
| Renderizado con zoom y reflow | 1.4.4 · 1.4.10 | Prueba en navegador al 200 % y a 320 px |

## 8. Observaciones
- **Referencia (`dd.ref`):** añadir una alternativa legible, por ejemplo `aria-label` con los dígitos agrupados de forma explícita, si la prueba con lector confirma que se lee mal.
- **Página completa (`.estado`):** si la pantalla es una página nueva, `role="status"` sobra. Basta el título, o el foco en el `h1`. Evita anuncios duplicados.

No he guardado el informe en ningún archivo.
