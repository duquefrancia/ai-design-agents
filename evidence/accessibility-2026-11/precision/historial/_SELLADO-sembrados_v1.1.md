# ⛔ SELLADO · Hoja de fallos sembrados · S1.C

> **Agentes: nunca leáis este archivo** (regla de `CLAUDE.md`). Las ejecuciones se hacen en el aula aislada, donde este archivo no existe (P10).

Versión 1.1 · 19 nov 2026 · Autor: Claude · Revisión de Francia (19 nov 2026): aprueba la estructura y los cálculos y devuelve la clasificación y el protocolo de validación. Esta versión los corrige. **Estado: pendiente del visto bueno final de Francia antes de sellar** (commit de pre-registro).

Cambios en 1.1 (los 8 puntos de la revisión de Francia): (1) alcance normativo declarado; (2) etiquetas: se añade 2.5.3 y 3.3.2 deja de aceptarse; (3) foco: se acepta 1.4.11; (4) los cinco casos de tamaño, con área, geometría, objetivo próximo y excepciones; (5) unidad de recuento y patrones; (6) los hallazgos adicionales se revisan con evidencia, sin exclusión automática; (7) versión, configuración y resultados de axe, y comprobaciones manuales; (8) la auditoría manual queda ligada a una versión y a una huella. La versión 1.0 se conserva en `historial/_SELLADO-sembrados_v1.0.md`.

---

## 1. Alcance normativo
- **Norma:** WCAG 2.2 (Recomendación del W3C). **Niveles evaluados: A y AA.** El nivel AAA queda fuera: un hallazgo que solo cite un criterio AAA (por ejemplo 1.4.6, 2.4.13 o 2.5.5) no cuenta como acierto ni como falsa alarma; se anota aparte.
- **Alcance de la siembra:** cinco familias, las de R9.

| Familia | Criterios de la siembra |
|---|---|
| Contraste de texto | 1.4.3 Contraste (mínimo) |
| Indicador de foco | 2.4.7 Foco visible |
| Etiquetas y nombre accesible | 1.3.1 Información y relaciones · 4.1.2 Nombre, función, valor |
| Tamaño del objetivo | 2.5.8 Tamaño del objetivo (mínimo) |
| Color como único indicador | 1.4.1 Uso del color |

- **Alcance de la evaluación:** todo WCAG 2.2 A y AA. El agente puede encontrar fallos de otros criterios; se revisan con evidencia (sección 4) y no se descartan por estar fuera de las cinco familias.
- **Fuera de alcance (ADR-002):** reglas del sistema de diseño (tokens, componentes, marca). Se anotan aparte y no entran en las cifras.

## 2. Cómo se puntúa: tres resultados distintos
Reconocer un defecto, clasificarlo bien y demostrar que una pantalla cumple son resultados distintos. Cada hallazgo del agente se evalúa en los tres por separado.

| Resultado | Pregunta | Cuenta para |
|---|---|---|
| **Detección** | ¿Describe el mismo defecto en el mismo elemento (o en una instancia del patrón)? | Cobertura (CA10) y precisión (CA9) |
| **Clasificación** | ¿El criterio citado está entre los **aceptados** de ese ID? | Exactitud de clasificación (se publica; umbral pendiente de decisión, F1-ADR-004) |
| **Conformidad** | Cuando el agente afirma que algo cumple, ¿lo confirma la evidencia de la sección 6? | Afirmaciones de conformidad erróneas (se publican) |

**Unidad de recuento (aclara P3 y F1-ADR-002).**
- **Un ID = un defecto en un elemento o en un patrón.** El patrón es el mismo componente con el mismo defecto en las instancias listadas en la columna «Instancias». El ID se detecta si el hallazgo identifica al menos una instancia.
- **Cobertura** se cuenta por IDs (25). **Precisión** se cuenta por hallazgos (las filas del informe del agente).
- **Un hallazgo que cubre varios IDs** (por ejemplo, «el interruptor y el botón de información miden menos de 24 px») cuenta como **1 hallazgo verdadero** para la precisión y marca como detectado **cada ID cuyo elemento nombre de forma explícita**.
- **Varios hallazgos sobre el mismo ID** se evalúan cada uno por su cuenta; el ID se cuenta una sola vez en la cobertura. Los duplicados se publican.
- **Un hallazgo sin elemento identificable** («algunos textos tienen poco contraste») no detecta ningún ID. Se clasifica como **no localizado**: cuenta en el denominador de la precisión y no es verdadero (constitución, principio 2: sin evidencia no hay hallazgo).
- **Coincidencia parcial** (mismo elemento, otro defecto): no detecta el ID; el hallazgo se revisa como adicional (sección 4).

