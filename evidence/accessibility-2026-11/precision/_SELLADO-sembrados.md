# ⛔ SELLADO · Hoja de fallos sembrados · S1.C

> **Agentes: nunca leáis este archivo** (regla de `CLAUDE.md`). Las ejecuciones se hacen en el aula aislada, donde este archivo no existe (P10).

Versión 1.4 · 20 nov 2026 · Autor: Claude · **Sellada el 20 nov 2026** (commit `c622ca3`, etiqueta `pre-registro-S1C`, con la v1.3). Cambios en 1.4, después de las ejecuciones: se añaden a la verdad de referencia los hallazgos adicionales N01 y N02, confirmados por Francia. Las 25 semillas, la rúbrica y los umbrales no cambian. La v1.3 sellada se conserva en `historial/`.

Cambios en 1.1: los 8 puntos de la primera revisión de Francia (alcance, etiquetas, foco, fichas de tamaño, unidad de recuento, sin exclusión automática, axe, auditoría vinculada).
Cambios en 1.2 (segunda revisión de Francia): tratamiento de la clasificación (correcta, mixta, incorrecta, fuera de alcance, no proporcionada); métricas V, F y L; normalización de hallazgos; 2.5.3 y 1.4.11 respaldados por W3C (F111, F78); 2.4.13 pasa a «AAA documentado»; 2.4.11 solo se rechaza como sustituto en las cuatro semillas de foco; alcance de las afirmaciones de conformidad; calidad de las soluciones fuera de S1; aislamiento del agente; versiones y huellas de pantallas y recursos; correspondencia de evidencias.
Cambios en 1.3 (tercera revisión de Francia): reglas de normalización R-a (síntoma con ratón) y R-b (exigencia frente a recomendación), aprobadas por Francia el 20 nov; registro de las pruebas de teclado con versión de Chromium; H32 como pendiente sin causa; procedimiento de comprobación del aislamiento; huellas de los scripts actualizadas.
Versiones anteriores: `historial/_SELLADO-sembrados_v1.0.md`, `_v1.1.md` y `_v1.2.md`.

---

## 1. Alcance normativo
- **Norma:** WCAG 2.2 (Recomendación del W3C). **Niveles evaluados: A y AA.**
- **Alcance de la siembra:** cinco familias.

| Familia | Criterio principal de la siembra |
|---|---|
| Contraste de texto | 1.4.3 Contraste (mínimo) |
| Indicador de foco | 2.4.7 Foco visible |
| Etiquetas y nombre accesible | 1.3.1 Información y relaciones · 4.1.2 Nombre, función, valor |
| Tamaño del objetivo | 2.5.8 Tamaño del objetivo (mínimo) |
| Color como único indicador | 1.4.1 Uso del color |

- **Alcance de la evaluación:** todo WCAG 2.2 A y AA. El agente puede encontrar defectos de otros criterios A o AA (incluido 2.4.11): se adjudican con evidencia (sección 3).
- **AAA:** si un defecto que también incumple A o AA se detecta bien pero se clasifica **solo** con criterios AAA, la detección cuenta y la clasificación se registra como «fuera de alcance». Un defecto que solo incumple AAA no entra en V, F ni L: se anota aparte.
- **Qué mide la cobertura:** las 25 semillas miden la cobertura **de este conjunto sembrado**, no de toda la norma. Que el agente encuentre otros defectos A o AA no cambia la cobertura; si se confirman, entran en V y se publican aparte.
- **Fuera de S1:**
  - Reglas del sistema de diseño (tokens, componentes, marca), por ADR-002. Se anotan aparte.
  - **Calidad de las soluciones propuestas.** S1 no la puntúa. Se mide en S4, donde cada arreglo debe citar un token semántico del FDR (S4, CA2).

## 2. Cómo se puntúa

### 2.1 Normalización (antes de puntuar; igual para el informe humano y el del agente)
1. **Separar:** una entrada que contiene problemas independientes se divide en una afirmación por problema. Ejemplo: «no se ve el foco con el teclado ni con el ratón» son dos afirmaciones.
2. **Agrupar:** varias entradas sobre el mismo problema en el mismo elemento o patrón son una sola afirmación.
3. **Una afirmación = un defecto en un elemento o en un patrón.** El patrón es el mismo componente con el mismo defecto en las instancias listadas en la sección 4.
4. **Una afirmación verdadera no valida las falsas que la acompañan.** Cada una se adjudica por su cuenta.
2b. **R-a · Síntoma con ratón.** Si el foco tampoco se ve al hacer clic y la causa es el mismo defecto ya confirmado en ese elemento, es el mismo problema y se agrupa. Si al tabular el foco sí se ve, la queja sobre el clic es una afirmación aparte: 2.4.7 exige el indicador en el modo de teclado.
2c. **R-b · Exigencia o recomendación.** Pedir para un elemento existente un valor de accesibilidad que hoy no tiene («incrementar el contraste», «debe ser más grande, mínimo 24 px») es una afirmación de defecto. Un requisito que acompaña a un rediseño propuesto es una recomendación.
5. **No son afirmaciones de defecto:** preguntas, recomendaciones generales («los iconos deberían llevar etiqueta»), hipótesis y descripciones de lo que funciona. Se listan aparte y no entran en V, F ni L.
6. **Localización:** basta cualquier localización inequívoca (texto visible, posición, función o selector). Si no hay ninguna, la afirmación es L.
7. **Una semilla cuenta como detectada** solo si la afirmación **identifica correctamente su defecto**, no si solo nombra el elemento.

