// Widget «Rompecabezas»: el de las 15 fichas; clic en una ficha junto al hueco para deslizarla.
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
    readonly property bool done: Games.tiles.length > 0 && G.isOrdered(Games.tiles)
    Component.onCompleted: if (!Games.tiles.length) Games.newPuzzle()
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        Txt { text: w.done ? "¡Resuelto!" : "Rompecabezas"; weight: Font.DemiBold; Layout.fillWidth: true }
        Txt { text: Games.moves + (Games.moves === 1 ? " jugada" : " jugadas"); muted: true; size: 11.5; tabular: true }
        WBtn { Layout.fillWidth: false; text: "Nuevo"; icon: "restart"; onClicked: Games.newPuzzle() }
    }
    Item {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: 236; Layout.preferredHeight: 236
        // una ficha por número (no por casilla), así se la ve deslizarse
        Repeater {
            model: 15
            delegate: Rectangle {
                required property int index
                readonly property int where: Math.max(0, Games.tiles.indexOf(index + 1))
                x: (where % 4) * 60
                y: Math.floor(where / 4) * 60
                width: 56; height: 56
                radius: Math.min(Theme.panelRadius, 8)
                color: w.done || where === index ? Qt.alpha(Theme.p, 0.28) : Theme.fill2
                Behavior on x { NumberAnimation { duration: Theme.ms(120); easing.type: Easing.OutCubic } }
                Behavior on y { NumberAnimation { duration: Theme.ms(120); easing.type: Easing.OutCubic } }
                Txt { anchors.centerIn: parent; text: parent.index + 1; size: 18; weight: Font.DemiBold; tabular: true }
                MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor; onClicked: Games.slide(parent.where) }
            }
        }
    }
}
