#!/usr/bin/env bash
# Verifica las reglas de capas de la skill flutter-riverpod-architecture
# (.claude/skills/). Sale con código 1 si alguna se rompe. Corre desde
# cualquier carpeta.
#
#   1. Domain (lib/features/*/domain) es Dart puro: sin Flutter, Riverpod ni
#      SDKs de Firebase.
#   2. Data (lib/features/*/data) no usa Flutter, Riverpod ni kIsWeb.
#   3. Application (lib/features/*/application) no importa widgets de Flutter.
#   4. Presentation (lib/features/*/presentation) no importa repositorios de
#      la capa data ni SDKs de Firebase: habla con los providers.
set -u
cd "$(dirname "$0")/.."

fallos=0

revisar() {
  local titulo="$1" patron="$2"
  shift 2
  local encontrados
  encontrados=$(grep -rnE "$patron" "$@" --include='*.dart' 2>/dev/null || true)
  if [ -n "$encontrados" ]; then
    echo "✗ $titulo"
    echo "$encontrados" | sed 's/^/    /'
    fallos=1
  else
    echo "✓ $titulo"
  fi
}

shopt -s nullglob
domain=(lib/features/*/domain)
data=(lib/features/*/data)
application=(lib/features/*/application)
presentation=(lib/features/*/presentation)

revisar "Domain sin Flutter / Riverpod / Firebase" \
  "package:(flutter|flutter_riverpod|riverpod_annotation|cloud_firestore|firebase_[a-z_]+)/" \
  "${domain[@]}"

revisar "Data sin Flutter / Riverpod / kIsWeb" \
  "package:(flutter|flutter_riverpod|riverpod_annotation)/|kIsWeb" \
  "${data[@]}"

revisar "Application sin widgets de Flutter" \
  "package:flutter/(material|widgets|cupertino|scheduler)\.dart" \
  "${application[@]}"

revisar "Presentation sin repositorios de data ni Firebase" \
  "features/[a-z_]+/data/|package:(cloud_firestore|firebase_auth|firebase_core|firebase_database)/" \
  "${presentation[@]}"

if [ "$fallos" -ne 0 ]; then
  echo
  echo "Hay reglas de arquitectura rotas (ver arriba)."
  exit 1
fi
echo
echo "Arquitectura OK."