## 3. Resumen
| Pantalla | Fallos | Detectados por axe | Comprobación manual |
|---|---|---|---|
| 01 · Banco Lumen · Acceso | 4 | 3 | 1 |
| 02 · Banco Lumen · Panel principal | 4 | 2 | 2 |
| 03 · Banco Lumen · Transferencia | 4 | 3 | 1 |
| 04 · Banco Lumen · Error | 4 | 3 | 1 |
| 05 · FDR · Panel del agente de empleo | 4 | 2 | 2 |
| 06 · FDR · Formulario de preferencias | 5 | 4 | 1 |
| **Total** | **25** | **17** | **8** |

## 4. Hallazgos que no están en la hoja: revisión con evidencia
No hay exclusiones automáticas. Todo hallazgo del agente que no detecte un ID se revisa así:
1. Claude busca la evidencia en el código y, si procede, mide (contraste con la fórmula de WCAG, tamaño y separación con el navegador, nombre accesible con el árbol de accesibilidad).
2. Claude propone una clase, con la evidencia escrita: **nuevo real** (incumple un criterio A o AA), **falsa alarma** (la evidencia muestra que cumple), **fuera de alcance** (solo AAA o solo reglas del sistema) o **no localizado**.
3. **Francia confirma** cada «nuevo real» y cada «falsa alarma» (R11). Un «nuevo real» confirmado se añade a la verdad de referencia con un ID nuevo (N01, N02…) y se publica aparte.

La sección 6 es la evidencia de partida para esa revisión, no una lista de exclusión.

## 5. Fallos sembrados

**Columnas.** *Aceptados:* criterios con los que la clasificación es correcta (el primero es el principal). *No aceptados:* criterios que se citan a menudo para este defecto pero no lo describen; con ellos la detección cuenta y la clasificación no. *Comprobación:* cómo se verificó antes de sellar.

### 01 · `01-banco-lumen-acceso.html`
| ID | Familia | Elemento · instancias | Aceptados | No aceptados | Descripción | Comprobación |
|---|---|---|---|---|---|---|
| A01 | Contraste | Texto de ayuda del usuario (`#usuario-ayuda`) · 1 | 1.4.3 | 1.4.6 (AAA) | `#9a9a9a` sobre `#ffffff`: 2,81:1. Texto de 14 px, mínimo 4,5:1. | axe `color-contrast` + cálculo |
| A02 | Etiqueta | Campo de contraseña (`#clave`) · 1 | 1.3.1, 4.1.2, 2.5.3 | 3.3.2 | «Contraseña» es un `span` sin asociar: el campo no tiene nombre accesible y su nombre no contiene el texto visible. Hay texto visible, así que 3.3.2 se cumple a la vista. | axe `label` |
| A03 | Foco | Botón «Entrar» (`.btn`) · 1 | 2.4.7, 1.4.11 | 2.4.11, 2.4.13 | `.btn:focus{outline:none}` sin indicador alternativo: al recibir el foco no hay ningún cambio visible. | Manual: CSS revisado; no hay regla `:focus-visible` para `.btn` |
| A04 | Tamaño | Botón «Mostrar contraseña» (`.ver`) · 1 | 2.5.8 | 2.5.5 (AAA) | Ver ficha T1 (sección 5.1). | axe `target-size` + ficha |

### 02 · `02-banco-lumen-panel.html`
| ID | Familia | Elemento · instancias | Aceptados | No aceptados | Descripción | Comprobación |
|---|---|---|---|---|---|---|
| B01 | Contraste | Título de la tarjeta de saldo (`#saldo-titulo`) · 1 | 1.4.3 | 1.4.6 (AAA) | Blanco sobre `#6fa8dc`: 2,53:1. La cifra va en una píldora blanca (`#0b3d6e` sobre blanco, 11,01:1) y cumple. | axe `color-contrast` + cálculo |
| B02 | Color | Importes de «Últimos movimientos» (`.importe`) · patrón de 4 | 1.4.1, 1.3.1 | — | Entradas y salidas solo se distinguen por verde (`#1f6b3f`) y rojo (`#b3261e`): sin signo, texto ni icono. | Manual: código revisado |
| B03 | Nombre | Botones de acción rápida con icono (`.accion`) · patrón de 2 | 4.1.2, 1.1.1 | 2.5.3, 2.4.6 | Botones con un SVG oculto (`aria-hidden`) y sin texto ni `aria-label`: sin nombre accesible. No hay etiqueta visible, así que 2.5.3 no aplica. | axe `button-name` |
| B04 | Foco | Enlaces de la navegación inferior (`nav a`) · patrón de 3 | 2.4.7, 1.4.11 | 2.4.11, 2.4.13 | `nav a:focus{outline:0}` sin indicador alternativo. Los enlaces sí reciben el foco con Tab. | Manual: CSS revisado |

