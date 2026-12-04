// Bandeja del sistema (StatusNotifierItem: OBS, Steam, Discord, Nextcloud, Valent…). Quickshell hace de
// StatusNotifierWatcher si no hay otro, así que las apps se registran solas.
// Solo se contrae y se expande: una flecha pliega todos los iconos o los vuelve a enseñar en la barra.
// Ajustes › Barra › Bandeja del sistema:
//   barTray        (sí)    enseñarla
//   barTrayFold    (no)    contraída (la flecha de la barra lo alterna)
//   barTrayHidden  ([])    ids que no se enseñan nunca (menú de cada icono: «Ocultar de la barra»)
// Iconos y clics: TrayItem.qml · menú con el estilo del shell: TrayMenu.qml.
import QtQuick
import Quickshell.Services.SystemTray
import ".."
import "../components"

Item {
    id: root
    required property var barWindow
    property bool vertical: false
    readonly property var hiddenIds: Settings.get("barTrayHidden", [])
    readonly property bool folded: Settings.get("barTrayFold", false)
    readonly property var items: SystemTray.items.values.filter(i => !hiddenIds.includes(i.id))
    readonly property bool any: items.length > 0
    visible: any
    implicitWidth: vertical ? 26 : grid.implicitWidth
    implicitHeight: vertical ? grid.implicitHeight : 22

    Grid {
        id: grid
        anchors.centerIn: parent
        columns: root.vertical ? 1 : 99
        spacing: root.vertical ? 2 : 0
        Repeater {
            model: root.folded ? [] : root.items
            TrayItem {
                required property var modelData
                item: modelData
                onMenuRequested: from => menu.open(modelData, from)
            }
        }
        // la flecha: contraer o expandir (apunta hacia donde se abren los iconos)
        Rectangle {
            width: root.vertical ? 24 : foldRow.implicitWidth + 8
            height: 22
            radius: Theme.r(6)
            color: foldMa.containsMouse ? Theme.fill2 : "transparent"
            Row {
                id: foldRow
                anchors.centerIn: parent
                spacing: 1
                Icon {
                    anchors.verticalCenter: parent.verticalCenter
                    name: root.vertical ? (root.folded ? "chevron_down" : "chevron_up") : (root.folded ? "chevron_left" : "chevron_right")
                    size: 12; color: Theme.tv
                }
                Txt { visible: root.folded && !root.vertical; anchors.verticalCenter: parent.verticalCenter; text: root.items.length; size: 10.5; muted: true; tabular: true }
            }
            MouseArea { id: foldMa; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                onClicked: Settings.set("barTrayFold", !root.folded) }
            BarTip { target: foldMa; text: root.folded ? "Expandir la bandeja (" + root.items.length + ")" : "Contraer la bandeja" }
        }
    }

    TrayMenu { id: menu }
}
