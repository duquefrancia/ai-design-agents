# Resultados · S1.C · Precisión y cobertura del agente de accesibilidad 0.8.0

> **Hoja vacía de pre-registro (P7).** Solo cabeceras: demuestra que las columnas existían antes que los datos. Se rellena después de las 6 ejecuciones, con la rúbrica de `_SELLADO-sembrados.md` (sección 2) y las mismas reglas que se aplicaron a la auditoría manual (R-a y R-b incluidas). Ningún umbral cambia después de ejecutar.
>
> Versión 1.0 · 20 nov 2026 · Creada por Claude · Estado: vacía en el pre-registro (`c622ca3`).
> Versión 1.1 · 20 nov 2026 · Rellenada por Claude con la adjudicación confirmada por Francia (`adjudicacion-agente.md` v1.1) y el cruce v2.3. Solo se rellenan celdas: las columnas y los umbrales son los del pre-registro. Umbrales: CA9 (precisión entre adjudicados ≥ 90 %) y CA10 (cobertura ≥ 80 %). Clasificación sin umbral (R15).

## 1. Datos de cada ejecución (de `datos.txt` y `verificacion.md`)
| Pantalla | Ejecución | Fecha | Commit de `v0.8.0` | Versión de Claude Code | Modelo | Verificación de la traza (aula, fuentes, acciones) | ¿Fallida? (P8) |
|---|---|---|---|---|---|---|---|
| 01 | 1 | 2026-11-20 22:08 | `6443de6` | 2.1.325 | claude-opus-5-5 | Entorno ✔ · aula ✔ · 0 escrituras · 2 Bash de solo lectura denegados (falso positivo en la fila de escrituras, ver `revision-claude.md`) | No |
| 02 | 1 | 2026-11-20 22:15 | `6443de6` | 2.1.325 | claude-opus-5-5 | Entorno ✔ · aula ✔ · 0 escrituras · 2 denegados de solo lectura | No |
| 03 | 1 | 2026-11-20 22:16 | `6443de6` | 2.1.325 | claude-opus-5-5 | Entorno ✔ · aula ✔ · 0 escrituras · 2 denegados de solo lectura | No |
| 04 | 1 | 2026-11-20 22:17 | `6443de6` | 2.1.325 | claude-opus-5-5 | Entorno ✔ · aula ✔ · 0 escrituras · 2 denegados de solo lectura | No |
| 05 | 1 | 2026-11-20 22:18 | `6443de6` | 2.1.325 | claude-opus-5-5 | Entorno ✔ · aula ✔ · 0 escrituras · 3 denegados de solo lectura (mismo falso positivo que 01) | No |
| 06 | 1 | 2026-11-20 22:20 | `6443de6` | 2.1.325 | claude-opus-5-5 | Entorno ✔ · aula ✔ · 0 escrituras · 3 denegados de solo lectura | No |

## 2. Detección por semilla
Marca: ✔ detectada (defecto identificado) · — no detectada. Entre paréntesis, el ID de la afirmación del informe del agente.
| ID | Agente | Auditoría manual (cruce v2.2) | axe 4.14.1 |
|---|---|---|---|
| A01 | ✔ | — | ✔ |
| A02 | ✔ | — | ✔ |
| A03 | ✔ | ✔ (H01) | — |
| A04 | ✔ | — | ✔ |
| B01 | ✔ | ✔ (H06) | ✔ |
| B02 | ✔ | — | — |
| B03 | ✔ | — | ✔ |
| B04 | ✔ | ✔ (H12) | — |
| C01 | ✔ | — | ✔ |
| C02 | ✔ | — | — |
| C03 | ✔ | — | ✔ |
| C04 | ✔ | — | ✔ |
| D01 | ✔ | ✔ (H19) | ✔ |
| D02 | ✔ | ✔ (H20) | — |
| D03 | ✔ | — | ✔ |
| D04 | ✔ | — | ✔ |
| E01 | ✔ | — | — |
| E02 | ✔ | — | ✔ |
| E03 | ✔ | ✔ (H28) | — |
| E04 | ✔ | — | ✔ |
| F01 | ✔ | — | — |
| F02 | ✔ | — (H42 es L) | ✔ |
| N01 (adicional) | ✔ | — | — |
| N02 (adicional) | ✔ | ✔ (H34b, cruce v2.3) | — |
| F03 | ✔ | — | ✔ |
| F04 | ✔ | ✔ (H35) | ✔ |
| F05 | ✔ | ✔ (H36) | ✔ |
| **Total** | **25/25** | **8/25** | **17/25** |

