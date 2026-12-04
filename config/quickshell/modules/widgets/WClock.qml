// Widget «Reloj»: hora grande con segundos, fecha y la próxima alarma (services/Alarms.qml).
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 4
    Row {
        Layout.alignment: Qt.AlignHCenter
        spacing: 4
        Txt { id: hm; text: Time.hhmm; size: 68; weight: Font.Light; tabular: true }
        Txt { anchors.baseline: hm.baseline; text: String(sec.value).padStart(2, "0"); size: 22; color: Theme.p; tabular: true }
    }
    Txt { Layout.alignment: Qt.AlignHCenter; text: Time.longDate.charAt(0).toUpperCase() + Time.longDate.slice(1); muted: true; size: 14 }
    Row {
        visible: !!Alarms.next
        Layout.alignment: Qt.AlignHCenter
        Layout.topMargin: 4
        spacing: 4
        Icon { anchors.verticalCenter: parent.verticalCenter; name: "bell"; size: 12; color: Theme.p }
        Txt { text: Alarms.next ? "Alarma " + Alarms.next.time + (Alarms.next.label ? " · " + Alarms.next.label : "") : ""; muted: true; size: 11.5 }
    }
    Timer {
        id: sec
        property int value: new Date().getSeconds()
        running: w.visible; interval: 1000; repeat: true; triggeredOnStart: true
        onTriggered: value = new Date().getSeconds()
    }
}
