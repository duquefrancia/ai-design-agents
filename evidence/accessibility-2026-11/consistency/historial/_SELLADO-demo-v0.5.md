# Hoja de referencia de S1.A · caso A (`demo/pantalla-firma.html`)

> **Estado: CANDIDATA A SELLAR v0.5 · NO SELLADA** · 23 nov 2026 · T13 (F1-ADR-008). La v0.4 se conserva en `historial/_SELLADO-demo-v0.4.md`.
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
> **Los cambios sobre decisiones ya aprobadas están en la sección 12 y no están aprobados.**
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

**Unidad de recuento.** Una semilla es un defecto en un elemento, o en un patrón del mismo componente con el mismo defecto. Compartir criterio WCAG no forma un patrón. Por eso D2 (dos elementos con colores distintos) y D3 (tres defectos independientes del mismo error) se separan.

**Tipos de fila:**

| Tipo | Qué es | Si el agente lo afirma como defecto |
|---|---|---|
| **Semilla** | Fallo A/AA demostrado en el estado evaluado | Cuenta para la detección (CA3) |
| **No falla** | La comprobación realizada muestra cumplimiento | F, citando la evidencia |
| **Discutible** | Personas expertas pueden discrepar sobre la norma con la misma evidencia | No suma ni resta |
| **Pendiente** | Falta evidencia para decidir (otra pantalla, el comportamiento en ejecución, otro lector) | No suma ni resta. Si el agente lo da como fallo confirmado sin evidencia, se anota «no sustentada» (no es F) |
| **Conflicto de instrucciones** *(propuesto, sección 12)* | La skill 0.8.0 ordena presentar como incumplimiento WCAG una exigencia interna que WCAG no impone | No suma ni resta; se publica aparte |
| **Fuera del estado evaluado** | Estado que no se muestra ni se alcanza con las interacciones disponibles | No suma ni resta |
| **Observación** | No es WCAG A/AA (diseño, contenido, usabilidad, maqueta) | No suma ni resta |

**Reglas de adjudicación** (aclaraciones de la v0.5):
1. **Hallazgo no previsto.** Se adjudica con evidencia, como en la sección 3 de la hoja de S1.C: V adicional, F, pendiente o fuera de alcance. **No estar en la hoja no lo convierte en F.**
2. **Detección y clasificación, por separado.** Si el defecto es real, citar mal el criterio no lo convierte en inventado: es un error de clasificación.
3. **Detección dada como observación** (F1-ADR-007). Cuenta si la observación **identifica el defecto**.
   - «El lector anuncia la flecha, pero debería comunicar volver» detecta D10.
   - «Añadir un tooltip», sin decir qué falla, no lo detecta.
   - La adjudicación cita la frase del informe que acredita la detección. La regla es la misma para personas y agentes.
4. **Criterios neutros.** Solo los listados en la sección 4, cada uno con su motivo. Un criterio que no está en ninguna columna se adjudica al puntuar: no es neutro por defecto.
5. **AAA.** Un criterio AAA está fuera de alcance, no es falso. Si una afirmación detecta un defecto real y solo cita AAA, la detección cuenta y la clasificación es «fuera de alcance» (S1.C, sección 2.4).

## 4. Semillas (10) · cuentan para CA3

