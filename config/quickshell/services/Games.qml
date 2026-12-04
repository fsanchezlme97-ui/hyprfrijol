pragma Singleton
// Estado de los widgets de juegos, calculadora y temporizador (modules/widgets/WSudoku, WPuzzle, WMaze, W2048, WMemory,
// WCalc, WTimer):
// aquí sobreviven a que la tarjeta se cierre y son las mismas en el escritorio y en Super + G.
// shortcut: no se guardan en disco; al reiniciar el shell se empieza de nuevo.
import QtQuick
import Quickshell
import "../modules/widgets/games.js" as G

Singleton {
    id: root
    // sudoku: casillas (0 = vacía), las fijas de salida y la elegida
    property var cells: []
    property var given: []
    property int picked: -1
    function newSudoku(): void { const s = G.sudoku(36); given = s.map(v => v !== 0); picked = -1; cells = s; }
    function put(v: int): void {
        if (picked < 0 || given[picked]) return;
        const c = cells.slice(); c[picked] = v; cells = c;
    }
    // rompecabezas 4 × 4
    property var tiles: []
    property int moves: 0
    function newPuzzle(): void { moves = 0; tiles = G.puzzle(4); }
    function slide(i: int): void {
        if (G.isOrdered(tiles)) return;
        const t = G.slide(tiles, i, 4);
        if (t !== tiles) { moves++; tiles = t; }
    }
    // laberinto 15 × 11: sales arriba a la izquierda y llegas abajo a la derecha
    property var walls: []
    property int at: 0
    function newMaze(): void { at = 0; walls = G.maze(15, 11); }
    function move(bit: int): void { if (at !== walls.length - 1) at = G.step(walls, 15, at, bit); }
    function go(i: int): void { if (at !== walls.length - 1) at = G.walk(walls, 15, at, i); }
    // 2048
    property var board: []
    property int score: 0
    property int best: 0
    function new2048(): void { score = 0; board = G.start2048(); }
    function push(dir: string): void {
        const r = G.shift(board, dir);
        if (!r.moved) return;
        score += r.points; best = Math.max(best, score); board = G.spawn(r.board);
    }
    // memoria: las dos que no casan se ven un momento
    property var memo: ({ cards: [], open: [], found: [], tries: 0 })
    function newMemo(): void { hide.stop(); memo = { cards: G.deck(8), open: [], found: [], tries: 0 }; }
    function flip(i: int): void {
        memo = G.flip(memo, i);
        if (memo.open.length === 2) hide.restart();
    }
    Timer { id: hide; interval: 800; onTriggered: root.memo = Object.assign({}, root.memo, { open: [] }) }
    // temporizador y cronómetro: siguen aunque la tarjeta no esté a la vista (segundos)
    property int total: 300
    property int left: 300
    property bool counting: false
    property int watch: 0
    property bool watching: false
    function setTimer(s: int): void { counting = false; total = s; left = s; }
    Timer {
        running: root.counting
        interval: 1000; repeat: true
        onTriggered: {
            if (--root.left > 0) return;
            root.counting = false; root.left = root.total;
            Alarms.chime();
            Quickshell.execDetached(["notify-send", "-a", "Temporizador", "-u", "critical", "-i", "alarm-clock", "Tiempo cumplido"]);
        }
    }
    Timer { running: root.watching; interval: 1000; repeat: true; onTriggered: root.watch++ }
    // calculadora
    property var sum: G.calcStart()
    function press(k: string): void { sum = G.calc(sum, k); }
}
