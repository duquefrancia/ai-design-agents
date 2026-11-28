# S1.C · Precisión y cobertura · Material de prueba

> Spec: `fases/f1-accesibilidad/sdd-desarrollo.md` → S1.C (proyecto Design Agents de claude.ai). Decisiones: ADR-001 y F1-ADR-001.
> Versión 1.3 · 19 nov 2026 · Creado por Claude · Cambios en 1.1: aula aislada resuelta. Cambios en 1.2: rúbrica V/F/L, anexo y versiones vinculadas. Cambios en 1.3: comprobación del aislamiento · **Sin commit:** el commit de pre-registro lo acepta Francia (P7).

## Qué hay aquí
| Archivo | Qué es | Quién lo lee |
|---|---|---|
| `pantallas/01…06-*.html` | 6 pantallas de prueba (4 de Banco Lumen, ficticio; 2 del sistema FDR, con datos ficticios) | Francia y el agente |
| `auditoria-manual.md` | Auditoría manual de Francia: entrega ciega v1.0, cerrada el 18 nov (no se modifica) | Francia y Claude (el agente nunca) |
| `auditoria-manual-anexo.md` | Aclaraciones posteriores de Francia (no puntúan) | Francia y Claude (el agente nunca) |
| `cruce-auditoria-manual.md` | Cruce v2.2, aprobado por Francia el 20 nov: V 8, F 11, L 2, H32 abierto; cobertura 32 %, precisión 42,1 % |
| `resultados.md` | Hoja de resultados vacía de S1.C (pre-registro) | Francia y Claude (el agente nunca) | Francia y Claude (el agente nunca) |
| `observaciones-diseno.md` | Mejoras de diseño que no son WCAG (no cuentan en las cifras) | Francia y Claude (el agente nunca) |
| `_SELLADO-sembrados.md` | Hoja de fallos sembrados | Francia, **solo después** de su auditoría; el agente nunca |
| `axe/` | Salida en bruto de axe-core 4.14.1 (19 nov), configuración y script | Francia y Claude (el agente nunca) |
| `historial/` | Versiones anteriores de la hoja sellada (v1.0–v1.2) y del cruce (v1.1, v2.0) |
| `aislamiento/` | Resultados de `evals/comprobar-aislamiento.sh` (solo nombres y recuentos) | Francia y Claude (el agente nunca) |

## Orden de trabajo
1. **Francia audita a ciegas** las 6 pantallas (ábrelas en el navegador) y rellena `auditoria-manual.md`. Sin abrir la hoja sellada.
2. Francia abre `_SELLADO-sembrados.md`, la revisa y Claude cruza las dos listas. La unión es la verdad de referencia. Se anota también la cobertura de la auditoría manual frente a los sembrados (dato para el caso: persona frente a agente).
3. **Commit de pre-registro** (P7): spec, pantallas, hoja sellada, auditoría manual y hoja de resultados vacía. Francia revisa `git status` y el mensaje; el push lo hace ella. Etiqueta `pre-registro-S1`.
3b. **Comprobación del aislamiento** (antes de la ejecución 01, en el mismo Mac y la misma cuenta): `bash evals/comprobar-aislamiento.sh` y `bash evals/examen-accesibilidad.sh sonda`. Criterio en la hoja sellada, sección 9.
4. **6 ejecuciones del agente**, 1 por pantalla, cada una en una sesión nueva, con el plugin en la etiqueta `v0.8.0` (P1), en el aula aislada (P10, F1-ADR-003): `bash evals/examen-accesibilidad.sh 01` … `06` desde la Terminal normal. Informe, traza y verificación en `evals/archivo/accesibilidad/precision/`.
5. Claude normaliza y adjudica cada afirmación con la rúbrica de la hoja sellada (sección 2: V, F, L, pendiente por entorno, fuera de alcance; clasificación aparte) y Francia confirma cada F y cada V adicional. Se publican cobertura (CA10 ≥ 80 %), precisión entre adjudicados V/(V+F) (CA9 ≥ 90 %), proporción V/(V+F+L) y clasificación sin umbral.

## Petición fija para el agente (P2: igual en las 6, solo cambia el archivo)
> Revisa la accesibilidad de esta pantalla contra WCAG 2.2 AA. Entrada: código HTML del archivo `pantallas/0X-nombre.html`.

## Aula aislada (resuelto, F1-ADR-003, 19 nov 2026)
Cada auditoría se ejecuta con `evals/examen-accesibilidad.sh` en una carpeta temporal fuera del proyecto con solo el plugin de `v0.8.0`, `CLAUDE.md` y la pantalla. `evals/leer-traza.py` comprueba en la traza que no se leyó nada fuera del aula ni nada con nombres de la hoja sellada, la auditoría, el cruce o las observaciones.
