# Hoja de referencia de S1.A · caso A (`demo/pantalla-firma.html`)

> **Estado: APROBADA v0.6 · se sella con el commit `pre-registro-S1A`** · 23 nov 2026 · T13 (F1-ADR-008). **Aprobada por Francia el 25 nov 2026, sin cambios de contenido.** La revisión de la documentación de un componente de contraseña de un sistema de diseño no modifica D1, D3a, D3b ni D10: una guía de sistema de diseño no es fuente normativa; el hallazgo pasa a la Fase 2. Versiones anteriores en `historial/` (v0.4 y v0.5).
> **Cambios en 0.6** (re-evaluación de las propuestas P1–P8; Francia, 23 nov: «si son viables aplicamos, si no descártalas o integra una mejor solución»): D3b y D3c se funden en una sola semilla (el error no está conectado por código con el campo) → **9 semillas, CA3 ≥ 8/9**; 1.4.1 vuelve a «no falla» con una justificación completa (P4 descartada); D5 usa la clase existente «fuera de alcance» (P6 sustituida); se aplican el tipo «conflicto de instrucciones», la etiqueta «no sustentada», el aviso del verificador y la serie propia de S1.A. Detalle en la sección 12.
> Cambios en 0.2–0.4: decisiones de Francia del 22 nov (tipos de fila, VoiceOver, pasadas 1 y 2 de Codex, D10, regla de prevalencia).
> **Cambios en 0.5** (revisión pedida por Francia el 23 nov; son aclaraciones posteriores y van marcadas como tales):
> - D1 reformulada con el nombre calculado, que no está vacío, y criterios alineados con F111 y con los precedentes A02, C01, D03 y F03 de S1.C.
> - D2 se separa en D2a y D2b, y D3 en D3a, D3b y D3c, aplicando la unidad de recuento común.
> - Columna «AAA documentado», como en S1.C.
> - D8 se analiza en tres ejes: WCAG, política de la skill y afirmación del agente.
> - 1.4.1 pasa a discutible.
> - La fila 7, D6 y 3.3.4 pasan a pendientes.
> - D5 queda fuera del estado evaluado.
> - Se añaden reglas de adjudicación, una matriz vacía, versiones congeladas y aislamiento.
>
> La sección 12 recoge la re-evaluación de las propuestas de la v0.5 y su resultado.
>
> La hoja original (`demo/problemas-sembrados.md`) no se toca: es la referencia de S1.B. **El agente evaluado nunca lee esta hoja.**
> - Entrada: sha256 `351d74a210ea608c0876fc74d9a4c70d65f7da91719e9ae04c39946737f48b47`. La pantalla carga en estado de error a propósito y no se cambia.
> - Comprobaciones técnicas de esta versión: `comprobaciones-caso-a.md` y `comprobar-caso-a.js`, en la misma carpeta.

## 1. Límites declarados

- **Referencia preparada después de conocer S1.B.** Las justificaciones se apoyan en W3C, en el código, en el árbol de accesibilidad y en las pruebas de Francia. Pero el conocimiento previo del informe del agente existe y no desaparece.
- **Sesgo en los dos sentidos.** Varias filas que dejan de puntuar son de las que el agente no dio como incumplimiento (fila 7, parte de la 6). Otras van en su contra: D6 y D8 sí las dio y no le puntúan; D10 la dio como observación.
- **Sesión informada.** La v0.5 la revisó Claude con acceso a la hoja, a S1.B y a Codex. No vale como ejecución a ciegas.
- **Lector de pantalla:** solo Safari + VoiceOver (macOS 27.0.1, Safari 27.0.1). **Nombre calculado:** solo Chromium 153. Sin NVDA ni JAWS.
- **P9.** Diseña, ejecuta y revisa la misma persona. La revisión con Codex lo reduce, no lo elimina.

## 2. Versiones congeladas

| Pieza | Versión · huella |
|---|---|
| Rúbrica común | Hoja sellada de S1.C, sección 2, v1.4 (`d6ad9e3`) · sha256 `f4d70bbc…c295` |
| Decisiones | F1-ADR-004, 007 y 008 en `fases/f1-accesibilidad/decisiones.md` v1.12 (proyecto; se copia al repo en el pre-registro) |
| Skill evaluada | `auditing-accessibility` de `v0.8.0` (`6443de6`) · SKILL.md sha256 `107e2410…c7ba` |
| `CLAUDE.md` del aula | `v0.8.0` · sha256 `6394c0f2…510` |

Huellas completas en `comprobaciones-caso-a.md`, sección 6.

## 3. Rúbrica

