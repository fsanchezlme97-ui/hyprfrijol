.pragma library
// Lógica de los widgets de juegos y de la calculadora, sin nada de Qt: la prueba dev/test_games.js con node.

// (el motor de Qt no tiene flatMap: nada de comodidades recientes aquí)
function range(n) { const a = []; for (let i = 0; i < n; i++) a.push(i); return a; }
function shuffle(a) {
    for (let i = a.length - 1; i > 0; i--) {
        const j = Math.floor(Math.random() * (i + 1));
        const t = a[i]; a[i] = a[j]; a[j] = t;
    }
    return a;
}

// ---------- sudoku: 81 números, 0 = vacío ----------
function fits(g, i, v) {
    const r = Math.floor(i / 9), c = i % 9;
    for (let k = 0; k < 9; k++) {
        const box = (Math.floor(r / 3) * 3 + Math.floor(k / 3)) * 9 + Math.floor(c / 3) * 3 + k % 3;
        for (const j of [r * 9 + k, k * 9 + c, box])
            if (j !== i && g[j] === v) return false;
    }
    return true;
}
// Cuántas soluciones tiene (para en «limit»); rellena primero la casilla con menos candidatos
function solutions(g, limit) {
    let best = -1, options = null;
    for (let i = 0; i < 81; i++) {
        if (g[i]) continue;
        const o = [];
        for (let v = 1; v <= 9; v++) if (fits(g, i, v)) o.push(v);
        if (!options || o.length < options.length) { best = i; options = o; }
        if (o.length < 2) break;
    }
    if (best < 0) return 1;
    let n = 0;
    for (const v of options) {
        g[best] = v;
        n += solutions(g, limit - n);
        g[best] = 0;
        if (n >= limit) break;
    }
    return n;
}
function sudoku(clues) {
    const three = () => shuffle([0, 1, 2]);
    const lines = () => { const out = []; for (const b of three()) for (const l of three()) out.push(b * 3 + l); return out; };
    const rows = lines(), cols = lines(), digits = shuffle([1, 2, 3, 4, 5, 6, 7, 8, 9]);
    const g = [];
    for (const r of rows) for (const c of cols) g.push(digits[(r * 3 + Math.floor(r / 3) + c) % 9]);
    let left = 81;
    for (const i of shuffle(range(81))) {
        if (left <= clues) break;
        const v = g[i];
        g[i] = 0;
        if (solutions(g, 2) === 1) left--; else g[i] = v;      // la solución sigue siendo única
    }
    return g;
}
function clash(g, i) { return g[i] !== 0 && !fits(g, i, g[i]); }
function sudokuDone(g) { return g.length === 81 && g.every((v, i) => v !== 0 && fits(g, i, v)); }

// ---------- rompecabezas deslizante n × n: 0 = hueco ----------
function neighbours(i, n) {
    const r = Math.floor(i / n), c = i % n, out = [];
    if (r > 0) out.push(i - n);
    if (r < n - 1) out.push(i + n);
    if (c > 0) out.push(i - 1);
    if (c < n - 1) out.push(i + 1);
    return out;
}
// Mueve la ficha i al hueco si está al lado; si no, devuelve el mismo tablero
function slide(t, i, n) {
    const h = t.indexOf(0);
    if (!neighbours(h, n).includes(i)) return t;
    const out = t.slice();
    out[h] = t[i]; out[i] = 0;
    return out;
}
function solvedTiles(n) { return range(n * n).map(i => (i + 1) % (n * n)); }
function isOrdered(t) { return t.every((v, i) => v === (i + 1) % t.length); }
// Revuelto a base de jugadas, así siempre tiene solución
function puzzle(n) {
    let t = solvedTiles(n), last = -1;
    do {
        for (let k = 0; k < 40 * n; k++) {
            const h = t.indexOf(0), o = neighbours(h, n).filter(i => i !== last);
            last = h;
            t = slide(t, o[Math.floor(Math.random() * o.length)], n);
        }
    } while (isOrdered(t));
    return t;
}

// ---------- laberinto w × h: por casilla, los pasos abiertos (1 arriba · 2 derecha · 4 abajo · 8 izquierda) ----------
const DIRS = [{ bit: 1, dx: 0, dy: -1, back: 4 }, { bit: 2, dx: 1, dy: 0, back: 8 },
              { bit: 4, dx: 0, dy: 1, back: 1 }, { bit: 8, dx: -1, dy: 0, back: 2 }];
