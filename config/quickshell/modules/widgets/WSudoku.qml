// Widget «Sudoku»: clic en una casilla y luego en un número. En rojo, lo que choca en su fila, columna o caja.
// Partida: services/Games.qml; lógica: games.js.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"
import "games.js" as G

WCard {
    id: w
    spacing: 8
    title: done ? "¡Sudoku resuelto!" : "Sudoku"
    icon: "tiles"
    actions: IconBtn { icon: "restart"; tooltip: "Nueva partida"; onClicked: Games.newSudoku() }
    readonly property bool done: G.sudokuDone(Games.cells)
    readonly property int chosen: Games.picked >= 0 ? Games.cells[Games.picked] ?? 0 : 0
    Component.onCompleted: if (!Games.cells.length) Games.newSudoku()
    Item {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: 300; Layout.preferredHeight: 300
        Repeater {
            model: 81
            delegate: Rectangle {
                required property int index
                readonly property int row: Math.floor(index / 9)
                readonly property int col: index % 9
                readonly property int value: Games.cells[index] ?? 0
                readonly property bool shade: (Math.floor(row / 3) + Math.floor(col / 3)) % 2 === 0
                x: col * 33 + Math.floor(col / 3) * 2
                y: row * 33 + Math.floor(row / 3) * 2
                width: 32; height: 32
                radius: Math.min(4, Theme.panelRadius)
                color: Games.picked === index ? Qt.alpha(Theme.p, 0.4)
                     : value && value === w.chosen ? Qt.alpha(Theme.p, 0.2) : Qt.alpha(Theme.t, shade ? 0.11 : 0.04)
                Txt {
                    anchors.centerIn: parent
                    text: parent.value || ""
                    size: 15; tabular: true
                    weight: Games.given[parent.index] ? Font.Bold : Font.Normal
                    color: G.clash(Games.cells, parent.index) ? Theme.danger : Games.given[parent.index] ? Theme.t : Theme.p
                }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: Games.picked = parent.index }
            }
        }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 2
        Repeater {
            model: [1, 2, 3, 4, 5, 6, 7, 8, 9, 0]
            delegate: WBtn {
                required property int modelData
                Layout.preferredWidth: 1
                h: 30
                soft: modelData !== 0
                text: modelData ? String(modelData) : ""
                icon: modelData ? "" : "x"
                onClicked: Games.put(modelData)
            }
        }
    }
}
