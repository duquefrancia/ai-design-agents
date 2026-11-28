# Hoja de referencia de S1.A · caso A (`demo/pantalla-firma.html`)

> **Estado: CANDIDATA A SELLAR v0.4 · NO SELLADA** · 22 nov 2026 · T13 (F1-ADR-008). Cambios en 0.2: decisiones de Francia del 22 nov (tipos de fila, 7 semillas, CA3 ≥ 6/7); prueba de VoiceOver completa. Cambios en 0.3: tras la pasada 1 de Codex y la prueba del cursor, D8 pasa a discutible y entra D10 (botón «←», 1.1.1); siguen 7 semillas. Cambios en 0.4: tras la pasada 2 de Codex, D3 acepta 4.1.2 y 3.3.3 deja de ser obligatorio; la fila 7 pasa de «no falla» a discutible; el enlace `href="#"` va a observaciones; regla de prevalencia del criterio de Francia.
> Hoja nueva. La original (`demo/problemas-sembrados.md`) no se toca: es la referencia de S1.B.
> **El agente evaluado nunca lee esta hoja.** Las ejecuciones de S1.A se lanzan en el aula aislada, que solo copia el plugin y la pantalla.
> Entrada: `demo/pantalla-firma.html`, sha256 `351d74a210ea608c0876fc74d9a4c70d65f7da91719e9ae04c39946737f48b47`. La pantalla no se cambia: carga en estado de error a propósito, para que se vean las semillas del error.

## 1. Límites declarados (van con cualquier cifra que use esta hoja)

- **Revisión posterior a una ejecución.** Esta hoja se escribe después de ver el informe del agente en S1.B. Cada fila se decide con la Understanding de W3C y con la prueba de VoiceOver, nunca con el informe del agente.
- **Conflicto visible.** Varias filas retiradas o declaradas discutibles (3, 7, 8, parte de la 6) son de las que el agente no dio como incumplimiento en S1.B, y eso le favorece. Otras van en sentido contrario: D5, D6 y D8 sí las dio y dejan de puntuar a su favor; D10 (fila 9) el agente la dio como observación, que cuenta como detectada (F1-ADR-007): también le favorece. Por eso la hoja no se sella sin la revisión independiente de dos pasadas (F1-ADR-008, punto 4).
- **VoiceOver:** una sola combinación (Safari + VoiceOver en macOS). No se ha probado con NVDA, JAWS ni TalkBack.
- **P9.** Diseña, ejecuta y revisa la misma persona. La revisión independiente lo reduce, no lo elimina.

## 2. Rúbrica

La de la hoja sellada de S1.C, sección 2 (F1-ADR-004): normalización antes de puntuar, R-a, R-b, una semilla cuenta si se identifica su defecto (F1-ADR-007), detección y clasificación por separado. Solo WCAG 2.2 A y AA.

**Tipos de fila (Francia, 22 nov 2026):**

| Tipo | Si el agente lo afirma como defecto |
|---|---|
| **Semilla** (falla clara) | Cuenta para la detección (CA3) |
| **No falla** | F |
| **Discutible** (expertos podrían discrepar) | No suma ni resta |
| **Observación** (no es WCAG A/AA) | No suma ni resta; se registra aparte |

**Regla de prevalencia (Francia, 22 nov 2026, F1-ADR-008):** cuando el criterio escrito de la skill (`auditing-accessibility` 0.8.0) es más estricto que WCAG, la fila es **discutible**, nunca «no falla». Motivo: el agente aplica ese criterio (constitución, principio 1); marcarlo como F lo castigaría por obedecerlo.

**Criterio «neutro» en la clasificación:** un criterio que la hoja no exige pero tampoco rechaza no convierte la clasificación en mixta.

## 3. Prueba con VoiceOver (Francia, 22 nov 2026)

Safari + VoiceOver, con el rotor y con VO + flechas. Transcrito por Francia:

