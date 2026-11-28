#!/usr/bin/env bash
# Revisión independiente con Codex CLI (F1-ADR-008, punto 4).
# Uso, desde la Terminal normal y en la raíz del repositorio:
#   bash evals/revision-independiente/revision-codex.sh <caso> <pasada>
#   ejemplo: bash evals/revision-independiente/revision-codex.sh caso-a 1
# Aula: carpeta temporal fuera del repositorio con solo la pantalla (y, en la pasada 2, la hoja para revisión).
# No modifica la configuración de Codex de Francia: solo la ignora en esta ejecución.
set -euo pipefail

CASO="${1:?Falta el caso (caso-a o caso-b)}"
PASADA="${2:?Falta la pasada (1 o 2)}"
RAIZ="$(cd "$(dirname "$0")/../.." && pwd)"
DIR="$RAIZ/evals/revision-independiente"

case "$CASO" in
  caso-a) PANTALLA="$RAIZ/demo/pantalla-firma.html" ;;
  caso-b) PANTALLA="$RAIZ/demo/pantalla-resultado.html" ;;
  *) echo "Caso desconocido: $CASO"; exit 1 ;;
esac
PROMPT="$DIR/prompt-pasada-$PASADA.md"
[ -f "$PROMPT" ] || { echo "No existe $PROMPT"; exit 1; }

SALIDA="$DIR/$CASO/pasada-$PASADA"
[ -e "$SALIDA" ] && { echo "Ya existe $SALIDA. La evidencia no se sobrescribe."; exit 1; }
mkdir -p "$SALIDA"

AULA="$(mktemp -d "${TMPDIR:-/tmp}/revision-codex.XXXXXX")"
cp "$PANTALLA" "$AULA/pantalla.html"
if [ "$PASADA" = "2" ]; then
  HOJA="$DIR/$CASO/hoja-para-revision.md"
  [ -f "$HOJA" ] || { echo "Falta $HOJA (la prepara Claude antes de la pasada 2)"; exit 1; }
  cp "$HOJA" "$AULA/hoja.md"
fi

# Datos de la ejecución (sin rutas personales: solo nombres relativos)
{
  echo "caso: $CASO"
  echo "pasada: $PASADA"
  echo "fecha: $(date '+%Y-%m-%d %H:%M %Z')"
  echo "codex: $(codex --version)"
  echo "pantalla: $(basename "$PANTALLA") · sha256 $(shasum -a 256 "$PANTALLA" | cut -d' ' -f1)"
  echo "prompt: $(basename "$PROMPT") · sha256 $(shasum -a 256 "$PROMPT" | cut -d' ' -f1)"
  echo "aula: carpeta temporal con $(ls "$AULA" | tr '\n' ' ')"
  echo "opciones: exec --ignore-user-config --ignore-rules --ephemeral --skip-git-repo-check --sandbox read-only --cd <aula> --json"
  if [ -f "$HOME/.codex/AGENTS.md" ]; then echo "AGENTS.md global: existe (revisar si se cargó)"; else echo "AGENTS.md global: no existe"; fi
} > "$SALIDA/datos.txt"

codex exec \
  --ignore-user-config --ignore-rules --ephemeral --skip-git-repo-check \
  --sandbox read-only --cd "$AULA" --json \
  -o "$SALIDA/respuesta.md" - < "$PROMPT" > "$SALIDA/eventos.jsonl"

cp "$PROMPT" "$SALIDA/prompt.md"
echo "Hecho. Evidencia en evals/revision-independiente/$CASO/pasada-$PASADA/"
echo "Aula temporal (no se borra sola): $AULA"
