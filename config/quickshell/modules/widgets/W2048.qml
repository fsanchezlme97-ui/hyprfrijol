// Widget «2048»: junta fichas iguales con las flechas. Partida: services/Games.qml; lógica: games.js.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"
import "games.js" as G

WCard {
    id: w
    spacing: 8
    readonly property bool over: G.stuck(Games.board)
    title: over ? "Sin jugadas" : "2048"
    icon: "tiles"
    actions: [
        Txt { anchors.verticalCenter: parent.verticalCenter; text: Games.score + (Games.best > Games.score ? " · récord " + Games.best : " puntos"); muted: true; size: 11.5; tabular: true },
        IconBtn { icon: "restart"; tooltip: "Nueva partida"; onClicked: Games.new2048() }
    ]
    Component.onCompleted: if (!Games.board.length) Games.new2048()
    Rectangle {
        Layout.alignment: Qt.AlignHCenter
        Layout.preferredWidth: 244; Layout.preferredHeight: 244
        radius: Theme.panelRadius
        color: Qt.alpha(Theme.t, 0.06)
        Repeater {
            model: 16
            delegate: Rectangle {
                required property int index
                readonly property int v: Games.board[index] ?? 0
                x: 4 + index % 4 * 60; y: 4 + Math.floor(index / 4) * 60
                width: 56; height: 56
                radius: Theme.panelRadius
                color: v ? Qt.alpha(Theme.p, Math.min(1, 0.14 + Math.log2(v) * 0.085)) : Qt.alpha(Theme.t, 0.05)
                Txt { anchors.centerIn: parent; text: parent.v || ""; size: parent.v > 999 ? 15 : 19; weight: Font.DemiBold; tabular: true; color: parent.v >= 128 ? Theme.pText : Theme.t }
            }
        }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        Repeater {
            model: [{ i: "chevron_left", d: "izq" }, { i: "chevron_up", d: "arriba" }, { i: "chevron_down", d: "abajo" }, { i: "chevron_right", d: "der" }]
            delegate: WBtn { required property var modelData; icon: modelData.i; soft: true; onClicked: Games.push(modelData.d) }
        }
    }
}