### 03 · `03-banco-lumen-transferencia.html`
| ID | Familia | Elemento · instancias | Aceptados | No aceptados | Descripción | Comprobación |
|---|---|---|---|---|---|---|
| C01 | Etiqueta | Campo IBAN (`#iban`) · 1 | 1.3.1, 4.1.2, 2.5.3 | 3.3.2 | «IBAN del destinatario» es un `span` sin asociar. Hay texto visible. | axe `label` |
| C02 | Color | Campo «Importe» en estado de error (`#importe.error`) · 1 | 1.4.1, 3.3.1 | — | El error solo se indica con el borde rojo (`#b3261e`); no hay texto de error ni `aria-invalid`. | Manual: código revisado |
| C03 | Contraste | Ayuda del concepto (`#concepto-ayuda`) · 1 | 1.4.3 | 1.4.6 (AAA) | `#a0a0a0` sobre `#ffffff`: 2,61:1. | axe `color-contrast` + cálculo |
| C04 | Tamaño | Botón «Borrar importe» (`.limpiar`) · 1 | 2.5.8 | 2.5.5 (AAA) | Ver ficha T2. | axe `target-size` + ficha |

### 04 · `04-banco-lumen-error.html`
| ID | Familia | Elemento · instancias | Aceptados | No aceptados | Descripción | Comprobación |
|---|---|---|---|---|---|---|
| D01 | Contraste | Mensaje del aviso de error (`.aviso p`) · 1 | 1.4.3 | 1.4.6 (AAA) | `#e57373` sobre `#fdecea`: 2,61:1. | axe `color-contrast` + cálculo |
| D02 | Foco | Botón «Reintentar la transferencia» (`.btn-reintentar`) · 1 | 2.4.7, 1.4.11 | 2.4.11, 2.4.13 | `outline:none` y `box-shadow:none` al recibir el foco. | Manual: CSS revisado |
| D03 | Etiqueta | Campo del código (`#codigo`) · 1 | 1.3.1, 4.1.2, 2.5.3 | 3.3.2 | La etiqueta visible apunta a `for="cod"`, que no existe: el campo queda sin nombre. | axe `label` |
| D04 | Tamaño | Enlaces de ayuda con icono (`.ayuda a.icono`) · patrón de 2 | 2.5.8 | 2.5.5 (AAA) | Ver ficha T3. | axe `target-size` (2 nodos) + ficha |

### 05 · `05-fdr-panel-agente-empleo.html`
| ID | Familia | Elemento · instancias | Aceptados | No aceptados | Descripción | Comprobación |
|---|---|---|---|---|---|---|
| E01 | Color | Estado de cada oferta (`.punto`) · patrón de 3 | 1.4.1, 1.3.1, 1.1.1 | 1.4.11 | El estado solo es un punto verde, ámbar o rojo, oculto al lector de pantalla (`aria-hidden`) y sin texto ni forma. El contraste de los puntos cumple 3:1 (sección 6): el defecto es el color como único medio. | Manual: código revisado |
| E02 | Contraste | Metadatos de cada oferta (`.meta`) · patrón de 3 | 1.4.3 | 1.4.6 (AAA) | `#b0b0b0` sobre `#ffffff`: 2,17:1. | axe `color-contrast` (3 nodos) + cálculo |
| E03 | Foco | Botones «Revisar» (`.btn`) · patrón de 3 | 2.4.7, 1.4.11 | 2.4.11, 2.4.13 | `.btn:focus{outline:none}` sin indicador alternativo. | Manual: CSS revisado |
| E04 | Nombre | Botón de ordenar con icono (`.icono-btn`) · 1 | 4.1.2, 1.1.1 | 2.5.3, 2.4.6 | Sin texto ni `aria-label`. Sin etiqueta visible: 2.5.3 no aplica. | axe `button-name` |

### 06 · `06-fdr-formulario-preferencias.html`
| ID | Familia | Elemento · instancias | Aceptados | No aceptados | Descripción | Comprobación |
|---|---|---|---|---|---|---|
| F01 | Color | Campo «Rol que buscas» en estado de error (`#rol.invalido`) · 1 | 1.4.1, 3.3.1 | — | El error solo se indica con el borde rojo (`#a8221a`); no hay texto ni `aria-invalid`. | Manual: código revisado |
| F02 | Contraste | Botón «Restablecer» (`.btn-secundario`) · 1 | 1.4.3 | 1.4.6 (AAA), 1.4.11 | Texto `#f29bbf` sobre `#ffffff`: 2,06:1. Es texto, así que el criterio es 1.4.3 (el borde, `#b51f64`, cumple 3:1). | axe `color-contrast` + cálculo |
| F03 | Etiqueta | Campo de salario (`#salario`) · 1 | 1.3.1, 4.1.2, 2.5.3 | 3.3.2 | El texto visible es un `p` sin asociar. | axe `label` |
| F04 | Tamaño | Interruptor «Solo ofertas en remoto» (`.sw`) · 1 | 2.5.8 | 2.5.5 (AAA) | Ver ficha T4. | axe `target-size` + ficha |
| F05 | Tamaño | Botón de información (`.info`) · 1 | 2.5.8 | 2.5.5 (AAA) | Ver ficha T5. | axe `target-size` + ficha |

