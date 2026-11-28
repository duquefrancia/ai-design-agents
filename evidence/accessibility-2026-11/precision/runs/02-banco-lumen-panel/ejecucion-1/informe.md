Contrastes calculados. Aquí va el informe completo.

# Auditoría de accesibilidad · Panel de inicio Banco Lumen (web)

## 1. Estado de aprobación
**No apto** · 🔴 4 · Crítico: 2 · 🟠 3 · Mayor: 2 · 🟡 2 · Moderado: 0 · ⚪ 1 · Leve: 0

**Motivo:** hay 4 incumplimientos de nivel A o AA confirmados y 2 líneas rojas.

**Líneas rojas:**
- **Foco invisible.** `nav a:focus{outline:0}` quita el foco de la navegación principal y no pone otro estilo.
- **El color es lo único que distingue un ingreso de un cargo** en los movimientos (`.entra` / `.sale`).

**Resumen:** con lector de pantalla no se sabe qué hacen los dos botones de acción. Con teclado, el foco se pierde en la navegación. El texto del saldo no se lee bien y el signo de cada movimiento solo se ve por el color.

**Cumplimiento:** banca para consumidores. Los incumplimientos AA son riesgo bajo la European Accessibility Act y la Ley 11/2023. El detalle debe confirmarlo Compliance.

## 2. Entrada, alcance y trazabilidad
- **Tipo de entrada:** HTML con el CSS dentro del archivo.
- **Plataforma:** web móvil (viewport de 420 px como máximo).
- **Alcance:** 1 pantalla, el panel de inicio. Las pantallas a las que llevan los enlaces y botones no se han entregado.
- **Trazabilidad:**
  - Fecha: 2026-11-20
  - Skill: auditing-accessibility 0.8.0
  - Objeto evaluado: `pantallas/02-banco-lumen-panel.html`
  - Responsable de la revisión: pendiente de asignar

