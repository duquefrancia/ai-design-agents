## 1. Incumplimientos A/AA

La revisión estática del HTML y el CSS de `pantalla.html` no permite confirmar ningún incumplimiento de WCAG 2.2 A/AA.

| # | Elemento (selector CSS) | Defecto en una frase | Criterio WCAG (número y nivel) | Evidencia en el código | Pasaje de la Understanding de W3C que lo respalda (cita breve + URL) | Confianza (alta / media / baja) |
|---|---|---|---|---|---|---|

## 2. Casos discutibles

- **`button.btn` — 2.4.6 Encabezados y etiquetas (AA).** A favor: «Volver al inicio» describe una acción que el botón no realiza. En la línea 45 se declara `type="button"` y el archivo carece de `onclick` o de otra lógica que le asigne una acción. En contra: la etiqueta describe con claridad el propósito previsto del control. Que ese propósito no esté implementado puede considerarse un fallo funcional, y la ausencia de la acción afecta por igual al puntero y al teclado, por lo que tampoco demuestra un incumplimiento de 2.1.1 Teclado (A). [Understanding 2.4.6](https://www.w3.org/WAI/WCAG22/Understanding/headings-and-labels.html), [Understanding 2.1.1](https://www.w3.org/WAI/WCAG22/Understanding/keyboard.html)

## 3. Comprobado y conforme

**1.4.3 Contraste mínimo (AA).** Relaciones calculadas con la luminancia relativa de los colores del CSS. Todos los textos superan 4,5:1, incluido el de menor contraste. [Understanding 1.4.3](https://www.w3.org/WAI/WCAG22/Understanding/contrast-minimum.html)

| Elemento | Tamaño | Texto / fondo | Relación |
|---|---:|---|---:|
| `header p` | 16 px | `#ffffff` / `#0b3d6e` | 11,01:1 |
| `h1` | 22 px | `#1c1b19` / `#ffffff` | 17,21:1 |
| `.estado p` | 16 px | `#1c1b19` / `#e7f4ec` | 15,20:1 |
| `h2` | 18 px | `#1c1b19` / `#ffffff` | 17,21:1 |
| `dl dt` | 16 px | `#595959` / `#ffffff` | 7,005:1 |
| `dl dd`, incluida `.ref` | 16 px | `#1c1b19` / `#ffffff` | 17,21:1 |
| `button.btn` | 16 px | `#ffffff` / `#0b3d6e` | 11,01:1 |
| `a.link` | 16 px | `#0b3d6e` / `#ffffff` | 11,01:1 |

- **1.1.1 Contenido no textual (A) y 1.4.1 Uso del color (A).** El icono de `.estado` está oculto a las tecnologías de asistencia con `aria-hidden="true"` y el texto comunica el mismo resultado. El enlace se distingue también mediante el subrayado. [Understanding 1.1.1](https://www.w3.org/WAI/WCAG22/Understanding/non-text-content.html), [Understanding 1.4.1](https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html)
- **1.3.1 Información y relaciones (A) y 1.3.2 Secuencia significativa (A).** `header` y `main` identifican las regiones, `h1` y `h2` expresan la jerarquía, y el `dl` contiene seis pares `dt`/`dd`. El orden de lectura del HTML conserva cada término seguido de su valor. [Understanding 1.3.1](https://www.w3.org/WAI/WCAG22/Understanding/info-and-relationships.html), [Understanding 1.3.2](https://www.w3.org/WAI/WCAG22/Understanding/meaningful-sequence.html)
- **2.4.2 Titulado de páginas (A) y 3.1.1 Idioma de la página (A).** El título «Transferencia realizada · Banco Lumen» identifica la pantalla y `html[lang="es"]` declara el idioma del contenido. [Understanding 2.4.2](https://www.w3.org/WAI/WCAG22/Understanding/page-titled.html), [Understanding 3.1.1](https://www.w3.org/WAI/WCAG22/Understanding/language-of-page.html)
- **2.4.3 Orden del foco (A), 2.5.3 Etiqueta en el nombre (A) y 4.1.2 Nombre, función, valor (A).** Los dos controles nativos siguen el orden visual y del documento, primero el botón y luego el enlace. Sus nombres accesibles se obtienen de sus respectivas etiquetas visibles. El texto del enlace identifica el propósito declarado de descargar el justificante, conforme a 2.4.4 (A) en cuanto a la etiqueta. [Understanding 2.4.3](https://www.w3.org/WAI/WCAG22/Understanding/focus-order.html), [Understanding 2.5.3](https://www.w3.org/WAI/WCAG22/Understanding/label-in-name.html), [Understanding 4.1.2](https://www.w3.org/WAI/WCAG22/Understanding/name-role-value.html), [Understanding 2.4.4](https://www.w3.org/WAI/WCAG22/Understanding/link-purpose-in-context.html)
- **1.4.11 Contraste no textual (AA) y 2.4.7 Foco visible (AA).** Ambos controles tienen un contorno `:focus-visible` de 3 px, separado 3 px, con **11,01:1** contra el fondo blanco adyacente. El relleno del botón también alcanza **11,01:1** contra ese fondo. El fondo verde claro de `.estado` tiene **1,13:1** frente al blanco, pero el resultado ya se comunica por texto y su borde verde contrasta **5,74:1** con el relleno y **6,50:1** con el blanco. [Understanding 1.4.11](https://www.w3.org/WAI/WCAG22/Understanding/non-text-contrast.html), [Understanding 2.4.7](https://www.w3.org/WAI/WCAG22/Understanding/focus-visible.html)
- **2.4.11 Foco no oculto (mínimo) (AA) y 2.5.8 Tamaño del objetivo (mínimo) (AA).** En el CSS entregado no hay capas superpuestas que oculten los controles al recibir foco. El botón ocupa todo el ancho disponible y tiene una altura mínima de 48 px. El enlace tiene una altura mínima de 44 px y su etiqueta le da un ancho superior a 24 px en la presentación base. Ambos superan el mínimo de 24 × 24 px. [Understanding 2.4.11](https://www.w3.org/WAI/WCAG22/Understanding/focus-not-obscured-minimum.html), [Understanding 2.5.8](https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html)

## 4. No verificable con este archivo

- **Ampliación, reajuste y espaciado — 1.4.4, 1.4.10 y 1.4.12 (AA).** La revisión fue estática. Hace falta renderizar la pantalla con ampliación del texto al 200 %, con una ventana gráfica de 320 px CSS de ancho y con los cuatro ajustes de espaciado aplicados a la vez. La cuadrícula de dos columnas del `dl` es el punto principal donde comprobar si hay desbordamiento, recorte o pérdida de contenido. [Understanding 1.4.4](https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html), [Understanding 1.4.10](https://www.w3.org/WAI/WCAG22/Understanding/reflow.html), [Understanding 1.4.12](https://www.w3.org/WAI/WCAG22/Understanding/text-spacing.html)
- **Llegada a la confirmación — 4.1.3 Mensajes de estado (AA).** `.estado[role="status"]` contiene el mensaje desde el HTML inicial. Hace falta ver la transición desde el paso anterior. Si se carga una página nueva, la confirmación se entrega con un cambio de contexto. Si el mensaje aparece sin cambio de contexto, habría que comprobar que el navegador y el lector de pantalla pueden presentarlo sin mover el foco. [Understanding 4.1.3](https://www.w3.org/WAI/WCAG22/Understanding/status-messages.html)
- **Prevención de errores en la transferencia — 3.3.4 (AA).** Hace falta ver el flujo y comprobar si la operación puede revertirse, si los errores de entrada se detectan y pueden corregirse, o si existe un paso para revisar, confirmar y corregir los datos antes del envío definitivo. El resumen posterior no permite comprobar ninguna de esas condiciones. [Understanding 3.3.4](https://www.w3.org/WAI/WCAG22/Understanding/error-prevention-legal-financial-data.html)
- **Bloques repetidos — 2.4.1 Evitar bloques (A).** Esta pantalla identifica el contenido principal con `main`. Harían falta otras páginas para saber qué bloques se repiten y comprobar si el mecanismo disponible permite saltarlos. [Understanding 2.4.1](https://www.w3.org/WAI/WCAG22/Understanding/bypass-blocks.html)
- **Justificante enlazado — 2.4.4 y 1.3.1 (A).** El `href` y `download` declaran el destino y la descarga. Comprobar que el destino corresponde al justificante anunciado requiere acceder al recurso. Evaluar la estructura accesible del propio PDF requiere examinar el documento. [Understanding 2.4.4](https://www.w3.org/WAI/WCAG22/Understanding/link-purpose-in-context.html), [Understanding 1.3.1](https://www.w3.org/WAI/WCAG22/Understanding/info-and-relationships.html)

## 5. Fuera de WCAG A/AA

- **Usabilidad.** «Volver al inicio» deja a la persona en la misma pantalla al activarlo.
- **Contenido.** «El dinero llegará hoy» expresa la fecha de llegada en términos relativos. Si la confirmación se vuelve a consultar otro día, «hoy» puede resultar ambiguo.