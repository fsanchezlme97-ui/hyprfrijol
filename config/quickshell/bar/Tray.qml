// Bandeja del sistema (StatusNotifierItem: OBS, Steam, Discord, Nextcloud, Valent…). Quickshell hace de
// StatusNotifierWatcher si no hay otro, así que las apps se registran solas.
// Ajustes › Barra › Bandeja del sistema:
//   barTray        (sí)    enseñarla
//   barTrayFold    (no)    ocultarlas todas en el «›» (el botón del ojo de la barra lo alterna); sin plegar se ven
//                          todas las activas, y el «›» solo junta las pasivas y las que desmarcaste una a una
//   barTrayHidden  ([])    ids que el usuario mandó al «›» (menú de cada icono: «Ocultar de la barra»)
// Iconos y clics: TrayItem.qml · menú con el estilo del shell: TrayMenu.qml.
import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Services.SystemTray
import ".."
import "../components"

Item {
    id: root
    required property var barWindow
    property bool vertical: false
    readonly property var hiddenIds: Settings.get("barTrayHidden", [])
    readonly property bool folded: Settings.get("barTrayFold", false)
    readonly property var all: SystemTray.items.values
    readonly property var candidates: all.filter(i => i.status !== Status.Passive && !hiddenIds.includes(i.id))
    readonly property bool collapsed: root.folded
    readonly property var shownItems: collapsed ? [] : candidates
    readonly property var extraItems: all.filter(i => !shownItems.includes(i))
    readonly property bool any: all.length > 0
    visible: any
    implicitWidth: vertical ? 26 : grid.implicitWidth
    implicitHeight: vertical ? grid.implicitHeight : 22

    Grid {
        id: grid
        anchors.centerIn: parent
        columns: root.vertical ? 1 : 99
        spacing: root.vertical ? 2 : 0
        Repeater {
            model: root.shownItems
            TrayItem {
                required property var modelData
                item: modelData
                onMenuRequested: from => menu.open(modelData, from)
            }
        }
        // el ojo: ocultar o mostrar todas de golpe
        Rectangle {
            id: fold
            visible: root.candidates.length > 0
            width: root.vertical ? 24 : 20
            height: 22
            radius: Theme.r(6)
            color: foldMa.containsMouse ? Theme.fill2 : "transparent"
            Icon {
                anchors.centerIn: parent
                name: root.folded ? "eye_off" : "eye"
                size: 13; color: root.folded ? Theme.o : Theme.tv
            }
            MouseArea { id: foldMa; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor
                onClicked: Settings.set("barTrayFold", !root.folded) }
            BarTip { target: foldMa; text: root.folded ? "Mostrar todas las de la bandeja" : "Ocultar todas las de la bandeja" }
        }
        // «›»: el resto (con su número)
        Rectangle {
            id: more
            visible: root.extraItems.length > 0
            width: root.vertical ? 24 : moreRow.implicitWidth + 8
            height: 22
            radius: Theme.r(6)
            color: over.visible || moreMa.containsMouse ? Theme.fill2 : "transparent"
            Row {
                id: moreRow
                anchors.centerIn: parent
                spacing: 1
                Icon {
                    anchors.verticalCenter: parent.verticalCenter
                    name: Settings.barPos === "abajo" ? "chevron_up" : Settings.barPos === "arriba" ? "chevron_down" : Settings.barPos === "izquierda" ? "chevron_right" : "chevron_left"
                    size: 12; color: Theme.tv
                }
                Txt { visible: !root.vertical; anchors.verticalCenter: parent.verticalCenter; text: root.extraItems.length; size: 10.5; muted: true; tabular: true }
            }
            MouseArea { id: moreMa; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: over.shown = !over.shown }
            BarTip {
                target: moreMa
                text: over.visible ? "" : root.collapsed ? (root.all.length === 1 ? "1 app en segundo plano" : root.all.length + " apps en segundo plano")
                    : root.extraItems.length === 1 ? "1 icono más" : root.extraItems.length + " iconos más"
            }
        }
    }

    TrayMenu { id: menu }
    function openMenu(it): void { over.shown = false; menu.open(it, more); }

    // Desplegable con los iconos que no caben o están ocultos
    PopupWindow {
        id: over
        property bool shown: false
        readonly property string side: Settings.barPos
        visible: shown && root.extraItems.length > 0
        anchor.item: more
        anchor.edges: side === "abajo" ? Edges.Top : side === "arriba" ? Edges.Bottom : side === "izquierda" ? Edges.Right : Edges.Left
        anchor.gravity: anchor.edges
        anchor.margins.top: side === "abajo" ? -6 : 0
        anchor.margins.bottom: side === "arriba" ? -6 : 0
        anchor.margins.left: side === "derecha" ? -6 : 0
        anchor.margins.right: side === "izquierda" ? -6 : 0
        color: "transparent"
        implicitWidth: box.width
        implicitHeight: box.height
        // la captura, un instante después de mostrarse (ver TrayMenu.qml: activada a la vez, no cerraba al clic fuera)
        property bool grabbing: false
        onVisibleChanged: { grabbing = false; if (visible) overGrab.restart(); }
        Timer { id: overGrab; interval: 60; onTriggered: over.grabbing = over.visible }
        HyprlandFocusGrab { active: over.grabbing; windows: [over]; onCleared: over.shown = false }
        Glass {
            id: box
            kind: "popup"
            implicitWidth: Math.max(140, og.implicitWidth + 20)
            implicitHeight: og.implicitHeight + 42
            Txt { anchors.horizontalCenter: parent.horizontalCenter; y: 8; text: root.collapsed ? "En segundo plano · " + root.all.length : "Bandeja"; size: 11; muted: true; weight: Font.DemiBold }
            Grid {
                id: og
                anchors.horizontalCenter: parent.horizontalCenter
                y: 28
                columns: Math.min(5, Math.max(1, root.extraItems.length))
                spacing: 8
                Repeater {
                    model: over.visible ? root.extraItems : []
                    TrayItem {
                        required property var modelData
                        item: modelData
                        size: 18
                        // el menú se ancla al «›» (este desplegable se cierra para que no se pisen)
                        // por root: dentro del PopupWindow el id «menu» no se ve (ReferenceError y el clic derecho no hacía nada)
                        onMenuRequested: root.openMenu(modelData)
                    }
                }
            }
        }
    }
}