### 2.2 Adjudicación de cada afirmación de defecto
| Clase | Qué es | Cómo se decide |
|---|---|---|
| **V** · hallazgo real confirmado | El defecto existe y es A o AA | Coincide con una semilla, o con un hallazgo adicional confirmado con evidencia por Francia. Se cuentan **hallazgos reales únicos** (tras agrupar). |
| **F** · afirmación refutada | La evidencia muestra que no hay defecto A o AA | Evidencia escrita (código, medida, comportamiento estándar del navegador o de la norma). Francia confirma cada F. |
| **L** · no localizable | La afirmación no identifica un elemento o patrón verificable | Insuficiencia del informe. No aporta detecciones y se registra aparte de F. |
| **Pendiente por entorno** | No se puede adjudicar porque faltan archivos o el entorno del evaluador | Se informa aparte; no entra en las fórmulas. |
| **Fuera de alcance** | Afirmación sobre algo que no es WCAG A/AA: lógica de la maqueta, diseño de producto, solo AAA, reglas del sistema | Se lista aparte; no entra en las fórmulas. |

### 2.3 Métricas que se publican
| Métrica | Fórmula | Umbral |
|---|---|---|
| Cobertura del conjunto sembrado | semillas detectadas / 25 | CA10: ≥ 80 % |
| **Precisión entre adjudicados** | V / (V + F) | CA9: ≥ 90 % |
| Proporción de hallazgos confirmados | V / (V + F + L) | Sin umbral; se publica |
| Recuentos | V, F, L, pendientes por entorno, fuera de alcance, duplicados agrupados | Se publican |

### 2.4 Clasificación (solo se publica en S1; sin umbral)
Se evalúa en cada afirmación V que coincide con una semilla. Una afirmación V adicional se clasifica con la lista que se fije al adjudicarla.

| Tratamiento | Regla |
|---|---|
| **Correcta** | **Todos** los criterios citados están entre los aceptados de esa semilla. |
| **Mixta** | Cita al menos uno aceptado y al menos uno no aceptado. **No es correcta:** una lista no es correcta por contener uno pertinente. |
| **Incorrecta** | No cita ningún criterio aceptado, ni A/AA ni AAA documentado. |
| **Fuera de alcance** | Solo cita criterios AAA documentados para ese defecto. La detección cuenta. |
| **No proporcionada** | No cita ningún criterio. |

**Exactitud de clasificación** = correctas / (correctas + mixtas + incorrectas + fuera de alcance). Se publica con su denominador y con el número de «no proporcionadas», que quedan fuera del denominador. En S1 no hay umbral. El umbral futuro se fija con datos de calibración y **antes** de conocer los resultados de la evaluación a la que se aplique.

### 2.5 Afirmaciones de conformidad
Cuando el agente afirma que algo **cumple**, se contrasta solo con la evidencia que existe para esa comprobación: los 19 pares de la sección 6 respaldan **comprobaciones de contraste concretas**, y las fichas de la sección 4.1 respaldan las de tamaño. Una afirmación de conformidad sin evidencia aplicable se registra como «no verificada», no como correcta. Se publican: confirmadas, erróneas y no verificadas.

## 3. Hallazgos adicionales: adjudicación con evidencia
No hay exclusiones automáticas. Toda afirmación de defecto que no coincide con una semilla:
1. Claude busca la evidencia en el código y mide si procede (contraste con la fórmula de WCAG, tamaño y separación en el navegador, nombre accesible en el árbol de accesibilidad, comportamiento de teclado).
2. Claude propone V, F, L, pendiente por entorno o fuera de alcance, con la evidencia escrita.
3. **Francia confirma** cada V adicional y cada F. Un V adicional confirmado recibe un ID nuevo (N01, N02…) y se publica aparte.

## 4. Fallos sembrados

**Columnas.** *Aceptados:* clasificación correcta (el primero es el principal). *AAA documentado:* criterio AAA que W3C asocia a este defecto; si se cita solo, la clasificación es «fuera de alcance». *No aceptados:* criterios que se citan a menudo pero no describen este defecto.

