# S1.B · axe frente al agente en `demo/pantalla-firma.html`

> Versión 1.1 · 22 nov 2026 · **Aprobada por Francia** (R6, R7, CA7, CA8 de la spec de la Fase 1, v1.12; F1-ADR-007). Cambios en 1.1: recuento WCAG corregido (7, no 6); capturas de axe; regla de puntuación y tratamiento de las filas dudosas aprobados.
> Hoja usada: `demo/problemas-sembrados.md` (15 problemas). **No es una hoja sellada ni pre-registrada**: se escribió para la demo en octubre y no pasó la revisión de S1.C (T13). Las filas marcadas ⚠️ tienen dudas sobre la propia hoja; se dejan como están y no se recalifican aquí.

## Fuentes

| Fuente | Qué es | Dónde |
|---|---|---|
| axe | axe-core 4.14.1 (@axe-core/playwright 4.14.0, Chromium headless), etiquetas `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa`, `wcag22aa`, vista 390 × 844, misma configuración que S1.C. 22 nov 2026, 15:21 CET. | `pantalla-firma.axe.json` (sha256 `94c67a04…87d7`) y `resumen.txt` |
| Agente | Plugin `design-team` de `v0.8.0` (`6443de6`), entorno de referencia de S1.C (`bash evals/examen-accesibilidad.sh firma`), 1 ejecución, 22 nov 2026, 15:24 CET. Entrada: código HTML. | `evals/archivo/accesibilidad/comparacion-axe/pantalla-firma/ejecucion-1/` |

Comprobación de la ejecución del agente: `entorno.txt` cumple el criterio de S1.C (solo `design-team 0.8.0` más los plugins integrados de Claude Code, los mismos que en S1.C; 0 MCP; 23 skills, ninguna de accesibilidad ajena; 6 herramientas). `verificacion.md`: sin escrituras ni fuentes fuera del aula; un aviso «revisar» por un bucle `for` denegado y después `python3 scripts/contraste.py` ejecutado (solo lectura, el mismo patrón que en S1.C).

## Leyenda

- **sí:** identifica el defecto descrito en la hoja.
- **parcial:** identifica solo una parte de un problema con varias partes, o lo deja como «no verificable».
- **no:** no lo identifica.
- **Cómo lo da el agente:** *WCAG* = hallazgo en la tabla de incumplimientos; *riesgo* = sección «Riesgos de producto»; *obs.* = «Observaciones»; *evid.* = «No verificable» o «Evidencia necesaria».

## Tabla

| # | Problema (hoja de la demo) | axe | Agente | Cómo lo da el agente | Nota |
|---|---|---|---|---|---|
| 1 | No se ve importe, destinatario ni concepto antes de firmar (3.3.4) | no | sí | riesgo R1 + evid. (3.3.4) | No lo da como incumplimiento porque falta la pantalla anterior. |
| 2 | Campo sin etiqueta, solo placeholder | no | sí | WCAG #2 | axe da la regla `label` como superada: acepta el placeholder como nombre. |
| 3 | Sin `autocomplete="one-time-code"` ni `inputmode="numeric"` (1.3.5) | no | sí | obs. | ⚠️ `one-time-code` no está en la lista de propósitos de 1.3.5; la hoja puede estar mal. |
| 4 | Ayuda #b4b4b4 (2,07:1) y temporizador #999 (2,85:1) | sí | sí | WCAG #5 y #7 | axe da 2,84:1 para el temporizador (redondeo). |
| 5 | «Error 4012» sin causa ni solución y no asociado al campo | no | sí | WCAG #3 | |
| 6 | Error: solo color (1.4.1), texto 4,23:1 (1.4.3), borde normal 1,28:1 (1.4.11), estado no anunciado (4.1.3) | parcial | parcial | WCAG #8 (1.4.3), #9 (1.4.11), #3 (sin `aria-invalid` ni asociación) | axe: solo el contraste del texto. Agente: no cita 1.4.1 ni 4.1.3. ⚠️ El error tiene texto, así que 1.4.1 es dudoso. |
| 7 | Caduca en 45 s sin ampliar ni reenviar visible (2.2.1) | no | parcial | evid. (2.2.1) | Sin script, el agente no lo puede confirmar. ⚠️ Sí hay enlace de reenvío visible («¿No has recibido el código?»). |
| 8 | El temporizador no se anuncia (4.1.3) | no | no | — | ⚠️ Anunciar cada segundo no es lo que pide 4.1.3; criterio por revisar. |
| 9 | Volver solo con flecha: sin nombre accesible y 20 × 20 px (4.1.2, 2.5.8) | no | sí | obs. (`aria-label="Volver"`) | ⚠️ axe y agente coinciden: tiene nombre («←») y cumple 2.5.8 por la excepción de espaciado. La hoja parece incorrecta en los dos criterios. |
| 10 | «Procesando...» sin anunciar y sin protección contra doble pulsación | no | sí | WCAG #4 (4.1.3) + riesgo R2 | |
| 11 | Referencia de 19 dígitos sin agrupar | no | sí | obs. | Problema de heurísticas, no de WCAG. |
| 12 | Enlace #8aa4c0 (2,58:1) a 12 px | sí | sí | WCAG #6 | axe: 2,57:1. |
| 13 | `outline:none`: sin foco visible (2.4.7) | no | sí | WCAG #1 (línea roja) | No automatizable con axe. |
| 14 | Falta `lang` y el título es genérico (3.1.1, 2.4.2) | parcial | sí | WCAG #10 (`lang`) + obs. (título) | axe da `document-title` como superada: solo comprueba que exista. |
| 15 | «**47» confuso para un lector de pantalla | no | sí | obs. | Contenido, no WCAG estricto. |

