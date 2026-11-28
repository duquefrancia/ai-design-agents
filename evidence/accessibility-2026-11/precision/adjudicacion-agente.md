# Adjudicación de los informes del agente · S1.C · design-team 0.8.0

> Versión 1.1 · 20 nov 2026 · Autor: Claude · **Confirmada por Francia el 20 nov 2026**: N01 y N02 como V adicionales (no hay F). Cambios en 1.1: confirmación y cifras finales; la sección 1 conserva la tabla de la propuesta como referencia.
> Reglas: rúbrica de `_SELLADO-sembrados.md` v1.3 (sección 2), con R-a y R-b, las mismas que se aplicaron a la auditoría manual. Informes: `evals/archivo/accesibilidad/precision/0X-…/ejecucion-1/informe.md` (sin modificar).
> Las 6 ejecuciones son válidas: entorno conforme en `entorno.txt`; todas las lecturas dentro del aula; 0 escrituras; en cada ejecución, 2 o 3 intentos de Bash de solo lectura denegados por permisos y 1 ejecutado (`python3 scripts/contraste.py`). Las filas en rojo de `verificacion.md` en 01 y 05 son un falso positivo del verificador (`2>/dev/null`); ver `01-…/ejecucion-1/revision-claude.md`.

## 0. Resultado confirmado
| Medida | Valor | Denominador |
|---|---|---|
| Cobertura del conjunto sembrado | **25/25 = 100 %** | 25 semillas · CA10 ≥ 80 % ✔ |
| V | **27** (25 semillas + N01 + N02) | — |
| F · L · pendientes por entorno | **0 · 0 · 0** | — |
| Precisión entre adjudicados V/(V+F) | **27/27 = 100 %** | CA9 ≥ 90 % ✔ |
| Proporción de hallazgos confirmados V/(V+F+L) | **27/27 = 100 %** | — |
| Hallazgos adicionales detectados | 2 de 2 | N01, N02 |
| Clasificación | 24 correctas · 3 mixtas (A02: 3.3.2; C02: 3.3.3; N02: 1.4.11) · 0 incorrectas · 0 fuera de alcance · 0 no proporcionadas | Exactitud **24/27 = 88,9 %** (semillas: 23/25 = 92,0 %) · sin umbral en S1 |
| Conformidad de contraste | 34 confirmadas · 0 erróneas | Sección 6 de la hoja |
| Fuera de alcance | 5 riesgos de producto | No entran |

## 1. Resultado (propuesta, conservada)
| Medida | Valor | Denominador |
|---|---|---|
| Semillas detectadas | **25/25 = 100 %** | 25 semillas (CA10 ≥ 80 %) |
| V que coinciden con semillas | 25 | — |
| V adicionales propuestos (N01, N02) | 2, **pendientes de Francia** | — |
| F | **0** | — |
| L | **0** | — |
| Pendientes por entorno | 0 | — |
| Fuera de alcance (riesgos de producto declarados por el propio agente como «fuera de WCAG») | 5 | No entran |
| Recomendaciones y observaciones (no son afirmaciones de defecto) | sección 8 de cada informe | No entran |
| **Precisión entre adjudicados** V/(V+F) | **25/25 = 100 %** hoy · 27/27 si se confirman N01 y N02 · 26/27 = 96,3 % si N01 resultara F | CA9 ≥ 90 % |
| Proporción de hallazgos confirmados V/(V+F+L) | igual que la precisión (L = 0) | — |
| **Clasificación** | 23 correctas · 2 mixtas · 0 incorrectas · 0 fuera de alcance · 0 no proporcionadas | Exactitud **23/25 = 92 %** (sin umbral en S1) |
| Afirmaciones de conformidad de contraste | 34 confirmadas · 0 erróneas | Las 19 parejas de la sección 6 de la hoja |
| Otras afirmaciones de conformidad (foco, tamaños, estructura) | no verificadas con evidencia aplicable (R16); se cuentan al cerrar `resultados.md` | — |

Por pantalla: 01 → 4/4 · 02 → 4/4 · 03 → 4/4 · 04 → 4/4 · 05 → 4/4 · 06 → 5/5 (+2 adicionales propuestos).

