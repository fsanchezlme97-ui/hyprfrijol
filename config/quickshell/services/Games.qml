pragma Singleton
// Partidas de los widgets de juegos y la cuenta de la calculadora (modules/widgets/WSudoku, WPuzzle, WMaze, WCalc):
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
    // calculadora
    property var sum: G.calcStart()
    function press(k: string): void { sum = G.calc(sum, k); }
}