## Recuentos

| | sí | parcial | no |
|---|---|---|---|
| axe | 2 (4, 12) | 2 (6, 14) | 11 |
| Agente | 12 | 2 (6, 7) | 1 (8) |

De los 12 «sí» del agente, 7 los da como incumplimiento WCAG (2, 4, 5, 10, 12, 13 y el `lang` de la 14), y el resto como riesgo, observación o evidencia necesaria (1, 3, 9, 11, 15 y el título de la 14).

**Fuera de los 15:**
- axe: 0 violaciones. 1 «incomplete»: contraste de `.icon-btn`, que no puede calcular porque el contenido es un símbolo.
- Agente: estructura sin `h1` y cabecera como `div` (obs.), aviso de que no se comparta el código (riesgo R3). Ninguno se adjudica aquí.

**Lo que axe encuentra y el agente no:** nada. Todo lo que axe marca (4 contrastes y `lang`) está también en el informe del agente (CA8).

## Capturas de axe

- `01-axe-violaciones.png`: los 5 nodos con violación (4 contrastes y `lang`), marcados en la página renderizada.
- `02-axe-superadas-y-pendientes.png`: las reglas superadas que importan para esta comparación (`label` acepta el placeholder; `document-title` solo comprueba que exista; `button-name` y `target-size` coinciden con el agente) y el único «incomplete».

Se generan con `capturas-axe.js` a partir de la salida en bruto; no añaden datos. Revisadas con OCR: sin rutas ni nombres del equipo (regla 8).

## Regla de puntuación y filas dudosas (F1-ADR-007)

- Se aplica la regla de S1.C: una semilla cuenta como detectada si el agente identifica su defecto, aunque lo dé como observación, riesgo o evidencia necesaria y no como incumplimiento WCAG. La detección y la forma de darla se publican por separado.
- Las filas marcadas ⚠️ **no se recalifican**. Esta tabla se publica contra la hoja de la demo tal como estaba. La hoja se revisa en T13 como versión nueva, con el motivo de cada fila y la Understanding de W3C como árbitro; esa versión rige S1.A. Si se calcula una cifra de S1.B con la hoja corregida, se publica aparte como enmienda, junto a esta y nunca en su lugar (como N02 en S1.C).

## Lectura

axe y el agente no compiten: miden cosas distintas. axe confirma de forma reproducible lo que se puede calcular (contraste, `lang`), y en eso coinciden. Lo que decide si esta pantalla se puede usar (foco visible, etiqueta real del campo, error comprensible, estado tras firmar, resumen antes de mover dinero) no es automatizable o axe lo da por bueno: la regla `label` acepta un placeholder y `document-title` acepta «Firma». Ahí está el valor del agente.

**Límites:**
- 1 ejecución del agente (la consistencia es S1.A).
- La hoja de la demo no está sellada y tiene al menos 4 filas dudosas (3, 6, 8, 9; también la 7 en su descripción). Por eso no se compara con el umbral antiguo de la demo («≥ 11 de 15»).
- El agente leyó el código; axe, la página renderizada.
- Francia aún no ha revisado esta tabla.
- Misma persona diseña, ejecuta y revisa (P9).
