.pragma library
// Lógica de la calculadora, sin nada de Qt: la prueba dev/test_calc.js con node.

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
