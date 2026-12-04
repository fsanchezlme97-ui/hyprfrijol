// Widget «Procesos»: los seis programas que más CPU gastan ahora (services/SysStats.qml).
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 4
    title: "Procesos"
    icon: "terminal"
    actions: Txt { text: "CPU · memoria"; muted: true; size: 11 }
    Component.onCompleted: { SysStats.users++; SysStats.detailUsers++; }
    Component.onDestruction: { SysStats.detailUsers--; SysStats.users--; }
    Repeater {
        model: 6        // filas fijas: la tarjeta no cambia de alto mientras llegan los datos
        delegate: Item {
            required property int index
            readonly property var p: SysStats.procs[index] ?? null
            Layout.fillWidth: true
            Layout.preferredHeight: 24
            Rectangle {
                width: parent.width * Math.min(1, (parent.p?.cpu ?? 0) / 100); height: parent.height
                radius: Theme.panelRadius
                color: Qt.alpha(Theme.p, 0.18)
                Behavior on width { NumberAnimation { duration: Theme.ms(300) } }
            }
            RowLayout {
                anchors { fill: parent; leftMargin: 8; rightMargin: 8 }
                spacing: 8
                Txt { Layout.fillWidth: true; text: parent.parent.p?.name ?? "—"; size: 12; elide: Text.ElideRight }
                Txt { text: parent.parent.p ? Math.round(parent.parent.p.cpu) + " %" : ""; size: 12; tabular: true; horizontalAlignment: Text.AlignRight; Layout.preferredWidth: 44 }
                Txt { text: parent.parent.p ? parent.parent.p.mem.toFixed(1).replace(".", ",") + " %" : ""; muted: true; size: 12; tabular: true; horizontalAlignment: Text.AlignRight; Layout.preferredWidth: 48 }
            }
        }
    }
}