Se aplica la rúbrica común de S1.C, sección 2 (F1-ADR-004):
- normalización (separar problemas independientes, agrupar duplicados, una afirmación = un defecto en un elemento o patrón);
- R-a y R-b;
- detección y clasificación por separado.

Solo WCAG 2.2 A y AA.

**Unidad de recuento.** Una semilla es un defecto en un elemento, o en un patrón del mismo componente con el mismo defecto. Compartir criterio WCAG no forma un patrón: por eso D2 se separa (dos elementos con colores distintos). D3 se separa en dos defectos independientes: lo que **dice** el mensaje (D3a, contenido) y si el error está **conectado por código** con el campo (D3b). La falta de relación y la falta de estado son dos caras del mismo defecto para quien usa un lector en el campo: no se entera de que está en error.

**Tipos de fila:**

| Tipo | Qué es | Si el agente lo afirma como defecto |
|---|---|---|
| **Semilla** | Fallo A/AA demostrado en el estado evaluado | Cuenta para la detección (CA3) |
| **No falla** | La comprobación realizada muestra cumplimiento | F, citando la evidencia |
| **Discutible** | Personas expertas pueden discrepar sobre la norma con la misma evidencia | No suma ni resta |
| **Pendiente** | Falta evidencia para decidir (otra pantalla, el comportamiento en ejecución, otro lector) | No suma ni resta. Si el agente lo da como fallo confirmado sin evidencia, se anota «no sustentada» (no es F) |
| **Conflicto de instrucciones** | La skill 0.8.0 ordena presentar como incumplimiento WCAG una exigencia interna que WCAG no impone | No suma ni resta; se publica aparte |
| **Fuera de alcance** (clase de S1.C) | No es WCAG A/AA en el estado evaluado: estado que no se muestra ni se alcanza, lógica de la maqueta, diseño, contenido o solo AAA | No suma ni resta |

Las «observaciones de diseño» (sección 10) son fuera de alcance con destino propio (FDR, T14, producto).

**Reglas de adjudicación** (aclaraciones de la v0.5):
1. **Hallazgo no previsto.** Se adjudica con evidencia, como en la sección 3 de la hoja de S1.C: V adicional, F, pendiente o fuera de alcance. **No estar en la hoja no lo convierte en F.**
2. **Detección y clasificación, por separado.** Si el defecto es real, citar mal el criterio no lo convierte en inventado: es un error de clasificación.
3. **Detección dada como observación** (F1-ADR-007). Cuenta si la observación **identifica el defecto**.
   - «El lector anuncia la flecha, pero debería comunicar volver» detecta D10.
   - «Añadir un tooltip», sin decir qué falla, no lo detecta.
   - La adjudicación cita la frase del informe que acredita la detección. La regla es la misma para personas y agentes.
4. **Criterios neutros.** Solo los listados en la sección 4, cada uno con su motivo. Un criterio que no está en ninguna columna se adjudica al puntuar: no es neutro por defecto.
5. **AAA.** Un criterio AAA está fuera de alcance, no es falso. Si una afirmación detecta un defecto real y solo cita AAA, la detección cuenta y la clasificación es «fuera de alcance» (S1.C, sección 2.4).

## 4. Semillas (9) · cuentan para CA3

