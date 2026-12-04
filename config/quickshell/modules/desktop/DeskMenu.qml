// Menú de un widget del escritorio (clic derecho): su tamaño, llevarlo a otra pantalla, dejarlo en un solo espacio o en todos, y
// quitarlo. Lo crea DeskCanvas.qml; «key» es el widget.
import QtQuick
import QtQuick.Layouts
import Quickshell
import "../.."
import "../../components"
import "../../services"

Glass {
    id: menu
    property string key: ""
    property var canvas: null
    signal done()
    kind: "popup"
    radius: Theme.r(10)
    width: 230
    height: col.implicitHeight + 16

    readonly property var at: canvas?.places[key] ?? ({})
    // solo con el menú abierto: cerrado no mira las pantallas (al conectarse o irse una quedaban objetos ya borrados)
    readonly property var actions: {
        const out = [];
        if (!key || !canvas) return out;
        for (const s of Quickshell.screens)
            if (s.name !== canvas.monName)
                out.push({ k: "mon", v: s.name, icon: "monitor", l: "Mover a " + s.name + (s === Shell.primaryScreen ? " (principal)" : "") });
        if (at.ws) out.push({ k: "ws", v: 0, icon: "tiles", l: "En todos los espacios", sep: out.length > 0 });
        else out.push({ k: "ws", v: canvas.wsId, icon: "pin", l: "Solo en este espacio (" + WsLabel.numeral(WsLabel.local(canvas.wsId)) + ")", sep: out.length > 0 });
        out.push({ k: "del", icon: "x", l: "Quitar del escritorio", sep: true, danger: true });
        return out;
    }
    function run(a): void {
        const k = menu.key, c = menu.canvas;
        menu.done();
        // al cambiar de pantalla se suelta el espacio fijado: los espacios son de cada pantalla y no volvería a verse
        if (a.k === "mon") c.setPlace(k, a.v, 0);
        else if (a.k === "ws") c.setPlace(k, c.monName, a.v);
        else Settings.set("deskWidgetsList", (Settings.get("deskWidgetsList", ["calendario", "proxima", "zonas"]) ?? []).filter(x => x !== k));
    }

    // los clics en los huecos del menú no lo cierran
    MouseArea { anchors.fill: parent; acceptedButtons: Qt.AllButtons }
    ColumnLayout {
        id: col
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: 8 }
        spacing: 1
        RowLayout {
            Layout.fillWidth: true
            Layout.bottomMargin: 4
            spacing: 4
            Repeater {
                model: [{ l: "S", k: 0.7 }, { l: "M", k: 0.85 }, { l: "L", k: 1 }, { l: "XL", k: 1.3 }]
                delegate: Rectangle {
                    required property var modelData
                    readonly property bool on: !!menu.canvas && Math.abs(menu.canvas.scaleOf(menu.key) - modelData.k) < 0.001
                    Layout.fillWidth: true
                    implicitHeight: 28
                    radius: Theme.ctl(28)
                    color: on ? Theme.p : sma.containsMouse ? Theme.selBg : Theme.fill2
                    Txt { anchors.centerIn: parent; text: parent.modelData.l; size: 12; color: parent.on ? Theme.pText : Theme.t }
                    MouseArea { id: sma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: menu.canvas.setScale(menu.key, parent.modelData.k) }
                }
            }
        }
        Repeater {
            model: menu.actions
            ColumnLayout {
                id: row
                required property var modelData
                Layout.fillWidth: true
                spacing: 1
                Rectangle { visible: !!row.modelData.sep; Layout.fillWidth: true; Layout.margins: 4; implicitHeight: 1; color: Theme.ov }
                Rectangle {
                    Layout.fillWidth: true
                    implicitHeight: 30
                    radius: Theme.ctl(30)
                    color: ma.containsMouse ? (row.modelData.danger ? Qt.alpha(Theme.danger, 0.16) : Theme.selBg) : "transparent"
                    RowLayout {
                        anchors { fill: parent; leftMargin: 8; rightMargin: 8 }
                        spacing: 8
                        Icon { name: row.modelData.icon; size: 14; color: row.modelData.danger ? Theme.danger : ma.containsMouse ? Theme.selText : Theme.t }
                        Txt { Layout.fillWidth: true; text: row.modelData.l; elide: Text.ElideRight; color: row.modelData.danger ? Theme.danger : ma.containsMouse ? Theme.selText : Theme.t }
                    }
                    MouseArea { id: ma; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: menu.run(row.modelData) }
                }
            }
        }
    }
}