## 3. Hallazgos
| # | Criterio WCAG | Elemento | Evidencia | Severidad | Arreglo |
|---|---|---|---|---|---|
| 1 | 4.1.2 Nombre, función, valor (A) | Los dos `button.accion` (líneas 46–47) | Solo tienen un SVG con `aria-hidden="true"`. No tienen texto, `aria-label` ni `title`. El lector anuncia «botón» sin nombre. Son las acciones principales del inicio. Base 🟠 3; sube un nivel porque se usan cada vez que se entra. | 🔴 4 · Crítico | Poner una etiqueta visible bajo cada icono y, si no, `aria-label` con la función real. El equipo de producto debe confirmar qué hace cada botón; no lo deduzco del icono. [rápido] |
| 2 | 2.4.7 Foco visible (AA) | `nav a` (Inicio, Tarjetas, Perfil) | `nav a:focus{outline:0}` sin estilo alternativo. El subrayado de `aria-current` marca la página actual, no el foco. Es la navegación principal y está en cada uso. **Línea roja.** | 🔴 4 · Crítico | Borrar la línea 33. Añadir `nav a:focus-visible{outline:3px solid var(--bl-color-brand);outline-offset:3px}`, igual que en `.link`. [rápido] |
| 3 | 1.4.1 Uso del color (A) · 1.3.1 Información y relaciones (A) | `span.importe.entra` / `span.importe.sale` | Los importes no llevan signo. Ingreso y cargo solo se distinguen por el color (#1f6b3f frente a #b3261e). El lector lee «45,90 €» sin decir si entra o sale. Afecta a cómo se entiende el saldo. **Línea roja.** | 🟠 3 · Mayor | Poner signo en el texto («+1.850,00 €», «−45,90 €»; el menos debe ser U+2212 o «-»). Si hace falta, añadir texto oculto «Ingreso» o «Cargo». Mantener el color solo como refuerzo. [rápido] |
| 4 | 1.4.3 Contraste mínimo (AA) | `#saldo-titulo` («Saldo disponible · Cuenta Lumen terminada en 3307») | Texto #ffffff de 16 px y peso normal sobre #6fa8dc. Ratio 2,53:1; el mínimo es 4,5:1. Es el texto que identifica la cuenta y el saldo. | 🟠 3 · Mayor | Usar un token de fondo oscuro, por ejemplo `--bl-color-brand` (#0b3d6e), que da 11,01:1 con blanco. Otra opción: texto oscuro sobre una superficie clara. No usar el hex suelto #6fa8dc; ese color no es un token. [rápido] |

**No aplica:**
- 1.2.x: no hay audio ni vídeo.
- 3.3.x (errores en formularios): no hay formularios.
- 2.2.x: no hay límites de tiempo en el código.
- 2.5.7: no hay arrastre.
- 3.3.8: no hay autenticación en esta pantalla.

**Revisado y sin problemas (🟢 0):**
- **Contrastes que cumplen:**
  - Texto secundario #595959: 7,00:1.
  - Ingresos #1f6b3f: 6,50:1.
  - Cargos #b3261e: 6,54:1.
  - Enlaces y cifra #0b3d6e sobre blanco: 11,01:1.
  - Iconos sobre #f4f6f9: 10,17:1.
  - Borde de `.accion` #767676: 4,54:1.
- **Foco en `.accion` y `.link`:** tienen `:focus-visible` declarado.
- **Tamaño de los objetivos:** 48×48 en `.accion`, 48 px de alto en `nav a` y 44 px en `.link`. Todos superan 24×24.
- **Página:** tiene `lang="es"` y un `<title>` descriptivo.
- **Estructura:** encabezados h1 y h2 en buen orden, y `nav` con `aria-label`.
- **Zoom:** el viewport no bloquea el zoom.

## 4. Riesgos de producto (fuera de WCAG)
No he encontrado ninguno aparte de los hallazgos. El sentido de los movimientos (lente 4, lenguaje del sector) ya está en el hallazgo 3.

## 5. No verificable
- **Anuncio real con VoiceOver, TalkBack o NVDA.** Necesita una prueba en vivo.
- **Modo oscuro.** No hay `prefers-color-scheme`. Falta saber si el producto lo ofrece en otro sitio.
- **Reflow a 320 px y zoom al 200 %.** El CSS hace pensar que funciona, pero hay que comprobarlo en un navegador.
- **Destino de los enlaces** (`#movimientos`, `#tarjetas`, `#perfil`) **y de los botones de acción.** Esas pantallas no se han entregado.
- **Antigüedad del saldo.** Falta saber si hay que mostrar la hora de la última actualización. Es una pregunta para producto.

## 6. Prueba con personas usuarias de tecnologías de apoyo
- **Con lector de pantalla:** pedir que abra la acción principal (por ejemplo, enviar dinero) desde el inicio. Observar si identifica el botón correcto sin probar los dos.
- **Con lector de pantalla:** pedir que diga cuáles de los últimos movimientos son cargos y cuáles ingresos.
- **Solo con teclado:** recorrer la página hasta «Perfil». Observar si en cada momento se ve dónde está el foco.
- **Con baja visión o con luz fuerte:** leer qué cuenta y qué saldo se muestran en la tarjeta.

## 7. Evidencia necesaria
| Qué falta exactamente | Criterio A/AA que permite decidir | Cómo resolverlo |
|---|---|---|
| Función de cada `button.accion` | 4.1.2 y 2.4.6 (encabezados y etiquetas) | Que producto confirme qué hace cada botón, para escribir nombres correctos |
| Reflow a 320 px y zoom al 200 % | 1.4.10 y 1.4.4 | Probar en un navegador con el ancho y el zoom indicados |
| Anuncio real con lector de pantalla | 1.3.1 y 4.1.2 | Prueba en vivo con VoiceOver y NVDA tras aplicar los arreglos |

## 8. Observaciones
- **Iconos sin texto visible.** Los botones `.accion` no tienen texto. Añadir una etiqueta visible ayuda a todo el mundo, no solo a quien usa lector de pantalla. Esto está relacionado con el hallazgo 1.
- **Lista de movimientos.** Con un `aria-label` o `aria-labelledby` apuntando al h2, el lector anunciaría «Últimos movimientos, lista de 4 elementos».

Los 4 arreglos son [rápido]. Ninguno se da por corregido sin volver a probarlo después.