function maze(w, h) {
    const m = new Array(w * h).fill(0), seen = new Array(w * h).fill(false), stack = [0];
    seen[0] = true;
    while (stack.length) {
        const i = stack[stack.length - 1], x = i % w, y = Math.floor(i / w);
        const free = DIRS.filter(d => x + d.dx >= 0 && x + d.dx < w && y + d.dy >= 0 && y + d.dy < h && !seen[i + d.dx + d.dy * w]);
        if (!free.length) { stack.pop(); continue; }
        const d = free[Math.floor(Math.random() * free.length)], j = i + d.dx + d.dy * w;
        m[i] |= d.bit; m[j] |= d.back; seen[j] = true; stack.push(j);
    }
    return m;
}
function step(m, w, i, bit) {
    const d = DIRS.find(x => x.bit === bit);
    return (m[i] & bit) ? i + d.dx + d.dy * w : i;
}
// Clic en una casilla: se va si está en línea recta y sin paredes por medio
function walk(m, w, from, to) {
    const sameRow = Math.floor(from / w) === Math.floor(to / w), sameCol = from % w === to % w;
    if (from === to || (!sameRow && !sameCol)) return from;
    const bit = sameRow ? (to > from ? 2 : 8) : (to > from ? 4 : 1);
    let i = from;
    while (i !== to) {
        const next = step(m, w, i, bit);
        if (next === i) return from;
        i = next;
    }
    return to;
}

// ---------- 2048: 16 casillas (0 = vacía); dir: "izq" · "der" · "arriba" · "abajo" ----------
// Junta una fila hacia su principio: cada ficha se une como mucho una vez por jugada
function merge(line) {
    const v = line.filter(x => x), out = [];
    let points = 0;
    for (let i = 0; i < v.length; i++) {
        if (v[i] === v[i + 1]) { out.push(v[i] * 2); points += v[i] * 2; i++; }
        else out.push(v[i]);
    }
    while (out.length < 4) out.push(0);
    return { line: out, points: points };
}
function lineOf(dir, n) {
    const idx = range(4).map(k => dir === "izq" || dir === "der" ? n * 4 + k : k * 4 + n);
    return dir === "der" || dir === "abajo" ? idx.reverse() : idx;
}
function shift(board, dir) {
    const out = board.slice();
    let points = 0;
    for (let n = 0; n < 4; n++) {
        const idx = lineOf(dir, n), m = merge(idx.map(i => board[i]));
        points += m.points;
        idx.forEach((i, k) => out[i] = m.line[k]);
    }
    return { board: out, points: points, moved: out.some((v, i) => v !== board[i]) };
}
function spawn(board) {
    const free = range(16).filter(i => !board[i]), out = board.slice();
    if (free.length) out[free[Math.floor(Math.random() * free.length)]] = Math.random() < 0.9 ? 2 : 4;
    return out;
}
function start2048() { return spawn(spawn(range(16).map(() => 0))); }
function stuck(board) { return board.length === 16 && ["izq", "der", "arriba", "abajo"].every(d => !shift(board, d).moved); }

// ---------- memoria: 8 parejas ----------
function deck(pairs) { return shuffle(range(pairs).concat(range(pairs))); }
// Pulsar la carta i. s = { cards, open: [índices boca arriba sin pareja], found: [índices], tries }
function flip(s, i) {
    if (s.found.includes(i) || s.open.includes(i) || s.open.length > 1) return s;
    const open = s.open.concat([i]);
    if (open.length < 2) return Object.assign({}, s, { open: open });
    const same = s.cards[open[0]] === s.cards[open[1]];
    return Object.assign({}, s, { open: same ? [] : open, found: same ? s.found.concat(open) : s.found, tries: s.tries + 1 });
}

// ---------- calculadora (como la de mano: opera en el orden en que se pulsa) ----------
function calcStart() { return { shown: "0", acc: null, op: "", fresh: true }; }
function calcRun(a, op, b) { return op === "+" ? a + b : op === "−" ? a - b : op === "×" ? a * b : b === 0 ? NaN : a / b; }
function calcFormat(v) { return Number.isFinite(v) ? String(Number(v.toPrecision(12))) : "Error"; }
function calc(s, key) {
    if (key === "C" || (s.shown === "Error" && !/^[0-9.]$/.test(key))) return calcStart();
    const out = Object.assign({}, s);
    if (/^[0-9]$/.test(key)) {
        out.shown = s.fresh || s.shown === "0" ? key : s.shown.length < 15 ? s.shown + key : s.shown;
        out.fresh = false;
    } else if (key === ".") {
        if (s.fresh) { out.shown = "0."; out.fresh = false; }
        else if (!s.shown.includes(".")) out.shown = s.shown + ".";
    } else if (key === "⌫") {
        if (!s.fresh) out.shown = s.shown.slice(0, -1).replace(/^-?$/, "0");
    } else if (key === "±") {
        out.shown = calcFormat(-Number(s.shown));
    } else if (key === "%") {
        out.shown = calcFormat(s.acc !== null && (s.op === "+" || s.op === "−") ? s.acc * Number(s.shown) / 100 : Number(s.shown) / 100);
        out.fresh = false;
    } else {                                        // + − × ÷ =
        const pending = s.op && !(s.fresh && key !== "=");
        const v = pending ? calcRun(s.acc, s.op, Number(s.shown)) : Number(s.shown);
        out.shown = calcFormat(v);
        out.acc = key === "=" || !Number.isFinite(v) ? null : v;
        out.op = key === "=" || !Number.isFinite(v) ? "" : key;
        out.fresh = true;
    }
    return out;
}