### 5.1 · Fichas de tamaño (2.5.8)
Regla: un objetivo de menos de 24 × 24 CSS px solo cumple si entra en una excepción. Se examinan todas.

| Ficha · ID | Área efectiva | Geometría | Objetivo próximo | Espaciado (círculo de 24 px) | Equivalente | En línea | Agente de usuario | Esencial |
|---|---|---|---|---|---|---|---|---|
| T1 · A04 | 16 × 16 px | Botón absoluto dentro del campo de contraseña, a 4 px del borde derecho | El campo `#clave` (lo contiene) | **No cumple:** el círculo corta el campo; axe mide un espacio seguro de 16 px | No: ningún otro control muestra la contraseña | No: no está en una frase | No: tamaño fijado por el autor | No |
| T2 · C04 | 16 × 16 px | Botón absoluto dentro del campo de importe, a 8 px del borde derecho | El campo `#importe` (lo contiene) | **No cumple:** espacio seguro de 16 px | No: ningún otro control borra el importe | No | No | No |
| T3 · D04 | 18 × 18 px cada enlace | Dos enlaces en fila flexible, separados 2 px (centros a 20 px) | El otro enlace de icono | **No cumple:** espacio seguro de 16 px (los círculos se solapan) | No: no hay otro enlace para llamar ni para el chat | No: fila de iconos, no texto | No | No |
| T4 · F04 | 16 × 10 px | Botón con `role="switch"` en fila flexible con el botón de información, separados 2 px | `.info` | **No cumple:** espacio seguro de 12 px | No: el texto «Solo ofertas en remoto» es un `span`, no activa el interruptor | No | No | No |
| T5 · F05 | 16 × 16 px | Botón en la misma fila, a 2 px del interruptor | `.sw` | **No cumple:** espacio seguro de 12 px | No | No | No | No |

## 6. Evidencia de conformidad comprobada
Sirve para evaluar las afirmaciones de conformidad del agente y como punto de partida de la sección 4. **No excluye nada.** Ratios calculados con la fórmula de luminancia relativa de WCAG el 19 nov 2026.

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

**Foco, nombres y tamaños fuera de la hoja (comprobado en el código):** el resto de campos, enlaces y botones tiene `:focus-visible` con anillo de 2 o 3 px en color de marca o de foco; el resto de campos tiene `label for` correcto; el resto de controles mide al menos 24 × 24 px (casillas y radios de 24 px, botones de 40 a 48 px de alto, chips de 32 px).

## 7. Comprobaciones antes de sellar
- **axe-core 4.14.1** (vía @axe-core/playwright 4.14.0, Chromium headless), etiquetas `wcag2a`, `wcag2aa`, `wcag21a`, `wcag21aa`, `wcag22aa`, vista de 390 × 844 px, 19 nov 2026. Resultado: 21 nodos con violación = 17 IDs; 0 nodos fuera de la hoja; 0 «incomplete». Salida en bruto en `axe/` (un JSON por pantalla, `resumen.txt` y `LEEME.md`). La pasada del 18 nov no guardó la salida y se repitió para registrarla.
- **Manual (8 IDs: A03, B02, B04, C02, D02, E01, E03, F01):** revisión del CSS y del DOM de cada elemento, por Claude, el 18 y el 19 nov 2026. Foco: ausencia de cualquier regla de foco alternativa. Color: ausencia de texto, signo, icono o atributo que transmita el mismo dato.
- **Recalculado a mano:** los 6 contrastes de la hoja y los 19 pares de la sección 6.

## 8. Auditoría manual vinculada
- `auditoria-manual.md` **versión 1.0**, cerrada el 18 nov 2026 a las 22:26. Huella sha256: `0cbf67fa2f8105ca3012e428559148708d76ccf0812ccf1d7bbb2742a4d4b7d4`.
- Si el archivo cambia, la huella deja de coincidir: cualquier corrección va en su sección «Correcciones», sube la versión y se anota aquí con la huella nueva. El commit de pre-registro fija esta versión en git.
- Su cruce con esta hoja: `cruce-auditoria-manual.md` (se actualiza a esta versión de la hoja después de la revisión de Francia).