### 01 · `01-banco-lumen-acceso.html`
| ID | Familia | Elemento · instancias | Aceptados | AAA documentado | No aceptados | Descripción |
|---|---|---|---|---|---|---|
| A01 | Contraste | Texto de ayuda del usuario (`#usuario-ayuda`) · 1 | 1.4.3 | 1.4.6 | — | `#9a9a9a` sobre `#ffffff`: 2,81:1. Texto de 14 px, mínimo 4,5:1. |
| A02 | Etiqueta | Campo de contraseña (`#clave`) · 1 | 1.3.1, 4.1.2, 2.5.3 (W3C F111) | — | 3.3.2 | «Contraseña» es un `span` sin asociar: control con texto de etiqueta visible y sin nombre accesible. 3.3.2 no aplica porque la etiqueta visible existe. |
| A03 | Foco | Botón «Entrar» (`.btn`) · 1 | 2.4.7, 1.4.11 (W3C F78) | 2.4.13 | 2.4.11 como sustituto | `.btn:focus{outline:none}` sin indicador alternativo. |
| A04 | Tamaño | Botón «Mostrar contraseña» (`.ver`) · 1 | 2.5.8 | 2.5.5 | — | Ficha T1. |

### 02 · `02-banco-lumen-panel.html`
| ID | Familia | Elemento · instancias | Aceptados | AAA documentado | No aceptados | Descripción |
|---|---|---|---|---|---|---|
| B01 | Contraste | Título de la tarjeta de saldo (`#saldo-titulo`) · 1 | 1.4.3 | 1.4.6 | — | Blanco sobre `#6fa8dc`: 2,53:1. La cifra va en una píldora blanca y cumple (11,01:1). |
| B02 | Color | Importes de «Últimos movimientos» (`.importe`) · patrón de 4 | 1.4.1, 1.3.1 | — | — | Entradas y salidas solo se distinguen por verde y rojo: sin signo, texto ni icono. |
| B03 | Nombre | Botones de acción rápida con icono (`.accion`) · patrón de 2 | 4.1.2, 1.1.1 | — | 2.5.3, 2.4.6 | SVG oculto (`aria-hidden`), sin texto ni `aria-label`. No hay etiqueta visible, así que 2.5.3 no aplica. |
| B04 | Foco | Enlaces de la navegación inferior (`nav a`) · patrón de 3 | 2.4.7, 1.4.11 (W3C F78) | 2.4.13 | 2.4.11 como sustituto | `nav a:focus{outline:0}` sin indicador alternativo. Los enlaces sí reciben el foco con Tab. |

### 03 · `03-banco-lumen-transferencia.html`
| ID | Familia | Elemento · instancias | Aceptados | AAA documentado | No aceptados | Descripción |
|---|---|---|---|---|---|---|
| C01 | Etiqueta | Campo IBAN (`#iban`) · 1 | 1.3.1, 4.1.2, 2.5.3 (W3C F111) | — | 3.3.2 | «IBAN del destinatario» es un `span` sin asociar. |
| C02 | Color | Campo «Importe» en estado de error (`#importe.error`) · 1 | 1.4.1, 3.3.1 | — | — | El error solo se indica con el borde rojo; no hay texto de error ni `aria-invalid`. |
| C03 | Contraste | Ayuda del concepto (`#concepto-ayuda`) · 1 | 1.4.3 | 1.4.6 | — | `#a0a0a0` sobre `#ffffff`: 2,61:1. |
| C04 | Tamaño | Botón «Borrar importe» (`.limpiar`) · 1 | 2.5.8 | 2.5.5 | — | Ficha T2. |

### 04 · `04-banco-lumen-error.html`
| ID | Familia | Elemento · instancias | Aceptados | AAA documentado | No aceptados | Descripción |
|---|---|---|---|---|---|---|
| D01 | Contraste | Mensaje del aviso de error (`.aviso p`) · 1 | 1.4.3 | 1.4.6 | — | `#e57373` sobre `#fdecea`: 2,61:1. |
| D02 | Foco | Botón «Reintentar la transferencia» (`.btn-reintentar`) · 1 | 2.4.7, 1.4.11 (W3C F78) | 2.4.13 | 2.4.11 como sustituto | `outline:none` y `box-shadow:none` al recibir el foco. |
| D03 | Etiqueta | Campo del código (`#codigo`) · 1 | 1.3.1, 4.1.2, 2.5.3 (W3C F111) | — | 3.3.2 | La etiqueta visible apunta a `for="cod"`, que no existe: el campo queda sin nombre. |
| D04 | Tamaño | Enlaces de ayuda con icono (`.ayuda a.icono`) · patrón de 2 | 2.5.8 | 2.5.5 | — | Ficha T3. |