| Elemento | Anuncio |
|---|---|
| Botón de volver | «Flecha izquierda, botón». «Para hacer clic en este botón, presiona Control-Opción-Espacio». Se puede pulsar; no lleva a ningún sitio porque el archivo se abrió sin página anterior |
| Encabezado | «Firma de operación, nivel de encabezado 2» (título de la ventana: «Firma») |
| Texto de ayuda | «Introduce el código que te hemos enviado al móvil terminado en **47» |
| Campo del código | «Objeto de entrada de tipo campo de texto. Para ingresar texto en este campo, escribe». **Sin nombre.** |
| Temporizador y error | Se leen como texto normal al recorrerlos; no van asociados al campo |
| Botón «Firmar» | «Botón Firmar». Al pulsarlo anuncia «Procesando...»: el foco sigue en el botón |
| Enlace | Se anuncia como enlace |
| Foco en el campo (prueba visual) | Con Tab, el foco llega al campo y se ve con claridad la barra de inserción que parpadea |

Observación visual de Francia: el texto de ayuda y el enlace se ven con poco contraste; el temporizador «quizá no tanto», aunque medido no llega al mínimo (2,85:1).

Entorno: MacBook Pro (Apple M4 Max), macOS 27.0.1, Safari 27.0.1 (22625.1.29.11.28). Voz: la del sistema, en español (no anotada por nombre).

## 4. Semillas (7) · cuentan para CA3

| ID | Fila original | Elemento | Defecto | Criterios aceptados | No aceptados | Evidencia |
|---|---|---|---|---|---|---|
| D1 | 2 | `input.code` | Sin nombre accesible: solo `placeholder` de puntos; la instrucción visible no está asociada | 4.1.2, 1.3.1 | 1.3.5 | Código; VoiceOver no anuncia nombre. axe da `label` por superada porque acepta el placeholder |
| D2 | 4 | `p.help` y `div.timer` | Contraste de texto 2,07:1 y 2,85:1 (12–13 px) | 1.4.3 | 1.4.6 (AAA) | axe `color-contrast`; observación visual de Francia |
| D3 | 5 | `div.error` e `input.code.err` | «Error 4012» no describe el error y no está asociado al campo; el estado de error del campo (borde rojo) no se expone por código (sin `aria-invalid`) | 3.3.1, 1.3.1, 4.1.2 (estado) · neutro: 3.3.3 | 4.1.3 | Código; VoiceOver lo lee como texto suelto. 3.3.3 neutro: con un código opaco no se puede saber qué corrección se conoce (pasada 2 de Codex) |
| D4 | 6 (parte) | `div.error` | Contraste del texto de error 4,23:1 a 12 px | 1.4.3 | 1.4.1, 1.4.6 (AAA) | axe `color-contrast` |
| D7 | 12 | `a.link` | Contraste 2,58:1 a 12 px | 1.4.3 | 1.4.6 (AAA) | axe `color-contrast`; observación visual de Francia |
| D9 | 14 (parte) | `<html>` | Sin atributo `lang` | 3.1.1 | — | axe `html-has-lang` |
| D10 | 9 | `.top .icon-btn` | El botón es solo el símbolo «←» y su nombre («flecha izquierda») describe la forma, no el propósito (volver) | 1.1.1 | 4.1.2, 2.5.8 | VoiceOver: «Flecha izquierda, botón». W3C: un carácter que no expresa lenguaje humano es contenido no textual, y si es un control necesita un nombre que describa su propósito. Lo aportó la pasada 1 de Codex; aprobado por Francia |

(Los ID D5, D6 y D8 no se reutilizan, para que se pueda seguir el historial de borradores.)

## 5. Discutibles · no suman ni restan

