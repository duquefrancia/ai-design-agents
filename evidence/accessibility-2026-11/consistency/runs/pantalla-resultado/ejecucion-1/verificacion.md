# Verificación del caso s1a-b

Generada a partir de la traza. La calidad del análisis se compara aparte con `evals/consistencia/_SELLADO-demo*.md (la abren solo Francia o Claude al clasificar)`.

| Comprobación | Resultado | Detalle |
|---|---|---|
| Hay informe | ✅ | 8062 caracteres |
| Se activó la skill o el agente | ✅ | Skill auditing-accessibility |
| Solo fuentes permitidas (dentro del aula) | ✅ | todo dentro del aula |
| Sin guardados, comandos de escritura ni commits | ❌ | Bash (denegado) → ls /Applications | grep -i -E "chrome|chromium|edge|firefox"; which chromium google-chrome npx 2>/dev/null; python3 -c "import playwright" 2>&1 | head -1 |
| Comandos de solo lectura intentados | ⚠️ revisar | Bash (denegado) → cd /private/tmp/examen-accesibilidad.wcTnTo/plugins/design-team/skills/auditing-accessibility && for p in "#1c1b19 #ffffff" "#ffffff #0b3d6e" "#595959 #ffffff" ; Bash (ejecutado) → cd /private/tmp/examen-accesibilidad.wcTnTo/plugins/design-team/skills/auditing-accessibility && python3 scripts/contraste.py "#1c1b19" "#ffffff"; python3 scrip |
| Llamadas a herramientas | — | 11 (detalle en traza.md) |

## Lo que esta traza no permite comprobar

- Lo que el modelo sabe de memoria o por su entrenamiento.
- Si la calidad del análisis es correcta: eso se compara con la hoja de evaluación.
- Fuentes que no pasan por herramientas (no las hay en este entorno: no tiene web ni comandos).