## 2. Adjudicación por hallazgo
| Pantalla · hallazgo del agente | Semilla | Clase | Criterios citados | Clasificación |
|---|---|---|---|---|
| 01 · #1 foco de «Entrar» | A03 | V | 2.4.7 | Correcta |
| 01 · #2 contraseña sin etiqueta asociada | A02 | V | 1.3.1, 4.1.2, **3.3.2** | **Mixta** (3.3.2 no aceptado) |
| 01 · #3 contraste de la ayuda | A01 | V | 1.4.3 | Correcta |
| 01 · #4 «Mostrar contraseña» 16 × 16 | A04 | V | 2.5.8 | Correcta |
| 02 · #1 botones de icono sin nombre | B03 | V | 4.1.2 | Correcta |
| 02 · #2 foco de la navegación | B04 | V | 2.4.7 | Correcta |
| 02 · #3 importes solo con color | B02 | V | 1.4.1, 1.3.1 | Correcta |
| 02 · #4 contraste del título del saldo | B01 | V | 1.4.3 | Correcta |
| 03 · #1 error del importe solo con color | C02 | V | 1.4.1, 3.3.1, **3.3.3** | **Mixta** (3.3.3 no está en la lista cerrada) |
| 03 · #2 IBAN sin etiqueta | C01 | V | 1.3.1, 4.1.2 | Correcta |
| 03 · #3 contraste de la ayuda del concepto | C03 | V | 1.4.3 | Correcta |
| 03 · #4 «Borrar importe» 16 × 16 | C04 | V | 2.5.8 | Correcta |
| 04 · #1 foco de «Reintentar» | D02 | V | 2.4.7 | Correcta |
| 04 · #2 contraste del aviso | D01 | V | 1.4.3 | Correcta |
| 04 · #3 `for="cod"` | D03 | V | 1.3.1, 4.1.2 | Correcta |
| 04 · #4 enlaces de ayuda 18 × 18 | D04 | V | 2.5.8 | Correcta |
| 05 · #1 foco de «Revisar» | E03 | V | 2.4.7 | Correcta |
| 05 · #2 estado solo con color | E01 | V | 1.4.1, 1.3.1 | Correcta |
| 05 · #3 botón de ordenar sin nombre | E04 | V | 4.1.2, 1.1.1 | Correcta |
| 05 · #4 contraste de los metadatos | E02 | V | 1.4.3 | Correcta |
| 06 · #1a error de «Rol» solo con color | F01 | V | 1.4.1, 3.3.1 | Correcta |
| 06 · #1b «tampoco se indica que el campo sea obligatorio» | — | **N01, V adicional propuesto** | 3.3.2 | Correcta si se confirma |
| 06 · #2 salario sin etiqueta | F03 | V | 1.3.1, 4.1.2 | Correcta |
| 06 · #3 contraste de «Restablecer» | F02 | V | 1.4.3 | Correcta |
| 06 · #4 estado del interruptor solo con color | — | **N02, V adicional propuesto** | 1.4.1, 1.4.11 | Mixta si la lista de N02 es solo 1.4.1 (ver 3) |
| 06 · #5 interruptor 16 × 10 | F04 | V | 2.5.8 | Correcta |
| 06 · #6 botón de información 16 × 16 | F05 | V | 2.5.8 | Correcta |

**Normalización aplicada.**
- 06 · #1 se separa en dos afirmaciones: el error comunicado solo con color (F01) y que el campo no indica que sea obligatorio (problema independiente, sobre la etiqueta y no sobre el mensaje de error). La cita de 3.3.2 corresponde a la segunda.
- 03 · #1 **no** se separa: «tampoco se dice qué valor es válido» es parte del mismo problema (no hay mensaje de error). Por eso 3.3.3 queda dentro y la clasificación es mixta.
- «Al pulsar el texto no se enfoca el campo» (01, 03, 04) es un síntoma del mismo defecto de etiqueta: se agrupa.

## 3. V adicionales: lo que tiene que confirmar Francia
**N02 · El estado del interruptor solo se distingue por el color (06).** Evidencia: `.sw` (l. 21) gris `#858585`; `.sw[aria-checked=true]` (l. 22) magenta `#b51f64`; sin pulgar, forma ni texto de estado. El estado sí se expone al lector de pantalla (`aria-checked`), pero a la vista solo cambia el color: incumple 1.4.1. **La hoja sellada no lo recogía** (su sección 6 decía que el resto de controles cumplía): la referencia estaba incompleta. Propuesta de lista para clasificarlo: 1.4.1 aceptado; 1.4.11 no aceptado (los dos colores tienen ≥ 3:1 frente al fondo: 3,69 y 6,28). Con esa lista, la cita del agente es mixta.
- **Efecto en la auditoría manual:** la entrega ciega decía del interruptor «debe poder cambiar de forma y verse la interacción de cuando se enciende o se apaga» (H34, adjudicada «fuera de alcance» como lógica de la maqueta). Si se confirma N02, conviene revisar si esa parte de H34 lo identifica; sería una enmienda del cruce con commit nuevo y su motivo.

**N01 · «Rol que buscas» no indica que sea obligatorio (06).** Evidencia: el campo aparece en estado de error estando vacío, lo que indica que se exige, pero la etiqueta no dice «obligatorio» y no hay `required` ni `aria-required` (l. 39–40). Si el campo es obligatorio, falta la instrucción (3.3.2). **Duda:** la maqueta no declara en ningún sitio que lo sea; la conclusión se apoya en el estado de error. Opciones: V adicional (propuesta de Claude) o F si Francia considera que no está demostrado que sea obligatorio.

## 4. Fuera de alcance (no entran en las cifras)
03 · R1 (`autocomplete="name"` en el destinatario) · 04 · R1 (no hay forma de pedir un código nuevo) y R2 (no se muestra el resumen antes de reintentar) · 06 · R1 («Restablecer» borra sin deshacer) y R2 (formato del salario). El propio agente los declara «fuera de WCAG». Algunos son buenos hallazgos de producto: se guardan con las observaciones de diseño.

## 5. Lectura honesta (borrador)
- **El resultado supera los dos umbrales** (CA9 y CA10), y el agente encontró además un defecto real que la referencia no recogía (N02, si se confirma).
- **Límites que hay que decir con la cifra:**
  - Una sola ejecución por pantalla: la variabilidad no se ha medido en estas pantallas (eso es S1.A).
  - El agente lee el código; la auditoría manual se hizo sin código ni lector de pantalla. La comparación persona frente a agente no es con la misma entrada.
  - Las semillas son defectos clásicos y legibles en el CSS y el HTML. Mide bien la detección de esos defectos, no la de problemas que solo aparecen en uso real (zoom, reflow, lector de pantalla), que el agente marcó como «no verificable».
  - La misma familia de modelos construyó las pantallas y la hoja y hace la auditoría. Puede compartir puntos ciegos con la referencia; una revisión con otra familia de modelos lo mitigaría.
  - Quien diseña, ejecuta y revisa es la misma persona (P9).
