const test = require('node:test');
const assert = require('node:assert');
const { calcularPromedio, estaAprobado } = require('../src/server');

test('promedio de [4.5,3.5,2.5,4.0] es 3.625', () => {
  assert.strictEqual(calcularPromedio([4.5, 3.5, 2.5, 4.0]), 3.625);
});
test('aprobado con 3.0 exacto', () => assert.strictEqual(estaAprobado(3.0), true));
test('reprobado con 2.99', () => assert.strictEqual(estaAprobado(2.99), false));
