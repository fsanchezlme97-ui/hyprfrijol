// Widget «Tareas»: las pendientes (services/Tasks.qml); clic en el círculo para darla por hecha. Escribirlas, en su
// app: en el escritorio las tarjetas no reciben teclado.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 4
    title: "Tareas"
    icon: "check"
    actions: Txt { text: Tasks.pending.length ? Tasks.pending.length + (Tasks.pending.length === 1 ? " pendiente" : " pendientes") : ""; muted: true; size: 11.5 }
    Txt { visible: !Tasks.pending.length; text: "Nada pendiente"; muted: true; Layout.topMargin: 4; Layout.bottomMargin: 4 }
    Repeater {
        model: Tasks.pending.slice(0, 6)
        delegate: RowLayout {
            required property var modelData
            Layout.fillWidth: true
            spacing: 8
            Rectangle {
                Layout.preferredWidth: 18; Layout.preferredHeight: 18
                radius: Theme.ctl(18)
                color: ma.containsMouse ? Qt.alpha(Theme.p, 0.3) : "transparent"
                border.width: 1.5; border.color: Theme.p
                Icon { anchors.centerIn: parent; visible: ma.containsMouse; name: "check"; size: 11; color: Theme.p }
                MouseArea { id: ma; anchors.fill: parent; anchors.margins: -4; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Tasks.toggle(parent.parent.modelData.id) }
            }
            Txt { Layout.fillWidth: true; Layout.preferredHeight: 24; verticalAlignment: Text.AlignVCenter; text: modelData.text; size: 12.5; elide: Text.ElideRight }
            Txt { visible: !!modelData.due; text: modelData.due ? modelData.due.slice(8) + "/" + modelData.due.slice(5, 7) : ""; size: 11; tabular: true; color: modelData.due < Tasks.today ? Theme.danger : Theme.tv }
        }
    }
    WBtn { Layout.topMargin: 8; text: "Abrir Tareas"; icon: "external"; onClicked: { Shell.close(); Shell.open("tareas"); } }
}