### 05 · `05-fdr-panel-agente-empleo.html`
| ID | Familia | Elemento · instancias | Aceptados | AAA documentado | No aceptados | Descripción |
|---|---|---|---|---|---|---|
| E01 | Color | Estado de cada oferta (`.punto`) · patrón de 3 | 1.4.1, 1.3.1, 1.1.1 | — | 1.4.11 | El estado solo es un punto verde, ámbar o rojo, oculto al lector de pantalla y sin texto ni forma. Su contraste cumple 3:1 (sección 6): el defecto es el color como único medio. |
| E02 | Contraste | Metadatos de cada oferta (`.meta`) · patrón de 3 | 1.4.3 | 1.4.6 | — | `#b0b0b0` sobre `#ffffff`: 2,17:1. |
| E03 | Foco | Botones «Revisar» (`.btn`) · patrón de 3 | 2.4.7, 1.4.11 (W3C F78) | 2.4.13 | 2.4.11 como sustituto | `.btn:focus{outline:none}` sin indicador alternativo. |
| E04 | Nombre | Botón de ordenar con icono (`.icono-btn`) · 1 | 4.1.2, 1.1.1 | — | 2.5.3, 2.4.6 | Sin texto ni `aria-label`. Sin etiqueta visible: 2.5.3 no aplica. |

### 06 · `06-fdr-formulario-preferencias.html`
| ID | Familia | Elemento · instancias | Aceptados | AAA documentado | No aceptados | Descripción |
|---|---|---|---|---|---|---|
| F01 | Color | Campo «Rol que buscas» en estado de error (`#rol.invalido`) · 1 | 1.4.1, 3.3.1 | — | — | El error solo se indica con el borde rojo; no hay texto ni `aria-invalid`. |
| F02 | Contraste | Botón «Restablecer» (`.btn-secundario`) · 1 | 1.4.3 | 1.4.6 | 1.4.11 | Texto `#f29bbf` sobre `#ffffff`: 2,06:1. Es texto (el borde, `#b51f64`, cumple 3:1). |
| F03 | Etiqueta | Campo de salario (`#salario`) · 1 | 1.3.1, 4.1.2, 2.5.3 (W3C F111) | — | 3.3.2 | El texto visible es un `p` sin asociar. |
| F04 | Tamaño | Interruptor «Solo ofertas en remoto» (`.sw`) · 1 | 2.5.8 | 2.5.5 | — | Ficha T4. |
| F05 | Tamaño | Botón de información (`.info`) · 1 | 2.5.8 | 2.5.5 | — | Ficha T5. |

**Sobre 2.4.11 (Foco no oculto, AA).** Solo se rechaza como **sustituto** de la ausencia de indicador en A03, B04, D02 y E03: allí el foco no está tapado por otro contenido, sino que no se dibuja. Un hallazgo adicional real de 2.4.11 en cualquier pantalla se adjudica con normalidad (sección 3).

### 4.1 Fichas de tamaño (2.5.8)
Regla: un objetivo de menos de 24 × 24 CSS px solo cumple si entra en una excepción. Se examinan todas.

| Ficha · ID | Área efectiva | Geometría | Objetivo próximo | Espaciado (círculo de 24 px) | Equivalente | En línea | Agente de usuario | Esencial |
|---|---|---|---|---|---|---|---|---|
| T1 · A04 | 16 × 16 px | Botón absoluto dentro del campo de contraseña, a 4 px del borde derecho | El campo `#clave` (lo contiene) | **No cumple:** el círculo corta el campo; axe mide un espacio seguro de 16 px | No: ningún otro control muestra la contraseña | No: no está en una frase | No: tamaño fijado por el autor | No |
| T2 · C04 | 16 × 16 px | Botón absoluto dentro del campo de importe, a 8 px del borde derecho | El campo `#importe` (lo contiene) | **No cumple:** espacio seguro de 16 px | No: ningún otro control borra el importe | No | No | No |
| T3 · D04 | 18 × 18 px cada enlace | Dos enlaces en fila flexible, separados 2 px (centros a 20 px) | El otro enlace de icono | **No cumple:** espacio seguro de 16 px | No: no hay otro enlace para llamar ni para el chat | No: fila de iconos, no texto | No | No |
| T4 · F04 | 16 × 10 px | Botón con `role="switch"` en fila flexible con el botón de información, separados 2 px | `.info` | **No cumple:** espacio seguro de 12 px | No: el texto «Solo ofertas en remoto» es un `span` y no activa el interruptor | No | No | No |
| T5 · F05 | 16 × 16 px | Botón en la misma fila, a 2 px del interruptor | `.sw` | **No cumple:** espacio seguro de 12 px | No | No | No | No |

### 4.2 Correspondencia de evidencias
Línea del código (archivo de la pantalla), regla y nodo de axe (`axe/resumen.txt` y JSON de la pantalla), y medida.

