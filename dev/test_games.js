#!/usr/bin/env node
// Pruebas de config/quickshell/modules/widgets/games.js (lo corre dev/lint.sh)
const fs = require("fs"), path = require("path"), assert = require("assert"), vm = require("vm");
const src = fs.readFileSync(path.join(__dirname, "../config/quickshell/modules/widgets/games.js"), "utf8").replace(".pragma library", "");
const G = { Math, Number, Object, String };
vm.runInNewContext("delete Array.prototype.flatMap; delete Array.prototype.flat;" + src, G);   // como Qt; las funciones quedan en G

for (let n = 0; n < 5; n++) {
    const s = G.sudoku(36);
    assert(s.length === 81 && s.filter(v => v).length >= 36 && s.filter(v => v).length < 60);
    assert.strictEqual(G.solutions(s.slice(), 2), 1, "el sudoku debe tener una sola solución");
    assert(s.every((v, i) => !G.clash(s, i)) && !G.sudokuDone(s));

    // paridad: con ancho par, inversiones + fila del hueco (desde abajo) es impar si tiene solución
    const t = G.puzzle(4), a = t.filter(v => v);
    const inv = a.reduce((c, v, i) => c + a.slice(i + 1).filter(u => u < v).length, 0);
    assert(!G.isOrdered(t) && (inv + 4 - Math.floor(t.indexOf(0) / 4)) % 2 === 1);

    // laberinto perfecto: todo alcanzable y exactamente casillas - 1 pasos
    const w = 15, h = 11, m = G.maze(w, h), seen = new Set([0]), todo = [0];
    while (todo.length) {
        const i = todo.pop();
        for (const bit of [1, 2, 4, 8]) { const j = G.step(m, w, i, bit); if (!seen.has(j)) { seen.add(j); todo.push(j); } }
    }
    assert.strictEqual(seen.size, w * h);
    assert.strictEqual(m.reduce((c, v) => c + [1, 2, 4, 8].filter(b => v & b).length, 0), 2 * (w * h - 1));
}
assert(G.isOrdered(G.solvedTiles(4)));
assert.strictEqual(G.slide(G.solvedTiles(4), 0, 4).join(), G.solvedTiles(4).join(), "una ficha lejos del hueco no se mueve");
assert.strictEqual(G.slide(G.solvedTiles(4), 14, 4)[15], 15);
assert.strictEqual(G.walk([2, 10, 8], 3, 0, 2), 2);
assert.strictEqual(G.walk([0, 10, 8], 3, 0, 2), 0, "con pared no se pasa");

// 2048
assert.strictEqual(G.merge([2, 2, 2, 2]).line.join(), "4,4,0,0");
assert.strictEqual(G.merge([4, 4, 8, 0]).line.join(), "8,8,0,0", "una ficha recién unida no vuelve a unirse");
assert.strictEqual(G.merge([2, 0, 0, 2]).points, 4);
const b = [2, 0, 0, 2,  0, 0, 0, 0,  0, 0, 0, 0,  2, 0, 0, 0];
assert.strictEqual(G.shift(b, "der").board.slice(0, 4).join(), "0,0,0,4");
assert.strictEqual(G.shift(b, "abajo").board[12], 4);
assert(!G.shift(G.shift(b, "izq").board, "izq").moved);
assert(G.stuck([2, 4, 2, 4,  4, 2, 4, 2,  2, 4, 2, 4,  4, 2, 4, 2]) && !G.stuck(G.start2048()));
// memoria
let m = { cards: [0, 1, 0, 1], open: [], found: [], tries: 0 };
m = G.flip(G.flip(m, 0), 2);
assert(m.found.join() === "0,2" && m.open.length === 0 && m.tries === 1);
m = G.flip(G.flip(G.flip(m, 1), 1), 0);            // repetir o pulsar una ya hallada no cuenta
assert(m.open.join() === "1" && m.tries === 1);
assert.strictEqual(G.deck(8).slice().sort((x, y) => x - y).join(), "0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7");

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
