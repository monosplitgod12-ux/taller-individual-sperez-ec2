# Taller EC2 - API refactorizada
- `src/server.antes.js` original · `src/server.js` refactorizada
- `test/comparar.sh` compara antes/después · `test/logica.test.js` pruebas unitarias
- `infra/user-data.sh` user data para EC2 (Amazon Linux 2023, puerto 80)

Rutas: /salud, /equipo, /notas → {"promedio":3.625,"aprobado":true}, cualquier otra → 404
