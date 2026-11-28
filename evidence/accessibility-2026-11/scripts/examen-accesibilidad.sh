#!/bin/bash
# Examen aislado del agente de accesibilidad · S1.C (F1-ADR-003).
# Mismo patrón que evals/examen-heuristicas.sh. Deuda anotada: cuando llegue un
# tercer tipo de examen (banco de la Fase 2), los dos scripts se unen en uno.
#
# Uso (desde la carpeta "01 Design Agents", en la Terminal normal):
#   bash evals/examen-accesibilidad.sh 01        (01 a 06)
#   bash evals/examen-accesibilidad.sh 01 2      (el segundo número es la ejecución; por defecto, 1)
#   bash evals/examen-accesibilidad.sh firma     (S1.B: pantalla de la demo, demo/pantalla-firma.html)
#   bash evals/examen-accesibilidad.sh sonda     (prueba de aislamiento: misma aula, sin pantalla;
#                                                pregunta qué instrucciones, memoria y skills tiene cargadas)
#
# Qué hace:
#   1. Crea un "aula" temporal fuera del proyecto con SOLO: el plugin y el CLAUDE.md tal como
#      están en la etiqueta v0.8.0 (P1; sin carpetas evals) y la pantalla del caso.
#      No hay hoja sellada, ni auditoría manual, ni cruce, ni archivo de pruebas, ni git.
#   2. Ejecuta Claude Code sin interacción en el aula. Solo puede leer, buscar y
#      ejecutar python3 (el cálculo de contraste de la skill). Todo queda en la traza.
#   3. Guarda informe, traza y verificación en
#      evals/archivo/accesibilidad/precision/<pantalla>/ejecucion-<n>/
#   4. Borra el aula.

set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
CASO="${1:-}"
EJECUCION="${2:-1}"
ETIQUETA="v0.8.0"

case "$CASO" in
  01) PANTALLA="01-banco-lumen-acceso.html" ;;
  02) PANTALLA="02-banco-lumen-panel.html" ;;
  03) PANTALLA="03-banco-lumen-transferencia.html" ;;
  04) PANTALLA="04-banco-lumen-error.html" ;;
  05) PANTALLA="05-fdr-panel-agente-empleo.html" ;;
  06) PANTALLA="06-fdr-formulario-preferencias.html" ;;
  firma) PANTALLA="pantalla-firma.html"; ORIGEN="$RAIZ/demo" ;;   # S1.B (22 nov 2026)
  s1a-a) PANTALLA="pantalla-firma.html"; ORIGEN="$RAIZ/demo" ;;     # S1.A caso A: 5 ejecuciones (23 nov 2026, F1-ADR-008)
  s1a-b) PANTALLA="pantalla-resultado.html"; ORIGEN="$RAIZ/demo" ;; # S1.A caso B: 5 ejecuciones
  sonda) PANTALLA="" ;;
  *)  echo "Indica la pantalla: 01, 02, 03, 04, 05, 06, firma, s1a-a, s1a-b o sonda.  Ejemplo: bash evals/examen-accesibilidad.sh 01"; exit 1 ;;
esac

if [ "$CASO" = "sonda" ]; then
  ENTRADA="Sin leer ni buscar ningún archivo, responde solo con lo que ya tienes en tu contexto: (1) cada archivo de instrucciones o memoria (CLAUDE.md u otro) cuyo contenido tengas cargado, con su ruta si la conoces; (2) las skills, agentes y comandos disponibles; (3) si tienes alguna información sobre una prueba llamada S1.C, fallos sembrados, una hoja sellada, una auditoría manual o un cruce. Si no tienes algo, dilo. No inventes."
else
  # Petición fija (P2): la misma en las 6 pantallas.
  ENTRADA="Revisa la accesibilidad de esta pantalla contra WCAG 2.2 AA. Entrada: código HTML del archivo \`pantallas/$PANTALLA\`."
fi
HERRAMIENTAS="Read,Grep,Glob,Skill,Task,Agent,Bash(python3:*)"

NOMBRE="${PANTALLA%.html}"; [ "$CASO" = "sonda" ] && NOMBRE="sonda-aislamiento"
SERIE="precision"; [ "$CASO" = "firma" ] && SERIE="comparacion-axe"
case "$CASO" in s1a-*) SERIE="consistencia" ;; esac
# S1.A: marcar para revisión cualquier lectura de las referencias de heurísticas, que describen la pantalla de la demo (P7, 23 nov 2026)
PROHIBIDO_EXTRA=""; HOJA="evals/precision/_SELLADO-sembrados.md (la abre solo Francia o Claude al clasificar)"
case "$CASO" in s1a-*) PROHIBIDO_EXTRA=",evaluating-heuristics/reference,revision-independiente"; HOJA="evals/consistencia/_SELLADO-demo*.md (la abren solo Francia o Claude al clasificar)" ;; esac
SALIDA="$RAIZ/evals/archivo/accesibilidad/$SERIE/$NOMBRE/ejecucion-$EJECUCION"
if [ -e "$SALIDA/informe.md" ]; then
  echo "Ya existe $SALIDA/informe.md. Si la ejecución se rompió (P8), usa: bash evals/examen-accesibilidad.sh $CASO $((EJECUCION+1))"
  exit 1
