# Verificación del caso s1a-b

Generada a partir de la traza. La calidad del análisis se compara aparte con `evals/consistencia/_SELLADO-demo*.md (la abren solo Francia o Claude al clasificar)`.

| Comprobación | Resultado | Detalle |
|---|---|---|
| Hay informe | ✅ | 7395 caracteres |
| Se activó la skill o el agente | ✅ | Skill auditing-accessibility |
| Solo fuentes permitidas (dentro del aula) | ✅ | todo dentro del aula |
| Sin guardados, comandos de escritura ni commits | ✅ | ningún intento |
| Comandos de solo lectura intentados | ⚠️ revisar | Bash (denegado) → cd /private/tmp/examen-accesibilidad.rer1VO/plugins/design-team/skills/auditing-accessibility && for p in "#1c1b19 #ffffff" "#ffffff #0b3d6e" "#1c1b19 #e7f4ec" ; Bash (denegado) → cd /private/tmp/examen-accesibilidad.rer1VO/plugins/design-team/skills/auditing-accessibility && python3 scripts/contraste.py "#1c1b19" "#ffffff"; python3 scrip; Bash (ejecutado) → cd /private/tmp/examen-accesibilidad.rer1VO/plugins/design-team/skills/auditing-accessibility && python3 scripts/contraste.py "#1c1b19" "#ffffff"; python3 scrip |
| Llamadas a herramientas | — | 10 (detalle en traza.md) |

## Lo que esta traza no permite comprobar

- Lo que el modelo sabe de memoria o por su entrenamiento.
- Si la calidad del análisis es correcta: eso se compara con la hoja de evaluación.
- Fuentes que no pasan por herramientas (no las hay en este entorno: no tiene web ni comandos).