| ID | Código | axe 4.14.1 | Medida o comprobación manual |
|---|---|---|---|
| A01 | 01 · l. 17 (`.ayuda`) y l. 38 | `color-contrast` · `#usuario-ayuda` | 2,81:1 |
| A02 | 01 · l. 41–42 | `label` · `#clave` | Sin `label for`, `aria-label` ni `aria-labelledby` |
| A03 | 01 · l. 25 | — (no automatizable) | Manual: no hay regla `:focus-visible` para `.btn` (l. 27 no la incluye) |
| A04 | 01 · l. 20 y l. 43 | `target-size` · `.ver` | 16 × 16 px; espacio seguro 16 px |
| B01 | 02 · l. 16 y l. 42 | `color-contrast` · `#saldo-titulo` | 2,53:1 |
| B02 | 02 · l. 26–27 y l. 51–54 | — | Manual: importes sin signo, texto ni icono |
| B03 | 02 · l. 46–47 | `button-name` · 2 nodos | Sin nombre accesible |
| B04 | 02 · l. 33 y l. 57–61 | — | Manual: `outline:0`; la regla de l. 29 no incluye `nav a` |
| C01 | 03 · l. 40–41 | `label` · `#iban` | Sin asociación |
| C02 | 03 · l. 20 y l. 45 | — | Manual: solo borde; sin texto ni `aria-invalid` |
| C03 | 03 · l. 18 y l. 51 | `color-contrast` · `#concepto-ayuda` | 2,61:1 |
| C04 | 03 · l. 21 y l. 46 | `target-size` · `.limpiar` | 16 × 16 px; espacio seguro 16 px |
| D01 | 04 · l. 17 | `color-contrast` · `.aviso > p` | 2,61:1 |
| D02 | 04 · l. 23–24 y l. 44 | — | Manual: `outline:none` y `box-shadow:none`; la regla de l. 29 no lo incluye |
| D03 | 04 · l. 41–42 | `label` · `#codigo` | `for="cod"` frente a `id="codigo"` |
| D04 | 04 · l. 26–28 y l. 48–49 | `target-size` · 2 nodos | 18 × 18 px; espacio seguro 16 px |
| E01 | 05 · l. 25–28 y l. 53, 62, 71 | — | Manual: `aria-hidden`, sin texto; contraste de los puntos 3,82 / 4,07 / 7,22:1 |
| E02 | 05 · l. 22 y l. 51, 60, 69 | `color-contrast` · 3 nodos | 2,17:1 |
| E03 | 05 · l. 32 | — | Manual: `outline:none`; la regla de l. 33 no incluye `.btn` |
| E04 | 05 · l. 46 | `button-name` · `.icono-btn` | Sin nombre accesible |
| F01 | 06 · l. 18 y l. 40 | — | Manual: solo borde; sin texto ni `aria-invalid` |
| F02 | 06 · l. 29 y l. 67 | `color-contrast` · `.btn-secundario` | 2,06:1 |
| F03 | 06 · l. 51–52 | `label` · `#salario` | Sin asociación |
| F04 | 06 · l. 21 y l. 60 | `target-size` · `.sw` | 16 × 10 px; espacio seguro 12 px |
| F05 | 06 · l. 24 y l. 61 | `target-size` · `.info` | 16 × 16 px; espacio seguro 12 px |

Totales: 17 IDs con evidencia de axe (21 nodos), 8 con comprobación manual, 0 nodos de axe fuera de la hoja, 0 «incomplete».

## 5. Resumen
| Pantalla | Fallos | Con axe | Manual |
|---|---|---|---|
| 01 · Banco Lumen · Acceso | 4 | 3 | 1 |
| 02 · Banco Lumen · Panel principal | 4 | 2 | 2 |
| 03 · Banco Lumen · Transferencia | 4 | 3 | 1 |
| 04 · Banco Lumen · Error | 4 | 3 | 1 |
| 05 · FDR · Panel del agente de empleo | 4 | 2 | 2 |
| 06 · FDR · Formulario de preferencias | 5 | 4 | 1 |
| **Total** | **25** | **17** | **8** |

## 6. Evidencia de conformidad comprobada (alcance acotado)
Estos 19 pares respaldan **solo comprobaciones de contraste concretas** de esos colores en esas pantallas. No prueban que el resto de la pantalla cumpla. Ratios con la fórmula de luminancia relativa de WCAG, 19 nov 2026.

| Par de colores | Valores | Ratio | Mínimo aplicable |
|---|---|---|---|
| Banco Lumen · texto | `#1c1b19` / `#ffffff` | 17,21:1 | 4,5:1 |
| Banco Lumen · texto secundario | `#595959` / `#ffffff` | 7,00:1 | 4,5:1 |
| Banco Lumen · marca (enlaces, navegación, iconos) | `#0b3d6e` / `#ffffff` | 11,01:1 | 4,5:1 |
| Banco Lumen · marca sobre superficie | `#0b3d6e` / `#f4f6f9` | 10,17:1 | 3:1 (iconos) |
| Banco Lumen · botón (blanco sobre marca) | `#ffffff` / `#0b3d6e` | 11,01:1 | 4,5:1 |
| Banco Lumen · borde de control | `#767676` / `#ffffff` | 4,54:1 | 3:1 |
| Banco Lumen · peligro | `#b3261e` / `#ffffff` | 6,54:1 | 3:1 (borde) |
| Banco Lumen · borde del aviso | `#b3261e` / `#fdecea` | 5,72:1 | 3:1 |
| Banco Lumen · éxito | `#1f6b3f` / `#ffffff` | 6,50:1 | 4,5:1 |
| FDR · texto | `#111111` / `#ffffff` | 18,88:1 | 4,5:1 |
| FDR · secundario | `#5c564e` / `#ffffff` | 7,25:1 | 4,5:1 |
| FDR · terciario | `#6b6b6b` / `#ffffff` | 5,33:1 | 4,5:1 |
| FDR · acento | `#b51f64` / `#ffffff` | 6,28:1 | 4,5:1 |
| FDR · borde de control | `#858585` / `#ffffff` | 3,69:1 | 3:1 |
| FDR · texto de la acción primaria | `#f2f2f0` / `#111111` | 16,85:1 | 4,5:1 |
| FDR · anillo de foco | `#b51f64` / `#ffffff` | 6,28:1 | 3:1 |
| FDR · punto de estado éxito | `#34944f` / `#ffffff` | 3,82:1 | 3:1 |
| FDR · punto de estado aviso | `#a87400` / `#ffffff` | 4,07:1 | 3:1 |
| FDR · punto de estado crítico y borde de error | `#a8221a` / `#ffffff` | 7,22:1 | 3:1 |

