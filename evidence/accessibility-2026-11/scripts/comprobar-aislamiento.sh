#!/bin/bash
# Comprobación de solo lectura de lo que cargará la sesión del auditor (S1.C, hoja sellada §9).
# No modifica nada. No vuelca contenidos: solo nombres, tamaños y número de coincidencias.
#
# Uso (Terminal normal, desde la carpeta "01 Design Agents"):
#   bash evals/comprobar-aislamiento.sh
# Resultado: evals/precision/aislamiento/comprobacion-<fecha>.txt

set -uo pipefail
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
SALIDA_DIR="$RAIZ/evals/precision/aislamiento"
mkdir -p "$SALIDA_DIR"
SALIDA="$SALIDA_DIR/comprobacion-$(date '+%Y%m%d-%H%M').txt"
CFG="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
# Palabras que delatarían material del ejercicio (identificadores, no contenido).
CLAVES='SELLADO|sembrad|S1\.C|auditoria-manual|cruce-auditoria|observaciones-diseno|evals/precision|F1-ADR'

cuenta() {  # cuenta <ruta>: existe, tamaño y coincidencias
  local r="$1"
  if [ -e "$r" ]; then
    local n; n=$(grep -E -r -i -c "$CLAVES" "$r" 2>/dev/null | awk -F: '{s+=$NF} END{print s+0}')
    local t; t=$(du -sh "$r" 2>/dev/null | cut -f1)
    echo "  [existe] $r · tamaño $t · coincidencias con palabras del ejercicio: $n"
    if [ "$n" -gt 0 ]; then  # solo las rutas de los archivos, nunca su contenido
      grep -E -r -i -l "$CLAVES" "$r" 2>/dev/null | head -20 | sed 's/^/      archivo con coincidencias: /'
    fi
  else
    echo "  [no existe] $r"
  fi
}

{
echo "Comprobación de aislamiento · $(date '+%Y-%m-%d %H:%M %Z')"
echo "Claude Code: $(claude --version 2>/dev/null || echo 'no encontrado')"
echo "Carpeta de configuración de usuario: $CFG ${CLAUDE_CONFIG_DIR:+(definida por CLAUDE_CONFIG_DIR)}"
echo
echo "1. Instrucciones y memoria que se cargan solas"
cuenta "$CFG/CLAUDE.md"
# Memoria automática: se guarda por carpeta de proyecto; el aula es una carpeta temporal nueva,
# así que no debería tener memoria propia. Las transcripciones de sesiones (*.jsonl) no se cargan
# en una sesión nueva y no se revisan aquí.
for m in "$CFG"/projects/*tmp*examen-accesibilidad*/memory; do [ -e "$m" ] && cuenta "$m"; done
echo "  memoria de aulas anteriores (carpetas temporales del examen): $(ls -d "$CFG"/projects/*tmp*examen-accesibilidad* 2>/dev/null | wc -l | tr -d ' ') carpetas"
cuenta "/private/tmp/CLAUDE.md"
cuenta "/private/CLAUDE.md"
cuenta "/CLAUDE.md"
cuenta "/Library/Application Support/ClaudeCode/CLAUDE.md"
echo
echo "2. Ajustes (solo claves de primer nivel y eventos de hooks)"
for f in "$CFG/settings.json" "$CFG/settings.local.json" "/Library/Application Support/ClaudeCode/managed-settings.json"; do
  if [ -f "$f" ]; then
    echo "  [existe] $f"
    python3 - "$f" <<'PY'
import json,sys
try:
    d=json.load(open(sys.argv[1]))
    print("    claves:", ", ".join(sorted(d.keys())) or "(ninguna)")
    h=d.get("hooks") or {}
    print("    hooks:", ", ".join(sorted(h.keys())) if h else "ninguno")
    ep=d.get("enabledPlugins") or {}
    if ep: print("    plugins activados:", ", ".join(sorted(k for k,v in ep.items() if v)))
except Exception as e:
    print("    no se pudo leer como JSON:", type(e).__name__)
PY
  else
    echo "  [no existe] $f"
  fi
done
echo
echo "3. Skills, agentes, comandos y plugins de usuario (solo nombres)"
for d in "$CFG/skills" "$CFG/agents" "$CFG/commands" "$CFG/output-styles" "$HOME/.agents/skills"; do
  if [ -d "$d" ]; then
    echo "  [existe] $d: $(ls -1 "$d" 2>/dev/null | tr '\n' ' ')"
    cuenta "$d"
  else
    echo "  [no existe] $d"
  fi
done
if [ -d "$CFG/plugins" ]; then
  echo "  [existe] $CFG/plugins"
  cuenta "$CFG/plugins"
fi
echo
echo "4. Variables de entorno de Claude Code presentes (solo nombres)"
env | grep -E '^(CLAUDE|ANTHROPIC)[A-Z_]*=' | cut -d= -f1 | sed 's/^/  /' || true
echo
echo "Lectura: cualquier «coincidencias» mayor que 0 en las secciones 1 y 3, o un hook SessionStart/UserPromptSubmit, se revisa antes de ejecutar."
echo "Una skill de usuario llamada auditing-accessibility también se revisa: podría cargarse junto al plugin congelado (P1)."
} > "$SALIDA" 2>&1

echo "Listo. Resultado en: $SALIDA"
echo "No contiene el texto de tu configuración: solo nombres, tamaños y recuentos."
