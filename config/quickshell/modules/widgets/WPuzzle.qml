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
    title: done ? "¡Resuelto!" : "Rompecabezas"
    icon: "puzzle"
    actions: [
        Txt { anchors.verticalCenter: parent.verticalCenter; text: Games.moves + (Games.moves === 1 ? " jugada" : " jugadas"); muted: true; size: 11.5; tabular: true },
        IconBtn { icon: "restart"; tooltip: "Revolver"; onClicked: Games.newPuzzle() }
    ]
    readonly property bool done: Games.tiles.length > 0 && G.isOrdered(Games.tiles)
    Component.onCompleted: if (!Games.tiles.length) Games.newPuzzle()
    Item {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: 244; Layout.preferredHeight: 244
        Rectangle { anchors.fill: parent; radius: Theme.panelRadius; color: Qt.alpha(Theme.t, 0.06) }
        // una ficha por número (no por casilla), así se la ve deslizarse
        Repeater {
            model: 15
            delegate: Rectangle {
                required property int index
                readonly property int where: Math.max(0, Games.tiles.indexOf(index + 1))
                x: 4 + (where % 4) * 60
                y: 4 + Math.floor(where / 4) * 60
                width: 56; height: 56
                radius: Theme.panelRadius
                readonly property bool placed: w.done || where === index        // en su sitio
                color: placed ? Theme.p : Qt.alpha(Theme.p, tma.containsMouse ? 0.3 : 0.18)
                Behavior on color { ColorAnimation { duration: Theme.durShort } }
                Behavior on x { NumberAnimation { duration: Theme.ms(120); easing.type: Easing.OutCubic } }
                Behavior on y { NumberAnimation { duration: Theme.ms(120); easing.type: Easing.OutCubic } }
                Txt { anchors.centerIn: parent; text: parent.index + 1; size: 18; weight: Font.DemiBold; tabular: true; color: parent.placed ? Theme.pText : Theme.t }
                MouseArea { id: tma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Games.slide(parent.where) }
            }
        }
    }
}
