// Los programas abiertos y lo que gastan: en un espacio (workspace: su id; módulo «Ventanas del espacio» de la barra, a la
// izquierda; y la barra sencilla de las otras pantallas, a la derecha) o en cualquier espacio (workspace: 0). Una
// entrada por programa (por su clase: dos kitty abiertos por separado son dos procesos, pero un solo programa). En la
// barra se ve solo el icono; al pasar el cursor el chip se abre y dice cuánto gasta ese programa: CPU (% de todo el equipo, sumando cada
// proceso con todos sus hijos: SysStats.tree, pestañas de Chrome, apps Electron, lo que corre en una terminal) y
// memoria propia (sin bibliotecas ni compartida). Orden fijo (los abiertos antes, primero); si hay más de `max`, los
// que más gastan y «+N».
// Clic: ir a su ventana (con varias, una tras otra) · clic central: cerrarla.
import QtQuick
import ".."
import "../components"
import "../services"

Row {
    id: root
    property int max: 8
    property int workspace: 0             // 0: todos los espacios
    spacing: 2
    readonly property var groups: {
        const by = {}, order = [];
        for (const c of HyprClients.clients.filter(c => root.workspace === 0 || c.workspace?.id === root.workspace)) {
            const k = c.class ? "c" + c.class : c.address;
            if (!by[k]) { by[k] = []; order.push(k); }
            by[k].push(c);
        }
        const first = g => Math.min(...g.map(c => c.pid > 0 ? c.pid : 1e9));
        return order.map(k => by[k]).sort((a, b) => first(a) - first(b));
    }
    // Lo que gasta un programa: cada uno de sus procesos con sus hijos (sin contar dos veces uno que cuelga de otro)
    function usage(g): var {
        const pids = [...new Set(g.map(c => c.pid).filter(p => p > 0))];
        const tops = pids.filter(p => { for (let q = SysStats.procTable[p]?.ppid; q > 1; q = SysStats.procTable[q]?.ppid) if (pids.includes(q)) return false; return true; });
        return tops.reduce((a, p) => { const u = SysStats.tree(p); return { cpu: a.cpu + u.cpu, mem: a.mem + u.mem, n: a.n + u.n }; }, { cpu: 0, mem: 0, n: 0 });
    }
    // Cuánto pesa un programa para elegir cuáles caben: su parte de CPU más su parte de memoria
    function score(u): real { return u.cpu / 100 + (SysStats.memTotal > 0 ? u.mem / SysStats.memTotal : 0); }
    // Con más de `max`, el peso mínimo para salir (solo cambia qué se ve, no se rehace la lista cada 2 s)
    // Lo que gasta cada programa, calculado una vez por medida (en el mismo orden que groups)
    readonly property var uses: { SysStats.procTable; return groups.map(g => usage(g)); }
    readonly property real cut: {
        if (groups.length <= max) return -1;
        const v = uses.map(u => score(u)).sort((a, b) => b - a);
        return v[max - 1];
    }
    UseCounter { target: SysStats; active: root.visible }
    UseCounter { target: SysStats; prop: "procUsers"; active: root.visible }

    // 840M · 1,2G
    function mem(b: real): string {
        return b >= 1073741824 ? (b / 1073741824).toFixed(1).replace(".", ",") + "G" : Math.round(b / 1048576) + "M";
    }

    Repeater {
        model: root.groups
        Rectangle {
            id: chip
            required property var modelData
            required property int index
            readonly property var win: modelData[0]
            readonly property var use: root.uses[index] ?? { cpu: 0, mem: 0, n: 0 }
            // Sin clase: la ventana de vídeo flotante de Chrome/Firefox («Pantalla en pantalla») u otra sin app_id;
            // no hay .desktop del que sacar icono, así que van con uno propio
            readonly property bool noClass: !win.class
            readonly property bool pip: noClass && /pantalla en pantalla|picture.in.picture|imagen en imagen/i.test(win.title ?? "")
            readonly property string name: pip ? "Pantalla en pantalla" : noClass ? (win.title || "Ventana") : HyprClients.appName(win.class ?? "")
            // con más de `max`: los que más gastan, y siempre uno que esté tirando de la CPU aunque gaste poca memoria
            visible: root.cut < 0 || root.score(use) >= root.cut || use.cpu >= 10
            implicitHeight: 22
            implicitWidth: row.implicitWidth + 12
            radius: Theme.r(7)
            color: ma.containsMouse ? Theme.fill2 : "transparent"
            Behavior on color { ColorAnimation { duration: Theme.dur; easing.type: Easing.BezierSpline; easing.bezierCurve: Theme.ease } }
            Row {
                id: row
                anchors.centerIn: parent
                spacing: 4
                Image {
                    visible: !chip.noClass
                    anchors.verticalCenter: parent.verticalCenter
                    width: 16; height: 16
                    sourceSize: Qt.size(32, 32)
                    source: chip.noClass ? "" : HyprClients.iconFor(chip.win.class ?? "")
                    asynchronous: true
                }
                Icon {
                    visible: chip.noClass
                    anchors.verticalCenter: parent.verticalCenter
                    name: chip.pip ? "pip" : "window"
                    size: 16; color: Theme.t
                }
                // al pasar el cursor el chip se abre y enseña el consumo real (cerrado: solo el icono)
                Item {
                    anchors.verticalCenter: parent.verticalCenter
                    width: ma.containsMouse ? info.implicitWidth : 0
                    height: info.implicitHeight
                    visible: width > 0
                    clip: true
                    Behavior on width { NumberAnimation { duration: Theme.dur; easing.type: Easing.BezierSpline; easing.bezierCurve: Theme.ease } }
                    Row {
                        id: info
                        spacing: 4
                        Txt { visible: chip.modelData.length > 1; text: "×" + chip.modelData.length; size: 10.5; muted: true }
                        Txt { tabular: true; text: Math.round(chip.use.cpu) + " %"; color: chip.use.cpu >= 25 ? Theme.danger : Theme.t }
                        Txt { tabular: true; text: root.mem(chip.use.mem); color: chip.use.mem >= 2147483648 ? Theme.danger : Theme.tv }
                    }
                }
            }
            MouseArea {
                id: ma
                anchors.fill: parent
                hoverEnabled: true
                cursorShape: Qt.PointingHandCursor
                acceptedButtons: Qt.LeftButton | Qt.MiddleButton
                // clic: la siguiente ventana del programa (de una en una si hay varias) · central: cerrar la activa o la primera
                onClicked: e => {
                    const g = chip.modelData, i = g.findIndex(c => c.address === HyprClients.activeAddress);
                    if (e.button === Qt.MiddleButton) WinMode.close(g[Math.max(0, i)].address);
                    else HyprClients.focusWindow(g[(i + 1) % g.length].address);
                }
            }
            BarTip {
                target: ma
                text: chip.name + (chip.modelData.length > 1 ? " · " + chip.modelData.length + " ventanas" : "")
                      + " · CPU " + Math.round(chip.use.cpu) + " %" + (chip.use.cpu >= 25 ? " (alta)" : "")
                      + " · RAM " + root.mem(chip.use.mem) + (chip.use.mem >= 2147483648 ? " (alta)" : "")
                      + " · " + chip.use.n + (chip.use.n === 1 ? " proceso" : " procesos")
                      + " · memoria propia (sin la compartida) · clic central: cerrar"
            }
        }
    }
    Txt {
        readonly property int hidden: {
            if (root.cut < 0) return 0;
            return root.uses.filter(u => !(root.score(u) >= root.cut || u.cpu >= 10)).length;
        }
        visible: hidden > 0
        anchors.verticalCenter: parent.verticalCenter
        leftPadding: 4; rightPadding: 4
        text: "+" + hidden
        size: 11; muted: true
    }
}
