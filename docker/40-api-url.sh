#!/bin/sh
# JeansSync · Escribe assets/js/config.js con la URL del backend (variable de entorno API_URL).
# Si API_URL no está definida, se deja el config.js que viene en el repositorio.
set -e
ARCHIVO=/usr/share/nginx/html/assets/js/config.js
if [ -n "$API_URL" ]; then
  LIMPIA=$(printf '%s' "$API_URL" | sed "s/['\\\\]//g")
  printf "/* Generado al arrancar el contenedor a partir de API_URL */\nwindow.JEANSSYNC_API_URL = '%s';\n" "$LIMPIA" > "$ARCHIVO"
  echo "JeansSync: API_URL = $LIMPIA"
else
  echo "JeansSync: API_URL no definida, se usa assets/js/config.js del repositorio"
fi