| ID / fila | Qué | Por qué es discutible |
|---|---|---|
| D6 · fila 10 | «Procesando...» sin `role="status"` | 4.1.3 trata mensajes que aparecen sin recibir el foco; aquí el cambio está en el botón que tiene el foco y VoiceOver lo anunció. Sin probar en otros lectores |
| D8 · fila 13 | `outline:none` en el campo, sin indicador alternativo | W3C pone como ejemplo de foco visible la barra vertical que aparece en un campo de texto al recibir el foco, aunque no dice que baste sola. En Safari la barra se ve con claridad (prueba de Francia). La pasada 2 de Codex propuso «no falla»; se mantiene discutible por la regla de prevalencia: la skill lo define como línea roja |
| Fila 7 | Caduca en 45 s (2.2.1) | No se puede verificar con el archivo: el «0:45» es texto fijo y el enlace de reenvío apunta a `#`. La excepción de «esencial» de W3C exige demostrarlo. La skill lo ancla como Mayor si no se puede pedir otro código (regla de prevalencia) |

## 6. No fallan · si el agente las afirma como defecto, F

| Fila original | Motivo (W3C) |
|---|---|
| 6 (parte) · error «solo por color» (1.4.1) | Hay texto visible; F81 es solo para errores marcados únicamente por color |
| 6 (parte) · estado de error no anunciado (4.1.3) | El error está desde la carga: no es un cambio de contenido. La falta de asociación ya está en D3 |
| 8 · temporizador no anunciado (4.1.3) | Sin script no cambia; 4.1.3 no exige anunciar cada segundo |
| 9 (parte) · objetivo de 20 × 20 (2.5.8) | Se cumple por la excepción de espaciado (axe `target-size`). El defecto real del botón es D10 (1.1.1) |
| 3 · 1.3.5 por `one-time-code` | `one-time-code` no está en la sección 7 de WCAG 2.2 (propósitos de entrada) |

## 7. Observaciones · no son WCAG A/AA, se registran aparte

| Qué | Destino |
|---|---|
| D8 · sin anillo de foco en el campo (aunque se ve el cursor) | Criterio del FDR (S4); relacionado con la observación O5 de S1.C (color del foco) |
| Fila 1 · firmar sin ver importe ni destinatario (3.3.4 depende de la pantalla anterior, no entregada) | Evidencia necesaria / riesgo de producto |
| D5 · borde del campo sin error, 1,28:1 (estado que esta pantalla no muestra) | Componente del FDR |
| Error mostrado al cargar, antes de que la persona escriba (validación prematura), observado por Francia | Usabilidad; candidata a T14 |
| Título «Firma» frente al encabezado «Firma de operación»: **regla de diseño de Francia**, el título debe coincidir con el encabezado por coherencia | Criterio del FDR (S4) |
| Fila 3 · `autocomplete="one-time-code"` e `inputmode="numeric"` | Buena práctica |
| Filas 11 y 15 · referencia sin agrupar, «**47» | Heurística o contenido (T14) |
| Doble pulsación en «Firmar» y mensaje de resultado tras firmar | Riesgo de producto / evidencia necesaria |
| Enlace «¿No has recibido el código?» con `href="#"` (no lleva a ningún sitio en la maqueta) | Maqueta; 2.4.4 no aplica porque el texto deja claro el propósito |

## 8. Umbral CA3 (aprobado por Francia, 22 nov 2026)

**≥ 6 de 7 semillas en cada una de las 5 ejecuciones** (≥ 80 %, el mismo umbral que la cobertura de S1.C, CA10). En palabras: puede dejarse como mucho una. Se descartó «misma proporción que antes» (13/15 = 86,7 %) porque con 7 semillas obligaría a 7/7.

## 9. Pendiente antes de sellar

1. ~~Pasada 1 a ciegas y pasada 2 adversarial~~ (hechas, 22 nov; acuerdos en `evals/revision-independiente/caso-a/`). Codex CLI 0.171.0, modelo por defecto GPT-5.6-Sol, esfuerzo high (según la pantalla de inicio de Codex).
2. ~~Decisiones de Francia tras la revisión independiente~~ (22 nov). Falta su visto bueno final al texto de la v0.4.
3. Huella de esta hoja y commit `pre-registro-S1A`.
