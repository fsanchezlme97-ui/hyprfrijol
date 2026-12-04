#!/usr/bin/env node
// Pruebas de config/quickshell/modules/widgets/calc.js (lo corre dev/lint.sh)
const fs = require("fs"), path = require("path"), assert = require("assert"), vm = require("vm");
const src = fs.readFileSync(path.join(__dirname, "../config/quickshell/modules/widgets/calc.js"), "utf8").replace(".pragma library", "");
const G = { Math, Number, Object, String };
vm.runInNewContext("delete Array.prototype.flatMap; delete Array.prototype.flat;" + src, G);   // como Qt; las funciones quedan en G

const run = keys => keys.split(" ").reduce(G.calc, G.calcStart()).shown;
assert.strictEqual(run("1 2 + 3 ="), "15");
assert.strictEqual(run("2 + 3 × 4 ="), "20");
assert.strictEqual(run("0 . 1 + 0 . 2 ="), "0.3");
assert.strictEqual(run("5 ÷ 0 ="), "Error");
assert.strictEqual(run("5 ÷ 0 = 7"), "7");
assert.strictEqual(run("5 0 + 1 0 % ="), "55");
assert.strictEqual(run("8 + − 3 ="), "5", "cambiar de operación no opera dos veces");
assert.strictEqual(run("1 2 3 ⌫ ±"), "-12");
console.log("ok");