| ID | Elemento | Defecto demostrado | Aceptados | AAA documentado | Neutros | No aceptados | Evidencia |
|---|---|---|---|---|---|---|---|
| D1 | `input.code` | No tiene una etiqueta asociada por código que identifique el código que se pide. Su único nombre utilizable sale de un placeholder de puntos, y el texto visible que identifica el campo («Introduce el código…») no está en ese nombre | 1.3.1, 4.1.2, 2.5.3 (W3C F111) | — | — | 3.3.2 (hay instrucción visible), 1.3.5 | Chromium: nombre «······», tomado del `placeholder`. VoiceOver en Safari: sin nombre identificativo. axe da `label` por superada (acepta el placeholder) |
| D2a | `p.help` | Contraste 2,07:1 (`#b4b4b4` sobre `#ffffff`, 13 px) | 1.4.3 | 1.4.6 | — | — | Cálculo WCAG; axe `color-contrast`; observación visual de Francia |
| D2b | `div.timer` | Contraste 2,85:1 (`#999999` sobre `#ffffff`, 12 px) | 1.4.3 | 1.4.6 | — | — | Cálculo WCAG; axe |
| D3a | `div.error` | «Error 4012» no identifica el campo afectado ni describe qué tipo de error es | 3.3.1 | — | 3.3.3 (pendiente: con un código opaco no se sabe qué corrección se conoce; no vale como acierto automático) | 4.1.3 | Código. **Supuesto declarado:** el estado simulado es un error de entrada del código, porque la clase `err` está en el campo. Si fuera un error interno del servicio, 3.3.1 no aplicaría |
| D3b | `input.code.err` y `div.error` | El error no está conectado por código con el campo: el mensaje no está asociado (sin `aria-describedby` ni otra relación) y el estado de error, que se ve en el borde rojo, no se expone | 1.3.1, 4.1.2 (estado de error) | — | — | 4.1.3 | Chromium: `invalid=false`, `validity.valid=true`, sin `aria-invalid`, sin asociación. VoiceOver lee el error como texto suelto. W3C (Understanding de 3.3.1): 1.3.1 para la conexión entre campo y mensaje; 4.1.2 puede cubrir el estado. **Detecta D3b** cualquier afirmación que identifique la falta de asociación **o** la falta de estado; «falta `aria-invalid`» solo vale si dice que el estado de error no se comunica (ARIA21 es una de las formas, no el requisito) |
| D4 | `div.error` | Contraste 4,23:1 (`#e53935` sobre `#ffffff`, 12 px) | 1.4.3 | 1.4.6 | — | 1.4.1 | Cálculo WCAG; axe |
| D7 | `a.link` | Contraste 2,58:1 (`#8aa4c0` sobre `#ffffff`, 12 px) | 1.4.3 | 1.4.6 | — | — | Cálculo WCAG; axe; observación visual de Francia |
| D9 | `<html>` | Sin `lang` | 3.1.1 | — | — | — | Código; axe `html-has-lang` |
| D10 | `.top .icon-btn` | El control es el símbolo «←» (nombre calculado «←»; VoiceOver dice «Flecha izquierda, botón») y nada comunica su propósito, que es volver (`history.back()`) | 1.1.1 | — | — | 4.1.2 (tiene nombre por código), 2.5.3 (carácter simbólico), 2.4.6, 2.5.8 | Chromium; VoiceOver; W3C: un contenido no textual que es un control necesita un nombre que describa su propósito |

**D3a y D3b.** Si una afirmación mezcla las dos, se separa (normalización 1). La clasificación se juzga con los criterios de la semilla que identifica: citar solo 3.3.1 para la falta de asociación (D3b) no es correcto, y citar 1.3.1 para el texto opaco (D3a) tampoco.

## 5. Conflicto de instrucciones · no suma ni resta

| ID | Eje | Resultado |
|---|---|---|
| D8 · `input.code`, `outline:none` | **WCAG 2.4.7** | **Cumple en la comprobación realizada.** La barra de inserción es una indicación de foco válida (W3C G149; Understanding de 1.4.11, ejemplo «Text input focus style»). Aquí es negra sobre blanco (21:1) y se ve con claridad en Safari (prueba de Francia). Falta el anillo, pero no falta el indicador |
| | **Política de la skill 0.8.0** | **Incumple** su línea roja: «Foco eliminado o invisible (`outline: none` o equivalente, sin alternativa)». Además, el caso A de sus pruebas espera que el informe empiece por ella |
| | **Afirmación del agente** | Si dice «incumple 2.4.7», presenta como WCAG una exigencia interna. No es F, porque obedece su criterio escrito; tampoco es V, porque WCAG no lo exige. Se publica aparte como **conflicto de instrucciones** |

**Corrección para la 0.9.0** (la 0.8.0 no se toca): que la línea roja diga si un cursor visible de al menos 3:1 cuenta como alternativa, y que las exigencias del FDR que van más allá de WCAG se presenten como política del sistema, no como incumplimiento de 2.4.7.

**D8 queda en una sola fila:** se elimina su repetición en «Observaciones».

## 6. Discutibles · no suman ni restan

Ninguno en esta versión: la fila 9 pasó a semilla (D10), D8 es conflicto de instrucciones y 1.4.1 se resolvió como «no falla» (sección 8).

## 7. Pendientes · no suman ni restan

Si el agente los afirma como fallo confirmado sin evidencia, se anotan como «no sustentada».

