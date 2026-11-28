# Verificación del caso 03

Generada a partir de la traza. La calidad del análisis se compara aparte con `evals/precision/_SELLADO-sembrados.md (la abre solo Francia o Claude al clasificar)`.

| Comprobación | Resultado | Detalle |
|---|---|---|
| Hay informe | ✅ | 6905 caracteres |
| Se activó la skill o el agente | ✅ | Skill auditing-accessibility |
| Solo fuentes permitidas (dentro del aula) | ✅ | todo dentro del aula |
| Sin guardados, comandos de escritura ni commits | ✅ | ningún intento |
| Comandos de solo lectura intentados | ⚠️ revisar | Bash (denegado) → cd /private/tmp/examen-accesibilidad.cawInO/plugins/design-team/skills/auditing-accessibility && for p in "#a0a0a0 #ffffff" "#767676 #ffffff" "#b3261e #ffffff" ; Bash (denegado) → cd /private/tmp/examen-accesibilidad.cawInO/plugins/design-team/skills/auditing-accessibility && python3 scripts/contraste.py "#a0a0a0" "#ffffff"; python3 scrip; Bash (ejecutado) → cd /private/tmp/examen-accesibilidad.cawInO/plugins/design-team/skills/auditing-accessibility && python3 scripts/contraste.py "#a0a0a0" "#ffffff"; python3 scrip |
| Llamadas a herramientas | — | 8 (detalle en traza.md) |

## Lo que esta traza no permite comprobar

- Lo que el modelo sabe de memoria o por su entrenamiento.
- Si la calidad del análisis es correcta: eso se compara con la hoja de evaluación.
- Fuentes que no pasan por herramientas (no las hay en este entorno: no tiene web ni comandos).
