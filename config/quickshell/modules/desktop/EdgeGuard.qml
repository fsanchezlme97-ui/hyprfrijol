// Con un panel abierto, tapa el filo de la pantalla con el color de la superficie. Ahí quedan el hueco y el borde
// translúcido de las ventanas, que dejan ver el fondo; el desenfoque de los paneles (que van pegados al filo) recogía
// esa raya clara y la estiraba hacia dentro. Va en la capa Top, debajo de los paneles, sin desenfoque ni ratón. El lado
// de la barra no: lo cubre ella. Lo crea Desktop.qml, uno por pantalla.
import QtQuick
import Quickshell
import Quickshell.Wayland
import "../.."

PanelWindow {
    id: win
    required property var mon           // su pantalla (leer «screen» aquí hacía un bucle de enlace con «visible»)
    screen: mon
    visible: Theme.glassy && !Shell.locked
        && (Shell.sideShown || (Shell.screen === mon && (Shell.view !== "" || Notifs.popups.length > 0)))
    readonly property int w: Settings.winGap        // hueco + borde de las ventanas
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.namespace: "quickshell:edge"      // sin «hq-»: no se desenfoca
    exclusionMode: ExclusionMode.Ignore
    anchors { top: true; bottom: true; left: true; right: true }
    mask: Region {}
    Repeater {
        model: ["arriba", "abajo", "izquierda", "derecha"]
        Rectangle {
            required property string modelData
            visible: modelData !== Settings.barPos
            width: modelData === "izquierda" || modelData === "derecha" ? win.w : win.width
            height: modelData === "arriba" || modelData === "abajo" ? win.w : win.height
            x: modelData === "derecha" ? win.width - width : 0
            y: modelData === "abajo" ? win.height - height : 0
            // en oscuro, algo más que la superficie: así lo que recoge el desenfoque queda como el interior del panel
            color: Theme.light ? Theme.s1 : Qt.darker(Theme.s1, 1.6)
        }
    }
}