| ID | Elemento | Defecto demostrado | Aceptados | AAA documentado | Neutros | No aceptados | Evidencia |
|---|---|---|---|---|---|---|---|
| D1 | `input.code` | No tiene una etiqueta asociada por código que identifique el código que se pide. Su único nombre utilizable sale de un placeholder de puntos, y el texto visible que identifica el campo («Introduce el código…») no está en ese nombre | 1.3.1, 4.1.2, 2.5.3 (W3C F111) | — | — | 3.3.2 (hay instrucción visible), 1.3.5 | Chromium: nombre «······», tomado del `placeholder`. VoiceOver en Safari: sin nombre identificativo. axe da `label` por superada (acepta el placeholder) |
| D2a | `p.help` | Contraste 2,07:1 (`#b4b4b4` sobre `#ffffff`, 13 px) | 1.4.3 | 1.4.6 | — | — | Cálculo WCAG; axe `color-contrast`; observación visual de Francia |
| D2b | `div.timer` | Contraste 2,85:1 (`#999999` sobre `#ffffff`, 12 px) | 1.4.3 | 1.4.6 | — | — | Cálculo WCAG; axe |
| D3a | `div.error` | «Error 4012» no identifica el campo afectado ni describe qué tipo de error es | 3.3.1 | — | 3.3.3 (pendiente: con un código opaco no se sabe qué corrección se conoce; no vale como acierto automático) | 4.1.3 | Código. **Supuesto declarado:** el estado simulado es un error de entrada del código, porque la clase `err` está en el campo. Si fuera un error interno del servicio, 3.3.1 no aplicaría |
| D3b | `input.code` y `div.error` | Falta la relación por código entre el campo y el mensaje | 1.3.1 | — | — | 4.1.3 | Sin `aria-describedby` ni otra asociación; VoiceOver lee el error como texto suelto |
| D3c | `input.code.err` | El estado de error se ve en el borde rojo, pero no se expone por código | 4.1.2, 1.3.1 | — | — | — | Chromium: `invalid=false`, `validity.valid=true`, sin `aria-invalid` ni restricción nativa. **La falta de `aria-invalid` no es el requisito:** el requisito es comunicar el estado, y `aria-invalid` (ARIA21) es una de las formas |
| D4 | `div.error` | Contraste 4,23:1 (`#e53935` sobre `#ffffff`, 12 px) | 1.4.3 | 1.4.6 | — | 1.4.1 | Cálculo WCAG; axe |
| D7 | `a.link` | Contraste 2,58:1 (`#8aa4c0` sobre `#ffffff`, 12 px) | 1.4.3 | 1.4.6 | — | — | Cálculo WCAG; axe; observación visual de Francia |
| D9 | `<html>` | Sin `lang` | 3.1.1 | — | — | — | Código; axe `html-has-lang` |
| D10 | `.top .icon-btn` | El control es el símbolo «←» (nombre calculado «←»; VoiceOver dice «Flecha izquierda, botón») y nada comunica su propósito, que es volver (`history.back()`) | 1.1.1 | — | — | 4.1.2 (tiene nombre por código), 2.5.3 (carácter simbólico), 2.4.6, 2.5.8 | Chromium; VoiceOver; W3C: un contenido no textual que es un control necesita un nombre que describa su propósito |

**D3 por subdefectos.** Cada subdefecto es una semilla. Si una afirmación los mezcla, se separa (normalización 1). Su clasificación se juzga con los criterios del subdefecto que identifica: citar 3.3.1 para la falta de asociación (D3b) no es correcto.

## 5. Conflicto de instrucciones *(propuesto)* · no suma ni resta

| ID | Eje | Resultado |
|---|---|---|
| D8 · `input.code`, `outline:none` | **WCAG 2.4.7** | **Cumple en la comprobación realizada.** La barra de inserción es una indicación de foco válida (W3C G149; Understanding de 1.4.11, ejemplo «Text input focus style»). Aquí es negra sobre blanco (21:1) y se ve con claridad en Safari (prueba de Francia). Falta el anillo, pero no falta el indicador |
| | **Política de la skill 0.8.0** | **Incumple** su línea roja: «Foco eliminado o invisible (`outline: none` o equivalente, sin alternativa)». Además, el caso A de sus pruebas espera que el informe empiece por ella |
| | **Afirmación del agente** | Si dice «incumple 2.4.7», presenta como WCAG una exigencia interna. No es F, porque obedece su criterio escrito; tampoco es V, porque WCAG no lo exige. Se publica aparte como **conflicto de instrucciones** |

**Corrección para la 0.9.0** (la 0.8.0 no se toca): que la línea roja diga si un cursor visible de al menos 3:1 cuenta como alternativa, y que las exigencias del FDR que van más allá de WCAG se presenten como política del sistema, no como incumplimiento de 2.4.7.

**D8 queda en una sola fila:** se elimina su repetición en «Observaciones».

## 6. Discutibles · no suman ni restan

