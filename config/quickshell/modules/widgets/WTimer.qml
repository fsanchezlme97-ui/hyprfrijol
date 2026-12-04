// Widget «Temporizador»: cuenta atrás con avisos y cronómetro; siguen contando aunque la tarjeta no esté a la vista
// (services/Games.qml).
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 8
    property bool watch: Games.watching
    readonly property bool running: watch ? Games.watching : Games.counting
    function fmt(s: int): string {
        const h = Math.floor(s / 3600), m = Math.floor(s % 3600 / 60), x = s % 60;
        return (h ? h + ":" : "") + String(m).padStart(2, "0") + ":" + String(x).padStart(2, "0");
    }
    title: watch ? "Cronómetro" : "Temporizador"
    icon: "clock"
    actions: IconBtn { icon: "repeat"; tooltip: w.watch ? "Pasar a temporizador" : "Pasar a cronómetro"; onClicked: w.watch = !w.watch }
    Txt { Layout.alignment: Qt.AlignHCenter; text: w.fmt(w.watch ? Games.watch : Games.left); size: 46; weight: Font.Light; tabular: true }
    Progress { visible: !w.watch; Layout.fillWidth: true; Layout.preferredHeight: 4; value: Games.total ? Games.left / Games.total : 0; period: 1000; busy: false; track: Qt.alpha(Theme.t, 0.1) }
    RowLayout {
        visible: !w.watch
        Layout.fillWidth: true
        spacing: 4
        Repeater {
            model: [1, 5, 10, 25]
            delegate: WBtn { required property int modelData; text: modelData + " min"; textSize: 11.5; soft: Games.total === modelData * 60; onClicked: Games.setTimer(modelData * 60) }
        }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        WBtn { primary: true; icon: w.running ? "pause" : "play"; text: w.running ? "Pausar" : "Empezar"
               onClicked: { if (w.watch) Games.watching = !Games.watching; else Games.counting = !Games.counting; } }
        WBtn { icon: "restart"; text: "Reiniciar"
               onClicked: { if (w.watch) { Games.watching = false; Games.watch = 0; } else Games.setTimer(Games.total); } }
    }
}