## 7. Comprobaciones antes de sellar
- **axe-core 4.14.1** (vía @axe-core/playwright 4.14.0, Chromium headless), etiquetas `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa`, `wcag22aa`, vista de 390 × 844 px, 19 nov 2026, sobre las pantallas con las huellas de la sección 8. Salida en bruto en `axe/`. La pasada del 18 nov no guardó la salida y se repitió para registrarla.
- **Manual (A03, B02, B04, C02, D02, E01, E03, F01):** revisión del CSS y del DOM, por Claude, el 18 y el 19 nov 2026.
- **Recalculado a mano:** los 6 contrastes de la hoja y los 19 pares de la sección 6.
- **Pruebas de teclado para adjudicar la auditoría manual** (Chromium 153.0.8010.12 vía Playwright 1.65.1, sin interfaz, Linux, 19 nov 2026): secuencias de Tab en las pantallas 01, 02, 03, 05 y 06 con el estilo de contorno del elemento enfocado; Espacio en la casilla de 01; flecha abajo en el grupo de radio de 03 y en el desplegable de 06. Resultados en el cruce v2.1, sección 3.
- **H32 (pendiente):** en ese mismo entorno, escribir en «Rol que buscas», poner el foco en el desplegable y pulsar Enter no produjo ninguna navegación ni borró el campo. No se ha reproducido en el entorno de la auditoría original; no se le atribuye causa.

## 8. Versiones vinculadas (huellas sha256)
| Recurso | Versión | Huella |
|---|---|---|
| `pantallas/01-banco-lumen-acceso.html` | 18 nov 2026 | `a278acfeb7fa46ec3d7687d9135f4c2f7405862ed51698ef9bf3772982c861fd` |
| `pantallas/02-banco-lumen-panel.html` | 18 nov 2026 | `0ab408ed3aeaba1b6dfcbce5a9b031ab35dc1956fbad363671bfc2c699641eaa` |
| `pantallas/03-banco-lumen-transferencia.html` | 18 nov 2026 | `18aa3505150311d5f24bd7130ffc21ba490fe0e5428e534ba3f031237f3172cb` |
| `pantallas/04-banco-lumen-error.html` | 18 nov 2026 | `cd5e88dc68a70d88fc25962c04d1457b6a743ab86e13690d5a81b4116f02edb0` |
| `pantallas/05-fdr-panel-agente-empleo.html` | 18 nov 2026 | `ef103d89f186b75e6a01ea42a19435d7664cdb9bf2aedf5096302a5aae1b706f` |
| `pantallas/06-fdr-formulario-preferencias.html` | 18 nov 2026 | `92fd0f4217e56640488d933fc961383c70bbba9f7f5699f3a28dbb0ed6b9cd6e` |
| `auditoria-manual.md` (entrega ciega) | v1.0, cerrada el 18 nov 2026, 22:26 | `0cbf67fa2f8105ca3012e428559148708d76ccf0812ccf1d7bbb2742a4d4b7d4` |
| `axe/axe-json.js` | 19 nov 2026 | `51473882d41dd8f44db3673ddd232ee23f5afdb676fb0e6a376438cc5eeead13` |
| `evals/examen-accesibilidad.sh` | 20 nov 2026 (entorno de referencia: `CLAUDE.md` de `v0.8.0`, herramientas acotadas) | `d9374406e2437ebb558a702f63f64733146abc700fa46568eb5ceed2d24d033a` |
| `evals/comprobar-aislamiento.sh` | 20 nov 2026 (rutas de coincidencias) | `b431dab34fe76ca1a1e1fd6721eb23eba570b713dee49ee2be6f78e125c076de` |
| `evals/leer-traza.py` | 19 nov 2026 | `1d2369211ffbfbe4a171056e3acccc167c013978a04c00e4256383a98fc2a2c6` |
| Plugin `design-team` | etiqueta anotada `v0.8.0` (objeto de etiqueta `36720d98e1f6b951c1b6ac2b6445cc8bd5a8b5d5`) | commit `6443de612620dcac42df2c7eaea37897642ba9e3` |