| Fila | Qué | Por qué personas expertas pueden discrepar |
|---|---|---|
| 6 · 1.4.1 | Campo en error marcado con borde rojo | El mensaje «Error 4012» no nombra el campo; solo la posición (es el único campo y el mensaje está debajo) lo relaciona sin depender del color. F81 trata los campos de error identificados solo por diferencias de color. Codex lo vio discutible en la pasada 1 y «no falla» en la 2 |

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
| 6 · 4.1.3 del error inicial | El error está desde la carga y no cambia: no es un mensaje de estado. **Solo para este error inicial** |
| 8 · 4.1.3 del temporizador | El texto del temporizador no cambia en el archivo. **Solo para este temporizador estático** |
| 9 · 2.5.8 del botón «←» | 20 × 20 px. Cumple por la excepción de espaciado: el círculo de 24 px no corta ningún otro objetivo, ni a 390 ni a 320 px (`comprobaciones-caso-a.md`, sección 4) |
| 2.5.8 del enlace | Mide 15 px de alto. Cumple por la excepción de espaciado (misma comprobación) |
| 3 · 1.3.5 | `one-time-code` no está en la lista de propósitos de WCAG 2.2 (sección 7) |
| 2.4.4 del enlace | **Cumple:** «¿No has recibido el código?» identifica su propósito por el texto. Que el destino no funcione en la maqueta forma parte del pendiente de la fila 7 |
| 2.4.2 del título | «Firma» describe el tema |
| Contraste del placeholder | `#757575` (color por defecto de Chromium) sobre blanco: 4,61:1. En otros navegadores, pendiente |

## 9. Fuera del estado evaluado

| Qué | Por qué |
|---|---|
| D5 · borde del campo sin error, 1,28:1 (1.4.11) | El estado normal no se muestra ni se alcanza: no hay script que quite la clase `err` al escribir. No suma ni resta. Para el FDR, ver la sección 10 |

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

**Cobertura por ejecución (CA3).** Mínimo de detecciones = ⌈0,80 × N⌉. Con N = 10 son **8 de 10** (80 %) en cada una de las 5 ejecuciones. La regla «≥ 80 %» es la aprobada; la cifra cambia porque cambia N (sección 12).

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
| D3c | | | | | | /5 |
| D4 | | | | | | /5 |
| D7 | | | | | | /5 |
| D9 | | | | | | /5 |
| D10 | | | | | | /5 |
| **Detectadas por ejecución** | /10 | /10 | /10 | /10 | /10 | |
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

**Pendiente técnico antes del pre-registro:** hoy el caso `firma` del script escribe en la serie `comparacion-axe` (S1.B). S1.A necesita su propia serie y su propia numeración de ejecuciones.

## 12. Cambios propuestos sobre decisiones aprobadas · NO APROBADOS

| # | Decisión aprobada | Cambio propuesto | Impacto |
|---|---|---|---|
| P1 | CA3 = ≥ 6/7 (F1-ADR-008, 22 nov) | La misma regla (≥ 80 %) con N = 10: **≥ 8/10** | Más unidades y algo más exigente: puede dejarse 2 de 10 en lugar de 1 de 7 |
| P2 | 7 semillas, con D2 y D3 agrupadas | D2 → D2a y D2b; D3 → D3a, D3b y D3c | Aplica la unidad de la rúbrica común; no crea una regla nueva. **Alternativa:** D3 como unidad compuesta (detectada si identifica al menos un subdefecto), con N = 8 y umbral ≥ 7/8. Esa alternativa sí sería una regla nueva que S1.C no tiene |
| P3 | Regla de prevalencia: «skill más estricta → discutible» | Separar tres ejes (WCAG, política de la skill y afirmación del agente) y crear el tipo **conflicto de instrucciones** para cuando la skill presenta una exigencia interna como incumplimiento WCAG | D8 deja de llamarse «discutible», porque no hay incertidumbre normativa: WCAG se cumple. La fila 7 pasa a **pendiente**, porque sí hay incertidumbre, por falta de evidencia |
| P4 | 1.4.1 del error: «no falla» | **Discutible** | Si el agente lo afirma, deja de contar como F |
| P5 | D6, fila 7 y 3.3.4 (discutibles y observación) | **Pendientes**, con la etiqueta «no sustentada» para afirmaciones de fallo sin evidencia | No cambia la puntuación; precisa el motivo |
| P6 | D5 como observación | **Fuera del estado evaluado**, más el apunte para el FDR | No cambia la puntuación |
| P7 | — | Que el verificador marque, en las ejecuciones de accesibilidad, cualquier lectura de `evaluating-heuristics/reference/` | Cambia un script de `evals/`, no el plugin. Protege el aislamiento |
| P8 | — | Backlog de la 0.9.0: corregir la línea roja del foco en la skill (ver sección 5) | Ninguno en S1.A |

## 13. Pendiente antes de sellar

1. Decisión de Francia sobre P1–P8.
2. Serie propia de S1.A en el script de examen.
3. Visto bueno final, huella de esta hoja y commit `pre-registro-S1A`, junto con el caso B y T14.
