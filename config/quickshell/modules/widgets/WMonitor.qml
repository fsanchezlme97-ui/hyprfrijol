// Widget «Monitor»: CPU, memoria, GPU y red con su gráfica de los últimos 80 s (services/SysStats.qml).
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"
import "../../bar"

WCard {
    id: w
    spacing: 8
    title: "Monitor"
    icon: "cpu"
    actions: Txt { text: SysStats.cpuTemp > 0 ? Math.round(SysStats.cpuTemp) + " °C" : ""; muted: true; size: 11.5; tabular: true }
    Component.onCompleted: SysStats.users++
    Component.onDestruction: SysStats.users--
    GridLayout {
        Layout.fillWidth: true
        columns: 2
        columnSpacing: 8
        rowSpacing: 8
        Repeater {
            model: [
                { l: "CPU", v: Math.round(SysStats.cpu) + " %", h: SysStats.cpuHist, max: 100, c: Theme.p },
                { l: "Memoria", v: Math.round(SysStats.memTotal ? 100 * SysStats.memUsed / SysStats.memTotal : 0) + " %", h: SysStats.memHist, max: 100, c: Theme.ter },
                { l: SysStats.gpu >= 0 ? "GPU" : "Disco", v: SysStats.gpu >= 0 ? Math.round(SysStats.gpu) + " %" : SysStats.rate(SysStats.diskRead + SysStats.diskWrite),
                  h: SysStats.gpu >= 0 ? SysStats.gpuHist : SysStats.diskHist, max: SysStats.gpu >= 0 ? 100 : NaN, c: Theme.p },
                { l: "↓ " + SysStats.rate(SysStats.netRx), v: "↑ " + SysStats.rate(SysStats.netTx), h: SysStats.rxHist, max: NaN, c: Theme.ter }
            ]
            delegate: Rectangle {
                required property var modelData
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                Layout.preferredHeight: 76
                radius: Theme.panelRadius
                color: Qt.alpha(Theme.t, 0.06)
                Txt { anchors { left: parent.left; top: parent.top; margins: 8 } text: parent.modelData.l; muted: true; size: 11; width: parent.width - 60; elide: Text.ElideRight }
                Txt { anchors { right: parent.right; top: parent.top; margins: 8 } text: parent.modelData.v; weight: Font.DemiBold; size: 12; tabular: true }
                MiniSpark {
                    anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: 4 }
                    height: 40; values: parent.modelData.h; max: parent.modelData.max; color: parent.modelData.c
                }
            }
        }
    }
}
