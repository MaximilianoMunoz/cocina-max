#!/bin/bash
# foto.sh archivo.html salida.png ancho alto [escala]
"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" --headless=new --disable-gpu --hide-scrollbars --allow-file-access-from-files --user-data-dir="$(mktemp -d)" --force-device-scale-factor=${5:-2} --window-size=$3,$4 --virtual-time-budget=${6:-1500} --screenshot="$2" "file://$(cd "$(dirname "$1")" && pwd)/$(basename "$1")" >/dev/null 2>&1