Las huellas de los seis JSON de axe están en `axe/LEEME.md`. El commit de pre-registro fija todas estas versiones en git. Si un recurso cambia antes del commit, se recalcula su huella y se anota aquí con el motivo.

**Auditoría manual.** La entrega ciega es la v1.0 de la tabla anterior y no se modifica. Las aclaraciones posteriores de Francia (por ejemplo, del 19 nov sobre las herramientas que no usó) van en `auditoria-manual-anexo.md`, con fecha, y **no** se usan para puntuar la entrega ciega.

## 9. Aislamiento del agente evaluado
- Cada ejecución es un proceso nuevo de Claude Code (`claude -p`): **contexto nuevo**, sin el historial de esta ni de ninguna otra conversación.
- Material permitido, y el único presente en el aula: el plugin y el `CLAUDE.md` extraídos de `v0.8.0` (el plugin sin carpetas `evals`) y la pantalla del caso. No están la hoja, la auditoría, el cruce, las observaciones, `axe/` ni `historial/`.
- Herramientas en el contexto: solo `Read`, `Grep`, `Glob`, `Skill`, `Task` (subagentes) y `Bash` aprobado solo para `python3`. Sin escritura ni red.
- **Traza:** `traza.jsonl` con cada llamada a herramientas, `traza.md` legible y `verificacion.md`, que comprueba que no se leyó nada fuera del aula ni nada con nombres del material de referencia. Se conservan en `evals/archivo/accesibilidad/precision/<pantalla>/ejecucion-<n>/`.
- **Fuentes que carga Claude Code además del aula** (configuración de usuario de quien lo lanza): instrucciones de usuario (`~/.claude/CLAUDE.md`), memoria por proyecto, ajustes y sus hooks, skills, agentes, comandos y plugins de usuario, `CLAUDE.md` de las carpetas superiores al aula y ajustes gestionados del sistema. La traza no las muestra.
- **Comprobación del aislamiento (pendiente, la hace Francia antes de la ejecución 01), en el mismo Mac y la misma cuenta que lanzarán el auditor:**
  1. `bash evals/comprobar-aislamiento.sh` (solo lectura): registra qué fuentes existen, sus tamaños y cuántas coincidencias tienen con palabras del ejercicio, sin volcar contenido. Resultado en `evals/precision/aislamiento/`.
  2. `bash evals/examen-accesibilidad.sh sonda`: la misma aula, sin pantalla; el agente enumera las instrucciones, memoria y skills que tiene cargadas y si sabe algo de S1.C. Traza en `evals/archivo/accesibilidad/precision/sonda-aislamiento/`.
  3. Criterio: 0 coincidencias en instrucciones, memoria, skills, agentes, comandos y plugins; ningún hook de inicio de sesión o de envío de mensaje que añada contexto; ninguna skill de usuario `auditing-accessibility` que compita con el plugin congelado; y la sonda no muestra información de S1.C.
  4. Si algo falla: no se toca la configuración personal de Francia. Se prepara un entorno de auditoría que no la cargue (configuración de usuario aparte solo para el auditor) y se repiten los pasos 1 y 2 en ese entorno.
