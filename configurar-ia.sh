#!/usr/bin/env bash
# Guarda la clave de la IA que da el profe. Se corre UNA sola vez:  ./configurar-ia.sh
echo ""
echo "  Configuración de la IA del curso"
echo "  --------------------------------"
read -r -p "  Pegá la clave que te pasó el profe y apretá Enter: " CLAVE
CLAVE="$(echo "$CLAVE" | tr -d '[:space:]')"
if [[ "$CLAVE" != sk-ant-* ]]; then
  echo ""
  echo "  ⚠ Esa clave no parece correcta (tiene que empezar con sk-ant-). Probá de nuevo."
  exit 1
fi
printf '%s' "$CLAVE" > ~/.clave-ia
chmod 600 ~/.clave-ia
echo ""
echo "  ✔ Listo. Ahora escribí:  claude   y apretá Enter para hablar con la IA."
echo ""