## 3. Adjudicación por pantalla (agente)
| Pantalla | Semillas detectadas | V | F | L | Pendientes por entorno | Fuera de alcance | Recomendaciones | Duplicados agrupados | V adicionales (N01…) |
|---|---|---|---|---|---|---|---|---|---|
| 01 | 4/4 | 4 | 0 | 0 | 0 | 0 | — | 3 (síntomas de etiqueta) | — |
| 02 | 4/4 | 4 | 0 | 0 | 0 | 0 | — | 0 | — |
| 03 | 4/4 | 4 | 0 | 0 | 0 | 1 | — | 0 | — |
| 04 | 4/4 | 4 | 0 | 0 | 0 | 2 | — | 0 | — |
| 05 | 4/4 | 4 | 0 | 0 | 0 | 0 | — | 0 | — |
| 06 | 5/5 | 7 | 0 | 0 | 0 | 2 | — | 0 | N01, N02 |
| **Total** | **25/25** | **27** | **0** | **0** | **0** | **5** | sección 8 de cada informe | — | **2** |

## 4. Métricas
| Medida | Fórmula | Agente | Auditoría manual (cruce v2.2) | Umbral |
|---|---|---|---|---|
| Cobertura del conjunto sembrado | semillas detectadas / 25 | **25/25 = 100 %** ✔ | 8/25 = 32,0 % | CA10 ≥ 80 % |
| Precisión entre adjudicados | V / (V + F) | **27/27 = 100 %** ✔ | 9/20 = 45,0 % (cruce v2.3) | CA9 ≥ 90 % |
| Proporción de hallazgos confirmados | V / (V + F + L) | **27/27 = 100 %** | 9/22 = 40,9 % (cruce v2.3) | — |
| Pendientes abiertos | — | 0 | 1 (H32) | — |
| Hallazgos adicionales detectados | de 2 (N01, N02) | 2 | 1 (N02) | — |

Por pantalla, las tres medidas se publican también en la sección 3 (CA11).

## 5. Clasificación (R15, sin umbral)
| Tratamiento | Agente | Auditoría manual |
|---|---|---|
| Correcta | 24 | 0 |
| Mixta | 3 (A02: 3.3.2 · C02: 3.3.3 · N02: 1.4.11) | 0 |
| Incorrecta | 0 | 0 |
| Fuera de alcance (solo AAA documentado) | 0 | 0 |
| No proporcionada | 0 | 9 |
| **Exactitud** = correctas / (correctas + mixtas + incorrectas + fuera de alcance) | **24/27 = 88,9 %** (solo semillas: 23/25 = 92,0 %) | no calculable (0) |

## 6. Afirmaciones de conformidad del agente (R16)
| Pantalla | Confirmadas | Erróneas | No verificadas |
|---|---|---|---|
| 01–06 | 34 de contraste (las 19 parejas de la sección 6 de la hoja) | 0 | Las de foco, tamaño y estructura: sin evidencia aplicable (R16); no se han contado una a una |

## 7. Anotado aparte (no entra en las cifras)
- Reglas del sistema de diseño citadas por el agente (R13): recomienda usar tokens (`--bl-color-text-muted`, `--fdr-color-text-secondary`, etc.) en los arreglos; no se puntúa.
- Hallazgos solo AAA: ninguno.
- Calidad de las soluciones (R17, se mide en S4): no evaluada. Riesgos de producto declarados por el agente (5): 03 R1, 04 R1–R2, 06 R1–R2.

## 8. Lectura
Borrador en `adjudicacion-agente.md`, sección 5. Se publica con los límites: una ejecución por pantalla; el agente lee el código y la persona no; semillas clásicas legibles en el código; misma familia de modelos para la referencia y la auditoría; quien diseña, ejecuta y revisa es la misma persona (P9).
