#!/bin/bash
# User data para Amazon Linux 2023 - despliega la API refactorizada
dnf install -y nodejs
mkdir -p /opt/api
cat > /opt/api/server.js <<'FIN'
// VERSION REFACTORIZADA - mismo comportamiento, mejor organizada.
const http = require('http');

// ---------- constantes (antes: numeros sueltos) ----------
const PUERTO = process.env.PORT || 80;
const NOTA_MINIMA = 3.0;
const NOMBRE_EQUIPO = 'Equipo NN';
const CODIGO_OK = 200;
const CODIGO_NO_ENCONTRADO = 404;

// ---------- datos: de donde salen las notas ----------
const notasEstudiante = [4.5, 3.5, 2.5, 4.0];

// ---------- logica: sin HTTP, se prueba sola ----------
function calcularPromedio(notas) {
  return notas.reduce((suma, nota) => suma + nota, 0) / notas.length;
}

function estaAprobado(promedio) {
  return promedio >= NOTA_MINIMA;
}

// ---------- presentacion: una sola forma de responder (DRY) ----------
function responder(res, codigo, datos) {
  res.writeHead(codigo, { 'Content-Type': 'application/json' });
  res.end(JSON.stringify(datos));
}

// ---------- handlers: una responsabilidad cada uno ----------
function manejarSalud(req, res) {
  responder(res, CODIGO_OK, { estado: 'ok' });
}

function manejarEquipo(req, res) {
  responder(res, CODIGO_OK, { equipo: NOMBRE_EQUIPO });
}

function manejarNotas(req, res) {
  const promedio = calcularPromedio(notasEstudiante);
  responder(res, CODIGO_OK, { promedio, aprobado: estaAprobado(promedio) });
}

function manejarNoEncontrado(req, res) {
  responder(res, CODIGO_NO_ENCONTRADO, { error: 'Ruta no encontrada' });
}

const rutas = {
  '/salud': manejarSalud,
  '/equipo': manejarEquipo,
  '/notas': manejarNotas,
};

const servidor = http.createServer((req, res) => {
  const manejador = rutas[req.url] || manejarNoEncontrado;
  manejador(req, res);
});

if (require.main === module) {
  servidor.listen(PUERTO);
}

module.exports = { calcularPromedio, estaAprobado, servidor, NOTA_MINIMA };
FIN
cat > /etc/systemd/system/api.service <<'UNIT'
[Unit]
Description=API Taller EC2
After=network.target

[Service]
ExecStart=/usr/bin/node /opt/api/server.js
Environment=PORT=80
Restart=always
User=root

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable --now api
