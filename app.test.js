const test = require('node:test');
const assert = require('node:assert/strict');
const add = require('./app.js');

test('addition', () => assert.equal(add(2, 3), 5));
