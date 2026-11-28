# Verificación del caso 05

Generada a partir de la traza. La calidad del análisis se compara aparte con `evals/precision/_SELLADO-sembrados.md (la abre solo Francia o Claude al clasificar)`.

| Comprobación | Resultado | Detalle |
|---|---|---|
| Hay informe | ✅ | 7041 caracteres |
| Se activó la skill o el agente | ✅ | Skill auditing-accessibility |
| Solo fuentes permitidas (dentro del aula) | ✅ | todo dentro del aula |
| Sin guardados, comandos de escritura ni commits | ❌ | Bash (denegado) → cd /private/tmp/examen-accesibilidad.l88TuA/plugins/design-team/skills/auditing-accessibility && for p in "#b0b0b0 #ffffff" "#5c564e #ffffff" "#6b6b6b #ffffff"  |
| Comandos de solo lectura intentados | ⚠️ revisar | Bash (denegado) → cd /private/tmp/examen-accesibilidad.l88TuA/plugins/design-team/skills/auditing-accessibility && python3 scripts/contraste.py "#b0b0b0" "#ffffff"; python3 scrip; Bash (denegado) → S=/private/tmp/examen-accesibilidad.l88TuA/plugins/design-team/skills/auditing-accessibility/scripts/contraste.py; python3 $S "#b0b0b0" "#ffffff"; python3 $S "#; Bash (ejecutado) → cd /private/tmp/examen-accesibilidad.l88TuA/plugins/design-team/skills/auditing-accessibility/scripts && python3 contraste.py "#b0b0b0" "#ffffff"; python3 contr |
| Llamadas a herramientas | — | 8 (detalle en traza.md) |

## Lo que esta traza no permite comprobar

- Lo que el modelo sabe de memoria o por su entrenamiento.
- Si la calidad del análisis es correcta: eso se compara con la hoja de evaluación.
- Fuentes que no pasan por herramientas (no las hay en este entorno: no tiene web ni comandos).
