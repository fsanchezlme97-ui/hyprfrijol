pragma Singleton
// Estado del temporizador y de la calculadora (modules/widgets/WTimer, WCalc): aquí sobreviven a que la tarjeta se
// cierre y son los mismos en el escritorio y en Super + G.
// shortcut: no se guardan en disco; al reiniciar el shell se empieza de nuevo.
import QtQuick
import Quickshell
import "../modules/widgets/calc.js" as Calc

Singleton {
    id: root
    // temporizador y cronómetro: siguen aunque la tarjeta no esté a la vista (segundos)
    property int total: 300
    property int left: 300
    property bool counting: false
    property int watch: 0
    property bool watching: false
    function setTimer(s: int): void { counting = false; total = s; left = s; }
    Timer {
        running: root.counting
        interval: 1000; repeat: true
        onTriggered: {
            if (--root.left > 0) return;
            root.counting = false; root.left = root.total;
            Alarms.chime();
            Quickshell.execDetached(["notify-send", "-a", "Temporizador", "-u", "critical", "-i", "alarm-clock", "Tiempo cumplido"]);
        }
    }
    Timer { running: root.watching; interval: 1000; repeat: true; onTriggered: root.watch++ }
    // calculadora
    property var sum: Calc.calcStart()
    function press(k: string): void { sum = Calc.calc(sum, k); }
}
