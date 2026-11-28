# Comprobaciones técnicas · caso A (`demo/pantalla-firma.html`)

> 23 nov 2026 · Claude, en una sesión **informada**: había leído la hoja, S1.B y las pasadas de Codex. Por eso no vale como ejecución a ciegas. Son aclaraciones posteriores a la v0.4 de la hoja; la evidencia original no se ha tocado.
> Entrada: sha256 `351d74a210ea608c0876fc74d9a4c70d65f7da91719e9ae04c39946737f48b47`. Herramientas: Playwright 1.63 con Chromium 153.0.8010.12 (árbol de accesibilidad por CDP `Accessibility.getFullAXTree`) y el cálculo de contraste de WCAG. WebKit no está instalado en el contenedor: el nombre calculado en Safari no se ha comprobado; solo hay el anuncio de VoiceOver (prueba de Francia). Script: `comprobar-caso-a.js` (en esta carpeta).

## 1. Nombre y descripción accesibles (Chromium)

| Elemento | Rol | Nombre calculado | Fuente | Descripción | Estado |
|---|---|---|---|---|---|
| `input.code` | textbox | «······» (seis puntos) | atributo `placeholder` | ninguna | `invalid=false`, `required=false`; `validity.valid=true`; sin `aria-invalid` |
| `.top .icon-btn` | button | «←» | contenido | ninguna | — |
| `button.btn` | button | «Firmar» | contenido | ninguna | — |
| `a.link` | link | «¿No has recibido el código?» | contenido | ninguna | — |
| documento | RootWebArea | «Firma» | `<title>` | — | — |

Marcado relevante: `<p class="help">Introduce el código que te hemos enviado al móvil terminado en **47</p>` y `<input class="code err" type="text" maxlength="6" placeholder="······">`, sin `label`, `aria-label`, `aria-labelledby` ni `aria-describedby`.

**Lectura.** En Chromium el nombre **no está vacío**: son los puntos del placeholder. La regla ACT de W3C da por bueno un placeholder como nombre no vacío, y superarla no garantiza un etiquetado adecuado. axe (regla `label`) lo dio por superado por lo mismo. En Safari, VoiceOver anunció «objeto de entrada de tipo campo de texto» **sin un nombre identificativo** (no se puede saber si el nombre calculado de WebKit es vacío o son puntos que VoiceOver no verbaliza). En los dos casos, el nombre no contiene el texto visible que identifica el campo.

**Botón «←».** El nombre calculado es el carácter «←»; «Flecha izquierda, botón» es la verbalización de VoiceOver, no la cadena del nombre. La función es `history.back()` (volver).

## 2. Foco del campo

Tras dos Tab en Chromium, el foco está en `input.code`: `outline-style: none`, borde `#e53935` igual que sin foco, cursor (`caret-color`) negro `#000000` sobre fondo blanco (21:1). En Safari, prueba de Francia: con Tab el foco llega al campo y la barra de inserción se ve con claridad.

## 3. Contrastes (fondo de la tarjeta `.box`, `#ffffff`)

| Elemento | Color | Tamaño | Relación | Mínimo |
|---|---|---|---|---|
| `p.help` | `#b4b4b4` | 13 px, normal | 2,07:1 | 4,5:1 |
| `div.timer` | `#999999` | 12 px, normal | 2,85:1 | 4,5:1 |
| `div.error` | `#e53935` | 12 px, normal | 4,23:1 | 4,5:1 |
| `a.link` | `#8aa4c0` | 12 px, normal | 2,58:1 | 4,5:1 |
| Borde del campo con `err` (estado mostrado) | `#e53935` | — | 4,23:1 | 3:1 |
| Borde del campo sin `err` (no se muestra) | `#e3e3e3` | — | 1,28:1 | 3:1 |
| Cursor del campo | `#000000` | — | 21:1 | 3:1 |
| Placeholder (color por defecto de Chromium) | `#757575` | 22 px | 4,61:1 | 4,5:1 |

## 4. Geometría de objetivos (2.5.8)

| Objetivo | 390 px de ancho | 320 px de ancho |
|---|---|---|
| `.icon-btn` | 20 × 20 en (16, 18) | igual |
| `input.code` | 322 × 48 | 252 × 48 |
| `button.btn` | 322 × 46, termina en y = 361 | 252 × 46, termina en y = 377 |
| `a.link` | 322 × **15**, empieza en y = 375 | 252 × **15**, empieza en y = 391 |

- `.icon-btn` es menor de 24 × 24. El círculo de 24 px centrado en (26, 28) no corta ningún otro objetivo (el siguiente, el campo, empieza en y = 201; el texto «Banco Lumen» no es un objetivo). **Cumple por la excepción de espaciado.**
- `a.link` mide 15 px de alto (dato nuevo de esta comprobación). El círculo de 24 px centrado en él abarca de y = 370,5 a 394,5 (390 px) y de 386,5 a 410,5 (320 px). El botón termina en 361 y 377: no se cortan. **Cumple por la excepción de espaciado.**

## 5. Aislamiento del material que recibe el agente

- El examen copia al aula el plugin de `v0.8.0` **sin carpetas `evals`** (`evals/examen-accesibilidad.sh`, línea 64), así que `evals/casos.md` no llega al agente. Sí llega el `CLAUDE.md` de `v0.8.0`, que **nombra** `demo/problemas-sembrados.md` para prohibir leerlo; el archivo no está en el aula.
- **Riesgo encontrado:** las referencias de la skill de heurísticas, que sí están en el aula, describen esta pantalla con detalle: `evaluating-heuristics/reference/lineas-rojas.md` («"Error 4012" en la firma», «un botón "Firmar" sin importe…», «solo "Procesando..."») y `reference/heuristicas.md` (`one-time-code`, referencia agrupada, reenviar código). La skill de accesibilidad tiene ejemplos genéricos de banca, por ejemplo: «Firmar sin ver de forma accesible importe ni destinatario» (SKILL.md, línea 131).
- En S1.B, el agente **no leyó** esas referencias de heurísticas (traza: skill de accesibilidad, la pantalla, `templates/informe.md`, `reference/productos-regulados.md` y el script de contraste).
- **Consecuencia:** S1.A ya se definió como consistencia en una pantalla que la demo conoce. Hay que declararlo, y conviene que el verificador marque cualquier lectura de `evaluating-heuristics/reference/` en las ejecuciones de accesibilidad. En T14 (heurísticas) la contaminación es directa: las referencias se escribieron a partir de esta pantalla.

## 6. Huellas de lo que se congela

| Pieza | Versión | sha256 |
|---|---|---|
| Pantalla de entrada | — | `351d74a210ea608c0876fc74d9a4c70d65f7da91719e9ae04c39946737f48b47` |
| Skill `auditing-accessibility/SKILL.md` | `v0.8.0` (`6443de6`) | `107e24104a35129921df53a1cbaf3e77100435949dce5928bfc992c5d110c7ba` |
| `CLAUDE.md` del aula | `v0.8.0` | `6394c0f264cfd7643def1c8cceebb2e00f3f98823d4da84c3c36d69865f2c510` |
| Rúbrica común (hoja sellada de S1.C, sección 2) | v1.4, commit `d6ad9e3` | `f4d70bbc0672f0143df8f4bfd441569a229badde14a0e1848c4ba2c9e6b1c295` |
| Decisiones F1-ADR-004, 007 y 008 | `fases/f1-accesibilidad/decisiones.md` v1.12 del proyecto | (documento del proyecto; se copia al repo en el pre-registro) |
