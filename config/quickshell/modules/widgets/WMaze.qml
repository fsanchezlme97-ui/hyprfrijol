// Widget «Laberinto»: llega al cuadro de abajo a la derecha. Clic en una casilla en línea recta (sin paredes por
// medio) o las flechas. Partida: services/Games.qml; lógica: games.js.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 8
    title: done ? "¡Llegaste!" : "Laberinto"
    icon: "gamepad"
    actions: IconBtn { icon: "restart"; tooltip: "Otro laberinto"; onClicked: Games.newMaze() }
    readonly property int cell: 20
    readonly property bool done: Games.walls.length > 0 && Games.at === Games.walls.length - 1
    Component.onCompleted: if (!Games.walls.length) Games.newMaze()
    Item {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: 15 * w.cell + 2; Layout.preferredHeight: 11 * w.cell + 2
        Rectangle { anchors.fill: parent; radius: Theme.panelRadius; color: Qt.alpha(Theme.t, 0.06) }
        Canvas {
            id: board
            anchors.fill: parent
            readonly property var walls: Games.walls
            readonly property color ink: Qt.alpha(Theme.t, 0.5)
            onWallsChanged: requestPaint()
            onInkChanged: requestPaint()
            onPaint: {
                const g = getContext("2d"), c = w.cell;
                g.reset();
                g.strokeStyle = ink; g.lineWidth = 2; g.lineCap = "round";
                g.beginPath();
                // de cada casilla, sus paredes de arriba e izquierda; el marco, aparte
                for (let i = 0; i < walls.length; i++) {
                    const x = (i % 15) * c + 1, y = Math.floor(i / 15) * c + 1;
                    if (!(walls[i] & 1)) { g.moveTo(x, y); g.lineTo(x + c, y); }
                    if (!(walls[i] & 8)) { g.moveTo(x, y); g.lineTo(x, y + c); }
                }
                g.moveTo(15 * c + 1, 1); g.lineTo(15 * c + 1, 11 * c + 1); g.lineTo(1, 11 * c + 1);
                g.stroke();
            }
        }
        Rectangle { x: 14 * w.cell + 4; y: 10 * w.cell + 4; width: 14; height: 14; radius: 7; color: "transparent"; border.width: 3; border.color: Theme.ter }
        Rectangle {
            x: (Games.at % 15) * w.cell + 5; y: Math.floor(Games.at / 15) * w.cell + 5
            width: 12; height: 12; radius: 6; color: Theme.p
            Behavior on x { NumberAnimation { duration: Theme.ms(110) } }
            Behavior on y { NumberAnimation { duration: Theme.ms(110) } }
        }
        MouseArea {
            anchors.fill: parent
            cursorShape: Qt.PointingHandCursor
            onClicked: e => Games.go(Math.min(10, Math.floor((e.y - 1) / w.cell)) * 15 + Math.min(14, Math.floor((e.x - 1) / w.cell)))
        }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        Repeater {
            model: [{ i: "chevron_left", d: 8 }, { i: "chevron_up", d: 1 }, { i: "chevron_down", d: 4 }, { i: "chevron_right", d: 2 }]
            delegate: WBtn {
                required property var modelData
                icon: modelData.i
                soft: true
                onClicked: Games.move(modelData.d)
            }
        }
    }
}
