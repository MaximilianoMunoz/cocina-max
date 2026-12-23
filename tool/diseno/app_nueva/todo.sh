cd /private/tmp/claude-501/s/710941353064/scratchpad/app
node p_inicio.mjs && node p_viaje.mjs && node p_negocio.mjs && node p_gente.mjs || exit 1
[ -f p_estilo.mjs ] && { node p_estilo.mjs || exit 1; }
for n in "$@"; do bash foto.sh project/$n.dc.html out/$n.png ${AN:-844} ${AL:-390} 2 4000 & done; wait