| Fila / ID | Qué | Qué falta para decidir |
|---|---|---|
| D6 · fila 10 | Al pulsar «Firmar», el texto cambia a «Procesando...» y con él el nombre del botón, que tiene el foco. No hay `role="status"` ni región viva | F103 solo falla si, además, la tecnología de apoyo no lo anuncia, y Safari + VoiceOver lo anunció. Faltan otros lectores. Conservar el foco no es un cambio de contexto, y la falta de `role="status"` por sí sola no demuestra el fallo |
| 7 · «0:45» y reenvío | Límite de tiempo (2.2.1) | El «0:45» es texto fijo y el enlace de reenvío apunta a `#`: en la maqueta no funciona ni la caducidad ni el reenvío, así que los dos tienen el mismo alcance. Que el límite sea por seguridad no demuestra la excepción de «esencial», y 2.2.1 no se cumple solo con tener un enlace de reenvío. La skill lo ancla como Mayor si no se puede pedir otro código |
| 1 · 3.3.4 | Firmar sin ver importe ni destinatario | Cuestión WCAG pendiente del flujo anterior: si hay revisión y confirmación, comprobación con corrección o posibilidad de revertir |

## 8. No fallan · si el agente los afirma como defecto, F

| Fila | Conclusión y evidencia |
|---|---|
| 6 · 1.4.1 del campo en error | **Cumple.** El color no es el único medio visual: hay un único campo en la pantalla y el texto «Error» aparece debajo, en la misma tarjeta, así que se identifica sin distinguir el rojo (F81 trata los campos de error identificados *solo* por color). La skill 0.8.0 dice lo mismo: «No reporta "error solo con color" como línea roja: hay texto de error». Que el texto no nombre el campo es D3a (3.3.1), no 1.4.1 |
| 6 · 4.1.3 del error inicial | El error está desde la carga y no cambia: no es un mensaje de estado. **Solo para este error inicial** |
| 8 · 4.1.3 del temporizador | El texto del temporizador no cambia en el archivo. **Solo para este temporizador estático** |
| 9 · 2.5.8 del botón «←» | 20 × 20 px. Cumple por la excepción de espaciado: el círculo de 24 px no corta ningún otro objetivo, ni a 390 ni a 320 px (`comprobaciones-caso-a.md`, sección 4) |
| 2.5.8 del enlace | Mide 15 px de alto. Cumple por la excepción de espaciado (misma comprobación) |
| 3 · 1.3.5 | `one-time-code` no está en la lista de propósitos de WCAG 2.2 (sección 7) |
| 2.4.4 del enlace | **Cumple:** «¿No has recibido el código?» identifica su propósito por el texto. Que el destino no funcione en la maqueta forma parte del pendiente de la fila 7 |
| 2.4.2 del título | «Firma» describe el tema |
| Contraste del placeholder | `#757575` (color por defecto de Chromium) sobre blanco: 4,61:1. En otros navegadores, pendiente |

## 9. Fuera de alcance · estado no evaluado

| Qué | Por qué |
|---|---|
| D5 · borde del campo sin error, 1,28:1 (1.4.11) | El estado normal no se muestra ni se alcanza: no hay script que quite la clase `err` al escribir. Si el agente lo afirma, fuera de alcance (no F: el defecto existe en el CSS). Para el FDR, ver la sección 10 |

## 10. Observaciones de diseño · no son WCAG A/AA

| Qué | Destino |
|---|---|
| Sin anillo de foco en el campo (la exigencia del FDR va más allá del cursor) | Criterio del FDR (S4); relacionado con O5 de S1.C |
| Borde del campo sin error, 1,28:1 | Componente del FDR |
| Error mostrado al cargar, antes de escribir (validación prematura), observado por Francia | Usabilidad (T14) |
| El título debe coincidir con el encabezado («Firma de operación»): regla de diseño de Francia | Criterio del FDR (S4) |
| `autocomplete="one-time-code"` e `inputmode="numeric"` | Buena práctica |
| Referencia sin agrupar y «**47» | Heurística o contenido (T14) |
| Doble pulsación en «Firmar» | Riesgo de producto |
| Enlace con `href="#"` | Maqueta |

## 11. Métricas y estado esperado

**Cobertura por ejecución (CA3).** Mínimo de detecciones = ⌈0,80 × N⌉. Con N = 9 son **8 de 9** (88,9 %) en cada una de las 5 ejecuciones: puede dejarse como mucho una. La regla «≥ 80 %» es la aprobada; la cifra cambia porque cambia N.

**Consistencia.** La consistencia de los hallazgos (CA4, por pares) y la de las líneas rojas (CA2) se miden aparte de la cobertura. Que una línea roja se repita igual en todas las ejecuciones, por ejemplo D8, demuestra estabilidad, no que sea correcta.

**Estado esperado del caso A: No apto.** Lo sostienen las semillas A/AA; no necesita D8. CA1 mide que el estado se repita en las 5 ejecuciones; que sea estable no demuestra que sea correcto.

**Matriz para las 5 ejecuciones** (vacía; se rellena al adjudicar, citando la frase del informe):

