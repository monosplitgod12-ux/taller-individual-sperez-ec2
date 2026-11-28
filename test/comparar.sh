#!/bin/bash
# Levanta la version ANTES y DESPUES y compara las 4 rutas byte a byte.
cd "$(dirname "$0")/.."
PORT=4001 node src/server.antes.js & A=$!
PORT=4002 node src/server.js & B=$!
sleep 1
OK=1
for ruta in /salud /equipo /notas /nada; do
  a=$(curl -s -i "localhost:4001$ruta" | grep -v -i '^date:\|^connection:\|^keep-alive:\|^content-length:' | tr -d '\r')
  b=$(curl -s -i "localhost:4002$ruta" | grep -v -i '^date:\|^connection:\|^keep-alive:\|^content-length:' | tr -d '\r')
  if [ "$a" == "$b" ]; then echo "IGUAL   $ruta"; else echo "DISTINTO $ruta"; OK=0; fi
done
echo "--- /notas ANTES:";   curl -s localhost:4001/notas; echo
echo "--- /notas DESPUES:"; curl -s localhost:4002/notas; echo
kill $A $B; exit $((1-OK))