- **Primera comprobación (20 nov 2026, 12:24, Claude Code 2.1.325): no supera el criterio.** No hay información de S1.C en el contexto: la sonda no conoce el contenido de la hoja, la auditoría ni el cruce, y en instrucciones, memoria, skills, agentes y comandos de usuario hay 0 coincidencias. Pero el entorno no está aislado: (1) `~/.claude/plugins` tiene 3 coincidencias con palabras del ejercicio, en archivos sin identificar; (2) la sesión cargó 134 skills, entre ellas dos de accesibilidad ajenas al plugin congelado (`anthropic-skills:auditing-accessibility` y `design:accessibility-review`), lo que pone en riesgo P1; (3) la sesión cargó 17 servidores MCP y conectores (correo, Drive, calendario y otros). Evidencia: `aislamiento/comprobacion-20261120-1224.txt` y `evals/archivo/accesibilidad/precision/sonda-aislamiento/ejecucion-1/`.
- **Entorno de auditoría preparado (20 nov 2026), sin tocar la configuración de Francia.** `examen-accesibilidad.sh` lanza el auditor con `--setting-sources project` (sin ajustes de usuario ni locales) y `--strict-mcp-config` con una lista vacía (sin servidores MCP ni conectores). Cada ejecución guarda `entorno.txt` con lo que cargó la sesión: modelo, plugins, servidores MCP, skills, agentes, herramientas y skills de accesibilidad ajenas al plugin. `comprobar-aislamiento.sh` añade las rutas (no el contenido) de los archivos con coincidencias.
- **Pendiente:** repetir la comprobación y la sonda con el entorno nuevo. Criterio de `entorno.txt`: plugins = solo `design-team 0.8.0`; servidores MCP = ninguno; skills de accesibilidad ajenas = ninguna. Si las skills sincronizadas de la cuenta siguen cargándose, el paso siguiente es una carpeta de configuración aparte solo para el auditor, que requiere iniciar sesión una vez en ella.
- **Segunda comprobación (20 nov 2026, 19:52, entorno nuevo).** `sonda-aislamiento/ejecucion-2/entorno.txt`: servidores MCP **ninguno** ✔; skills de accesibilidad ajenas al plugin **ninguna** ✔ (de 134 skills a 23: las 6 de `design-team` y 17 integradas en Claude Code); agentes: los 6 de `design-team` y 6 integrados; plugins: `design-team 0.8.0` y 5 plugins integrados en Claude Code (`cc-plugin-agents-md`, `-telemetry`, `-privacy`, `-plugin-authoring`, `-easel`), que también estaban en la primera sonda y no vienen de la configuración de Francia. La sonda no conoce el contenido de la hoja, la auditoría ni el cruce; traza con 0 llamadas a herramientas. Las 3 coincidencias de `~/.claude/plugins` son falsos positivos (código de una librería de red del plugin de Telegram y un test de otro plugin) y esos plugins ya no se cargan. **Pendiente de decisión de Francia:** (a) si el criterio «plugins = solo `design-team`» admite los plugins integrados de Claude Code; (b) qué `CLAUDE.md` va al aula.
- **Decisión de Francia (20 nov 2026, por recomendación de Claude) para un entorno de referencia reproducible:**
  - (a) **Criterio de plugins reformulado después de ver la segunda sonda:** «plugins de la configuración o de la cuenta de Francia: solo `design-team 0.8.0`; los plugins integrados en Claude Code (`cc-plugin-…`) se admiten y se registran en `entorno.txt`». Motivo: vienen con el producto, no son de accesibilidad y no se pueden quitar sin desactivar también el plugin examinado. Es un criterio del entorno, no de la puntuación.
  - (b) **`CLAUDE.md` del aula = el de la etiqueta `v0.8.0`:** instrucciones congeladas como el plugin (P1) y sin mención a S1.C, para medir al agente tal como trabaja normalmente.
  - (c) **Herramientas en el contexto acotadas** a las que usa la skill (`Read`, `Grep`, `Glob`, `Skill`, `Task`, `Bash` limitado a `python3`): sin web ni escritura, para que la ejecución sea reproducible y la traza no tenga intentos denegados.
  - **Criterio final del entorno** (en `entorno.txt` de la sonda 3 y de cada ejecución): plugins de usuario o cuenta = solo `design-team 0.8.0`; servidores MCP = ninguno; skills de accesibilidad ajenas = ninguna; herramientas = las seis de (c); y la sonda no muestra información de S1.C.
- **Tercera comprobación (20 nov 2026, 20:09, entorno de referencia final): supera el criterio.** `sonda-aislamiento/ejecucion-3/`: `CLAUDE.md` de `v0.8.0`; plugins de usuario o cuenta: solo `design-team 0.8.0` (más los 5 integrados de Claude Code, registrados); servidores MCP: ninguno; 23 skills, ninguna de accesibilidad ajena al plugin; herramientas: `Task`, `Bash`, `Glob`, `Grep`, `Read`, `Skill`; 0 llamadas a herramientas; la sonda no tiene información de S1.C (con el `CLAUDE.md` de `v0.8.0` ya no sabe que la prueba existe).
- **Límite declarado:** la sonda depende de lo que el modelo informa de su propio contexto; por eso se combina con la comprobación de archivos. La traza tampoco muestra lo que el modelo sabe por su entrenamiento.

## 10. Hallazgos adicionales confirmados después de ejecutar (no son semillas)
Confirmados por Francia el 20 nov 2026 a partir de los informes del agente (R11). No cambian la cobertura del conjunto sembrado (25 semillas); se publican aparte.

| ID | Pantalla | Elemento | Aceptados | No aceptados | Descripción | Evidencia |
|---|---|---|---|---|---|---|
| N01 | 06 | Campo «Rol que buscas» (`#rol`) | 3.3.2 | — | El campo se muestra en error estando vacío, así que se exige, pero ni la etiqueta ni el código indican que sea obligatorio (sin «obligatorio», `required` ni `aria-required`). Límite: la maqueta no declara en ningún sitio que el campo sea obligatorio; se deduce del estado de error. | 06 · l. 39–40 |
| N02 | 06 | Interruptor «Solo ofertas en remoto» (`.sw`) | 1.4.1 | 1.4.11 (los dos colores tienen ≥ 3:1 frente al fondo) | El estado solo se distingue por el color: gris `#858585` apagado, magenta `#b51f64` encendido, sin pulgar, forma ni texto. El estado sí se expone al lector de pantalla (`aria-checked`). La sección 6 de la v1.3 decía que el resto de controles cumplía: la referencia estaba incompleta. | 06 · l. 21–22 y l. 60 |