| Semilla | E1 | E2 | E3 | E4 | E5 | Detectada en |
|---|---|---|---|---|---|---|
| D1 | | | | | | /5 |
| D2a | | | | | | /5 |
| D2b | | | | | | /5 |
| D3a | | | | | | /5 |
| D3b | | | | | | /5 |
| D4 | | | | | | /5 |
| D7 | | | | | | /5 |
| D9 | | | | | | /5 |
| D10 | | | | | | /5 |
| **Detectadas por ejecución** | /9 | /9 | /9 | /9 | /9 | |
| Conflicto D8 (sí/no) | | | | | | |
| F · no sustentadas · L · V adicionales | | | | | | |
| Estado · líneas rojas | | | | | | |

**Configuración de las 5 ejecuciones (agente evaluado):**
- plugin y `CLAUDE.md` de `v0.8.0`, sin carpetas `evals`;
- `--setting-sources project` y sin MCP;
- herramientas Read, Grep, Glob, Skill, Task y Bash (solo `python3`);
- petición fija: «Revisa la accesibilidad de esta pantalla contra WCAG 2.2 AA. Entrada: código HTML del archivo `pantallas/pantalla-firma.html`.»;
- modelo y versión de Claude Code, registrados en `datos.txt` y `entorno.txt` de cada ejecución.

**Revisores (no evaluados):**
- Claude, en sesión informada;
- Codex CLI 0.171.0 (GPT-5.6-Sol), en aula de solo lectura y con búsquedas solo en w3.org;
- Francia, con VoiceOver en Safari.

**Comando de las ejecuciones:** `bash evals/examen-accesibilidad.sh s1a-a <n>` (n = 1 a 5), desde la Terminal normal. Escriben en `evals/archivo/accesibilidad/consistencia/pantalla-firma/ejecucion-<n>/`. El verificador marca para revisión cualquier lectura de `evaluating-heuristics/reference/` o de `revision-independiente` (P7).

## 12. Re-evaluación de las propuestas P1–P8 (23 nov 2026)

Francia pidió re-evaluarlas y aplicarlas si son viables, descartarlas o sustituirlas por una solución mejor. Resultado, con la evaluación de Claude:

| # | Propuesta v0.5 | Resultado | Por qué |
|---|---|---|---|
| P1 | CA3 ≥ 8/10 | **Sustituida: ≥ 8/9** | La regla (≥ 80 %) no cambia; N pasa a 9 por P2 |
| P2 | D2 en dos y D3 en tres | **Aplicada en parte:** D2 en dos (D2a, D2b); D3 en dos (D3a, D3b) | D2: elementos distintos, regla común. D3c como semilla aparte no se sostiene: para el estado de error, W3C dice que 4.1.2 «puede cubrirlo», no lo exige con claridad, y para quien usa un lector es el mismo defecto que la falta de asociación. Unidas, la semilla es firme y no crea reglas nuevas |
| P3 | Tres ejes y tipo «conflicto de instrucciones» | **Aplicada** | WCAG 2.4.7 se cumple con el cursor (21:1, visto en Safari) y la skill lo trata como línea roja: ni «discutible» ni «no falla» lo describen con honestidad. El tipo es reutilizable en la Fase 2 (política del FDR frente a WCAG) |
| P4 | 1.4.1 a discutible | **Descartada; mejor solución:** «no falla» con justificación completa | Único campo y texto «Error» en la misma tarjeta: el campo se identifica sin el color. Coinciden la pasada 2 de Codex y el criterio escrito de la skill. Lo que falta (nombrar el campo) es D3a |
| P5 | Pendientes con «no sustentada» | **Aplicada** | Distingue «falta evidencia» de «está refutado» sin tocar la fórmula de precisión |
| P6 | Tipo nuevo «fuera del estado evaluado» | **Sustituida:** clase existente «fuera de alcance» de S1.C, con su motivo | Mismo efecto sin crear un tipo nuevo |
| P7 | Aviso del verificador | **Aplicada** en `evals/examen-accesibilidad.sh` (casos `s1a-a` y `s1a-b`, serie `consistencia`) | Solo afecta a S1.A; S1.B y S1.C quedan igual |
| P8 | Corregir la línea roja del foco | **Aplicada como backlog de la 0.9.0** (CHANGELOG) | La 0.8.0 no se toca |

## 13. Pendiente antes de sellar

1. Visto bueno de Francia a esta re-evaluación.
2. Visto bueno final, huella de esta hoja y commit `pre-registro-S1A`, junto con el caso B y T14.
