// Widgets sobre el escritorio (ajuste "deskWidgets" = true; por defecto apagado): la misma columna de widgets de
// Super + G (modules/widgets/WidgetColumn.qml), pero en la capa inferior, debajo de las ventanas, en una esquina de la
// pantalla principal. Cuáles salen: "deskWidgetsList" (por defecto calendario, próxima reunión y zonas horarias) y en
// qué esquina: "deskWidgetsPos" (sup-der · sup-izq · inf-der · inf-izq).
// shortcut: solo en la primera pantalla de Quickshell.screens, sin elegir cuál; subir a un ajuste por pantalla si hace falta.
import QtQuick
import Quickshell
import Quickshell.Wayland
import "../.."
import "../../components"
import "../widgets"

PanelWindow {
    id: win
    property bool shown: false
    readonly property string pos: Settings.get("deskWidgetsPos", "sup-der")
    readonly property bool top: pos.startsWith("sup")
    readonly property bool right: pos.endsWith("der")

    visible: shown && (ld.item?.keys.length ?? 0) > 0
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.namespace: "hq-deskwidgets"
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Normal
    exclusiveZone: 0
    anchors { top: top; bottom: !top; right: right; left: !right }
    margins { top: 16; bottom: 16; left: 16; right: 16 }
    implicitWidth: 340
    implicitHeight: Math.min((screen?.height ?? 900) - 32, (ld.item?.implicitHeight ?? 0) + 8)
    mask: Region { item: ld }

    // Solo existe (y los servicios de clima, sistema e impresora solo miden) mientras está encendido
    Loader {
        id: ld
        active: win.shown
        width: 332
        height: item ? item.implicitHeight : 0
        sourceComponent: WidgetColumn {
            settingKey: "deskWidgetsList"
            defaultKeys: ["calendario", "proxima", "zonas"]
            showButtons: false
        }
    }
}
