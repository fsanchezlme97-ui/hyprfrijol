// Widget «Memoria»: encuentra las ocho parejas. Partida: services/Games.qml; lógica: games.js.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 8
    readonly property var faces: ["music", "moon", "sun", "bell", "globe", "gamepad", "puzzle", "camera"]
    readonly property bool done: Games.memo.found.length === 16
    title: done ? "¡Todas las parejas!" : "Memoria"
    icon: "eye"
    actions: [
        Txt { anchors.verticalCenter: parent.verticalCenter; text: Games.memo.tries + (Games.memo.tries === 1 ? " intento" : " intentos"); muted: true; size: 11.5; tabular: true },
        IconBtn { icon: "restart"; tooltip: "Barajar"; onClicked: Games.newMemo() }
    ]
    Component.onCompleted: if (!Games.memo.cards.length) Games.newMemo()
    Item {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: 236; Layout.preferredHeight: 236
        Repeater {
            model: 16
            delegate: Rectangle {
                required property int index
                readonly property bool found: Games.memo.found.includes(index)
                readonly property bool up: found || Games.memo.open.includes(index)
                x: index % 4 * 60; y: Math.floor(index / 4) * 60
                width: 56; height: 56
                radius: Theme.panelRadius
                color: found ? Qt.alpha(Theme.p, 0.3) : up ? Qt.alpha(Theme.t, 0.14) : Qt.alpha(Theme.p, cma.containsMouse ? 0.24 : 0.14)
                Behavior on color { ColorAnimation { duration: Theme.durShort } }
                Icon { anchors.centerIn: parent; visible: parent.up; name: w.faces[Games.memo.cards[parent.index]] ?? ""; size: 24; color: parent.found ? Theme.p : Theme.t }
                MouseArea { id: cma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Games.flip(parent.index) }
            }
        }
    }
}
