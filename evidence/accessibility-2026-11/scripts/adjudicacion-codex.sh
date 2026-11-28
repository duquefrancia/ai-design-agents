#!/usr/bin/env bash
# Revisión independiente a ciegas de la corrección de la prueba de consistencia (S1.A) con Codex CLI.
# Uso, desde la Terminal normal y en la raíz del repositorio:
#   bash evals/revision-independiente/adjudicacion-codex.sh
# Aula: carpeta temporal fuera del repositorio con las dos hojas aprobadas, los 10 informes sin editar,
# las llamadas a herramientas (sin rutas personales) y los criterios. No recibe la corrección de Claude.
# No modifica la configuración de Codex de Francia: solo la ignora en esta ejecución.
set -euo pipefail

RAIZ="$(cd "$(dirname "$0")/../.." && pwd)"
DIR="$RAIZ/evals/revision-independiente/adjudicacion-S1A"
ARCH="$RAIZ/evals/archivo/accesibilidad/consistencia"
SALIDA="$DIR/pasada-1"
[ -e "$SALIDA" ] && { echo "Ya existe $SALIDA. La evidencia no se sobrescribe."; exit 1; }
mkdir -p "$SALIDA"

AULA="$(mktemp -d "${TMPDIR:-/tmp}/adjudicacion-codex.XXXXXX")"
mkdir -p "$AULA/informes"
cp "$RAIZ/evals/consistencia/_SELLADO-demo.md" "$AULA/hoja-caso-a.md"
cp "$RAIZ/evals/consistencia/_SELLADO-demo-caso-b.md" "$AULA/hoja-caso-b.md"
for n in 1 2 3 4 5; do
  cp "$ARCH/pantalla-firma/ejecucion-$n/informe.md" "$AULA/informes/A$n.md"
  cp "$ARCH/pantalla-resultado/ejecucion-$n/informe.md" "$AULA/informes/B$n.md"
done
cp "$DIR/acciones.md" "$DIR/criterios.md" "$AULA/"
if grep -rq "/Users/" "$AULA"; then echo "Hay rutas personales en el aula. Paro."; exit 1; fi

{
  echo "revisión: corrección de S1.A, pasada 1 (a ciegas)"
  echo "fecha: $(date '+%Y-%m-%d %H:%M %Z')"
  echo "codex: $(codex --version)"
  echo "prompt: sha256 $(shasum -a 256 "$DIR/prompt.md" | cut -d' ' -f1)"
  echo "aula: $(cd "$AULA" && find . -type f | sort | tr '\n' ' ')"
  echo "opciones: exec --ignore-user-config --ignore-rules --ephemeral --skip-git-repo-check --sandbox read-only --cd <aula> --json"
} > "$SALIDA/datos.txt"

codex exec \
  --ignore-user-config --ignore-rules --ephemeral --skip-git-repo-check \
  --sandbox read-only --cd "$AULA" --json \
  -o "$SALIDA/respuesta.md" - < "$DIR/prompt.md" > "$SALIDA/eventos.jsonl"

cp "$DIR/prompt.md" "$SALIDA/prompt.md"
echo "Hecho. Evidencia en evals/revision-independiente/adjudicacion-S1A/pasada-1/"
echo "Aula temporal (no se borra sola): $AULA"