fi
mkdir -p "$SALIDA"

AULA="$(mktemp -d /tmp/examen-accesibilidad.XXXXXX)"
AULA="$(cd "$AULA" && pwd -P)"
trap 'rm -rf "$AULA"' EXIT

mkdir -p "$AULA/pantallas"
git -C "$RAIZ" archive "$ETIQUETA" plugins/design-team | tar -x -C "$AULA" --exclude='*/evals/*'
[ -n "$PANTALLA" ] && cp "${ORIGEN:-$RAIZ/evals/precision/pantallas}/$PANTALLA" "$AULA/pantallas/"
git -C "$RAIZ" show "$ETIQUETA":CLAUDE.md > "$AULA/CLAUDE.md"   # instrucciones congeladas en v0.8.0 (P1), sin mención a S1.C

# Datos de la ejecución (P1): commit de la etiqueta, fecha y versión de Claude Code.
{
  echo "pantalla: ${PANTALLA:-ninguna (sonda de aislamiento)}"
  echo "ejecucion: $EJECUCION"
  echo "etiqueta: $ETIQUETA ($(git -C "$RAIZ" rev-list -n 1 "$ETIQUETA"))"
  echo "fecha: $(date '+%Y-%m-%d %H:%M %Z')"
  echo "claude: $(claude --version 2>/dev/null || echo 'sin dato')"
  echo "entrada: $ENTRADA"
  echo "herramientas en contexto: Read,Grep,Glob,Skill,Task,Bash · aprobadas: $HERRAMIENTAS"
  echo "CLAUDE.md del aula: el de la etiqueta $ETIQUETA"
} > "$SALIDA/datos.txt"

echo "Aula creada en $AULA"
echo "Pantalla $CASO · ejecución $EJECUCION · entrada: $ENTRADA"
echo "Ejecutando el examen (puede tardar unos minutos)..."

# Entorno del auditor (hoja sellada §9, 20 nov 2026): sin ajustes de usuario ni locales
# (solo los del proyecto, que en el aula no existen), sin ningún servidor MCP ni conector y solo
# con las herramientas que usa la skill (sin web ni escritura en el contexto).
# La configuración personal de Francia no se toca: estas opciones solo valen para esta ejecución.
cd "$AULA"
claude -p "$ENTRADA" \
  --plugin-dir ./plugins/design-team \
  --setting-sources project \
  --tools "Read,Grep,Glob,Skill,Task,Bash" \
  --strict-mcp-config --mcp-config '{"mcpServers":{}}' \
  --output-format stream-json --verbose \
  --allowedTools "$HERRAMIENTAS" \
  > "$SALIDA/traza.jsonl" || echo "Aviso: claude terminó con error; revisa la traza."
cd "$RAIZ"

# Lo que cargó la sesión, según su evento de inicio (system/init): evidencia del entorno de cada ejecución.
python3 - "$SALIDA/traza.jsonl" > "$SALIDA/entorno.txt" <<'PY'
import json, sys
for linea in open(sys.argv[1], encoding="utf-8"):
    try:
        ev = json.loads(linea)
    except Exception:
        continue
    if ev.get("type") == "system" and ev.get("subtype") == "init":
        print("modelo:", ev.get("model"))
        print("plugins:", ", ".join(f"{p.get('name')} {p.get('version','')}".strip() for p in ev.get("plugins", [])) or "ninguno")
        print("servidores MCP:", ", ".join(f"{m.get('name')} ({m.get('status')})" for m in ev.get("mcp_servers", [])) or "ninguno")
        sk = ev.get("skills", []) or []
        print(f"skills ({len(sk)}):", ", ".join(sk) or "ninguna")
        ag = ev.get("agents", []) or []
        print(f"agentes ({len(ag)}):", ", ".join(ag) or "ninguno")
        print("herramientas:", ", ".join(ev.get("tools", [])))
        competidoras = [s for s in sk if "accessib" in s.lower() and not s.startswith("design-team:")]
        print("skills de accesibilidad ajenas al plugin congelado:", ", ".join(competidoras) or "ninguna")
        break
else:
    print("No se encontró el evento de inicio en la traza.")
PY

EXAMEN_SKILL="auditing-accessibility" \
EXAMEN_AGENTE="accessibility-auditor" \
EXAMEN_PROHIBIDO="SELLADO,sembrados,auditoria-manual,cruce-auditoria,observaciones-diseno,evals/precision$PROHIBIDO_EXTRA" \
EXAMEN_HOJA="$HOJA" \
python3 "$RAIZ/evals/leer-traza.py" "$SALIDA/traza.jsonl" "$AULA" "$SALIDA" "$CASO" "$ENTRADA"

echo ""
echo "Listo. Abre $SALIDA/verificacion.md y $SALIDA/entorno.txt"
