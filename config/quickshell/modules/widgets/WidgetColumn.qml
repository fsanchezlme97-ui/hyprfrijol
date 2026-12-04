// Columna de widgets (vista «widgets», Super + G): clima, impresora, sistema, agenda, pomodoro, notas,
// reproductor, galería, red, calendario del mes, próxima reunión, zonas horarias, calculadora y juegos. Ajuste "widgets" = cuáles y en qué orden («Editar widgets»).
import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import "../.."
import "../../components"
import "../../services"

ColumnLayout {
    id: col
    property bool editing: false
    property bool showButtons: true
    signal closeRequested()
    spacing: 12

    readonly property var all: [
        { k: "clima", n: "Clima" }, { k: "impresora", n: "Impresora 3D" }, { k: "sistema", n: "Sistema" },
        { k: "agenda", n: "Agenda" }, { k: "pomodoro", n: "Pomodoro" }, { k: "notas", n: "Notas" },
        { k: "reproductor", n: "Reproductor" }, { k: "galeria", n: "Galería" }, { k: "red", n: "Red" },
        { k: "calendario", n: "Calendario" }, { k: "proxima", n: "Próxima reunión" }, { k: "zonas", n: "Zonas horarias" },
        { k: "calculadora", n: "Calculadora" }, { k: "sudoku", n: "Sudoku" },
        { k: "rompecabezas", n: "Rompecabezas" }, { k: "laberinto", n: "Laberinto" },
        { k: "reloj", n: "Reloj" }, { k: "monitor", n: "Monitor" }, { k: "procesos", n: "Procesos" },
        { k: "volumen", n: "Volumen" }, { k: "tareas", n: "Tareas" }, { k: "temporizador", n: "Temporizador" },
        { k: "2048", n: "2048" }, { k: "memoria", n: "Memoria" }
    ]
    // Ajuste que guarda la lista: "widgets" (Super + G)
    property string settingKey: "widgets"
    property var defaultKeys: ["clima", "impresora", "sistema"]
    // un solo widget (cada bloque del escritorio, DeskCanvas.qml), en vez de la lista del ajuste
    property string only: ""
    readonly property var keys: (only ? [only] : Settings.get(settingKey, defaultKeys) ?? []).filter(k => all.some(a => a.k === k))
    function setKeys(l): void { Settings.set(settingKey, l); }
    function move(k: string, d: int): void {
        const l = keys.slice(), i = l.indexOf(k), j = i + d;
        if (j < 0 || j >= l.length) return;
        l.splice(i, 1); l.splice(j, 0, k); setKeys(l);
    }

    Repeater {
        model: col.keys
        delegate: Item {
            id: slot
            required property string modelData
            required property int index
            Layout.fillWidth: true
            Layout.preferredHeight: ld.item ? ld.item.implicitHeight : 0
            Loader {
                id: ld
                anchors.left: parent.left
                anchors.right: parent.right
                sourceComponent: ({ clima: weatherC, impresora: printerC, sistema: systemC, agenda: agendaC,
                                    pomodoro: pomoC, notas: notesC, reproductor: mediaC, galeria: galleryC, red: netC,
                                    calendario: monthC, proxima: nextC, zonas: zonesC, calculadora: calcC, sudoku: sudokuC,
                                    rompecabezas: puzzleC, laberinto: mazeC, reloj: clockC, monitor: monitorC,
                                    procesos: procsC, volumen: volumeC, tareas: tasksC, temporizador: timerC,
                                    "2048": g2048C, memoria: memoryC })[slot.modelData] ?? null
            }
            // Más detalles (la ventana del chip de la barra)
            Rectangle {
                readonly property string detail: ({ sistema: "w-sistema", impresora: "w-impresora" })[slot.modelData] ?? ""   // (el clima: clic en la tarjeta)
                visible: !col.editing && detail !== "" && col.showButtons
                anchors { top: parent.top; right: parent.right; topMargin: 12; rightMargin: 12 }
                width: 22; height: 22; radius: Theme.ctl(22)
                color: dm.containsMouse ? Qt.alpha(Theme.t, 0.14) : "transparent"
                z: 5
                Icon { anchors.centerIn: parent; name: "maximize"; size: 12; color: Theme.tv }
                MouseArea { id: dm; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: Shell.open(parent.detail) }
            }
            // Controles de edición
            Row {
                visible: col.editing
                anchors { top: parent.top; right: parent.right; topMargin: -8; rightMargin: -6 }
                spacing: 4
                z: 5
                Repeater {
                    model: [{ i: "chevron_up", d: -1 }, { i: "chevron_down", d: 1 }, { i: "x", d: 0 }]
                    delegate: Rectangle {
                        required property var modelData
                        width: 20; height: 20; radius: 10
                        color: modelData.d === 0 ? (em.containsMouse ? Theme.danger : Theme.p) : (em.containsMouse ? Theme.s4 : Theme.s3)
                        border.width: 1; border.color: Theme.border
                        Icon { anchors.centerIn: parent; name: parent.modelData.i; size: 12; stroke: 2.2; color: parent.modelData.d === 0 ? Theme.pText : Theme.t }
                        MouseArea {
                            id: em
                            anchors.fill: parent
                            anchors.margins: -2
                            hoverEnabled: true
                            cursorShape: Qt.PointingHandCursor
                            onClicked: parent.modelData.d === 0 ? col.setKeys(col.keys.filter(k => k !== slot.modelData)) : col.move(slot.modelData, parent.modelData.d)
                        }
                    }
                }
            }
        }
    }

    // Vacío
    WCard {
        visible: col.keys.length === 0 && !col.only
        editing: col.editing
        Txt { text: "Sin widgets"; weight: Font.DemiBold }
        Txt { text: "Pulsa «Editar widgets» para añadir clima, sistema, impresora…"; muted: true; size: 11.5; wrapMode: Text.WordWrap; elide: Text.ElideNone; Layout.fillWidth: true }
    }

    // Botones inferiores
    RowLayout {
        visible: col.showButtons
        Layout.fillWidth: true
        spacing: 8
        Glass {
            Layout.fillWidth: true
            Layout.preferredHeight: 30
            radius: Theme.panelRadius
            color: editMa.containsMouse ? Qt.alpha(Theme.glassPopup, 1) : Theme.glassPanel
            Txt { anchors.centerIn: parent; text: col.editing ? "Listo" : "Editar widgets"; weight: col.editing ? Font.DemiBold : Font.Normal }
            MouseArea { id: editMa; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: col.editing = !col.editing }
        }
        Glass {
            Layout.preferredWidth: showTxt.implicitWidth + 24
            Layout.preferredHeight: 30
            radius: Theme.panelRadius
            color: showMa.containsMouse ? Qt.alpha(Theme.glassPopup, 1) : Theme.glassPanel
            Txt { id: showTxt; anchors.centerIn: parent; text: "Cerrar" }
            MouseArea { id: showMa; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: col.closeRequested() }
        }
    }

    // Añadir widget
    WCard {
        visible: col.editing
        pad: 10
        Txt { text: col.all.length === col.keys.length ? "Ya están todos los widgets" : "Añadir widget · ↑ ↓ para mover · ✕ para quitar"; muted: true; size: 11.5 }
        Flow {
            Layout.fillWidth: true
            spacing: 8
            Repeater {
                model: col.all.filter(a => !col.keys.includes(a.k))
                delegate: Rectangle {
                    required property var modelData
                    width: addTxt.implicitWidth + 20; height: 26; radius: Theme.r(6)
                    color: am.containsMouse ? Qt.alpha(Theme.t, 0.14) : Theme.fill2
                    Txt { id: addTxt; anchors.centerIn: parent; text: "+ " + parent.modelData.n; size: 12 }
                    MouseArea { id: am; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: col.setKeys(col.keys.concat([parent.modelData.k])) }
                }
            }
        }
    }

    // ================= Widgets =================
    Component {
        id: weatherC
        WCard {
            Component.onCompleted: Weather.users++
            Component.onDestruction: Weather.users--
            editing: col.editing
            clickable: !col.editing && col.showButtons
            onClicked: Shell.open("w-clima")
            RowLayout {
                Layout.fillWidth: true
                spacing: 16
                Rectangle {
                    Layout.preferredWidth: 52; Layout.preferredHeight: 52
                    radius: Theme.panelRadius
                    color: Qt.alpha(Theme.p, 0.16)
                    Icon { anchors.centerIn: parent; name: Weather.icon; size: 32; stroke: 1.5; color: Theme.p }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 0
                    Txt { text: Weather.ready ? Math.round(Weather.temp) + "°" : "—"; size: 28; weight: Font.Medium; tabular: true }
                    Txt {
                        Layout.fillWidth: true
                        text: Weather.ready ? [Weather.city, Weather.desc].filter(s => s).join(" · ") : (Weather.err || "Buscando el tiempo…")
                        muted: true
                        size: Weather.ready ? 12.5 : 11.5
                        wrapMode: Weather.ready ? Text.NoWrap : Text.WordWrap
                        elide: Weather.ready ? Text.ElideRight : Text.ElideNone
                    }
                }
                Row {
                    spacing: 8
                    visible: Weather.days.length > 0
                    Repeater {
                        model: Weather.days
                        delegate: Column {
                            required property var modelData
                            spacing: 2
                            Txt { anchors.horizontalCenter: parent.horizontalCenter; text: parent.modelData.d; size: 11; muted: true }
                            Icon { anchors.horizontalCenter: parent.horizontalCenter; name: Weather.iconFor(parent.modelData.code, true); size: 14; color: Theme.tv }
                            Txt { anchors.horizontalCenter: parent.horizontalCenter; text: parent.modelData.max + "°"; size: 11; tabular: true }
                        }
                    }
                }
            }
        }
    }

    Component {
        id: printerC
        WCard {
            Component.onCompleted: Printer.users++
            Component.onDestruction: Printer.users--
            editing: col.editing
            title: "Impresora 3D"
            icon: "printer"
            actions: Txt { text: Printer.online ? Printer.brand : Printer.configured ? "sin conexión" : ""; size: 11; muted: true }
            // Sin configurar
            ColumnLayout {
                visible: !Printer.configured
                Layout.fillWidth: true
                spacing: 8
                Txt { text: "Configura tu impresora en Ajustes"; muted: true; size: 12 }
                WBtn { text: "Abrir Ajustes"; icon: "settings"; onClicked: Shell.open("ajustesapp", "escritorio#Impresora 3D") }
            }
            // Sin conexión
            Txt {
                visible: Printer.configured && !Printer.online
                Layout.fillWidth: true
                text: Printer.err || "Conectando con " + Printer.url + "…"
                muted: true; size: 12
            }
            RowLayout {
                visible: Printer.online
                Layout.fillWidth: true
                spacing: 12
                Rectangle {
                    Layout.preferredWidth: 96; Layout.preferredHeight: 72
                    radius: Theme.r(6)
                    color: "#20242B"
                    clip: true
                    // Dibujo de la pieza si no hay cámara
                    Rectangle { visible: cam.status !== Image.Ready; x: 14; width: parent.width - 28; y: parent.height - 14; height: 4; color: "#565D69" }
                    Rectangle {
                        visible: cam.status !== Image.Ready
                        x: 34; width: 28; y: parent.height - 14 - height
                        height: Math.max(2, 44 * Printer.progress)
                        color: Theme.p; opacity: 0.85
                    }
                    Image {
                        id: cam
                        anchors.fill: parent
                        fillMode: Image.PreserveAspectCrop
                        source: Printer.camUrl
                        cache: false
                        asynchronous: true
                        visible: status === Image.Ready
                    }
                    Txt { x: 4; y: 3; text: "● cámara"; size: 9; color: "#FFFFFF"; opacity: 0.8 }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 4
                    Txt { Layout.fillWidth: true; text: Printer.file || Printer.stateText; weight: Font.Medium }
                    Txt {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap; elide: Text.ElideNone; maximumLineCount: 2
                        text: Printer.busy
                            ? [Math.round(Printer.progress * 100) + " %", Printer.layers ? "capa " + Printer.layer + "/" + Printer.layers : "",
                               Printer.left >= 0 ? "quedan " + Printer.dur(Printer.left) : "", Printer.state === "paused" ? "en pausa" : ""].filter(s => s).join(" · ")
                            : Printer.stateText
                        size: 11.5; muted: true; tabular: true
                    }
                    Txt {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap; elide: Text.ElideNone; maximumLineCount: 2
                        visible: !isNaN(Printer.nozzle)
                        text: "Boquilla " + Math.round(Printer.nozzle) + "°/" + Math.round(Printer.nozzleTarget)
                            + (isNaN(Printer.bed) ? "" : " · Cama " + Math.round(Printer.bed) + "°/" + Math.round(Printer.bedTarget))
                        size: 11.5; muted: true; tabular: true
                    }
                }
            }
            Rectangle {
                visible: Printer.online
                Layout.fillWidth: true
                Layout.preferredHeight: 6
                radius: Theme.r(3)
                color: Theme.fill2
                Progress { anchors.fill: parent; value: Printer.progress; period: 5000; busy: Printer.state === "printing"; track: "transparent" }
            }
            RowLayout {
                visible: Printer.online
                Layout.fillWidth: true
                spacing: 8
                WBtn {
                    enabled: Printer.busy
                    opacity: enabled ? 1 : 0.5
                    text: Printer.state === "paused" ? "Reanudar" : "Pausar"
                    onClicked: Printer.state === "paused" ? Printer.resume() : Printer.pause()
                }
                WBtn {
                    readonly property var slicer: DesktopEntries.heuristicLookup("OrcaSlicer") ?? DesktopEntries.heuristicLookup("orca-slicer")
                                                ?? DesktopEntries.heuristicLookup("PrusaSlicer") ?? DesktopEntries.heuristicLookup("Cura")
                    text: slicer ? "Abrir " + slicer.name : "Abrir panel web"
                    onClicked: { if (slicer) slicer.execute(); else Printer.openWeb(); col.closeRequested(); }
                }
            }
        }
    }

    Component {
        id: systemC
        WCard {
            Component.onCompleted: SysStats.users++
            Component.onDestruction: SysStats.users--
            editing: col.editing
            spacing: 8
            title: "Sistema"
            icon: "cpu"
            WMeter {
                label: "CPU"; value: SysStats.cpu / 100
                text: Math.round(SysStats.cpu) + " %" + (SysStats.cpuTemp > 0 ? " · " + Math.round(SysStats.cpuTemp) + " °C" : "")
            }
            WMeter {
                visible: SysStats.gpu >= 0
                label: "GPU"; value: SysStats.gpu / 100
                text: Math.round(SysStats.gpu) + " %" + (SysStats.gpuTemp > 0 ? " · " + Math.round(SysStats.gpuTemp) + " °C" : "")
            }
            WMeter {
                label: "RAM"; value: SysStats.memTotal ? SysStats.memUsed / SysStats.memTotal : 0
                barColor: Theme.ter
                text: SysStats.gb(SysStats.memUsed) + " / " + Math.round(SysStats.memTotal / 1073741824) + " GB"
            }
            WMeter {
                label: "Disco"; value: SysStats.diskTotal ? SysStats.diskUsed / SysStats.diskTotal : 0
                barColor: Theme.tv
                text: Math.round(SysStats.diskUsed / 1e9) + " / " + Math.round(SysStats.diskTotal / 1e9) + " GB"
            }
        }
    }

    Component {
        id: agendaC
        WCard {
            editing: col.editing
            spacing: 4
            title: "Agenda"
            icon: "calendar"
            Txt { text: Time.hhmm; size: 34; weight: Font.Medium; tabular: true }
            Txt { text: Time.longDate.charAt(0).toUpperCase() + Time.longDate.slice(1); muted: true }
            WBtn { Layout.topMargin: 8; text: "Abrir agenda"; icon: "calendar"; onClicked: { col.closeRequested(); Shell.open("agenda"); } }
        }
    }

    Component { id: monthC; WMonth { editing: col.editing } }
    Component { id: nextC; WNext { editing: col.editing } }
    Component { id: zonesC; WZones { editing: col.editing } }
    Component { id: calcC; WCalc { editing: col.editing } }
    Component { id: sudokuC; WSudoku { editing: col.editing } }
    Component { id: puzzleC; WPuzzle { editing: col.editing } }
    Component { id: mazeC; WMaze { editing: col.editing } }
    Component { id: clockC; WClock { editing: col.editing } }
    Component { id: monitorC; WMonitor { editing: col.editing } }
    Component { id: procsC; WProcs { editing: col.editing } }
    Component { id: volumeC; WVolume { editing: col.editing } }
    Component { id: tasksC; WTasks { editing: col.editing } }
    Component { id: timerC; WTimer { editing: col.editing } }
    Component { id: g2048C; W2048 { editing: col.editing } }
    Component { id: memoryC; WMemory { editing: col.editing } }

    Component {
        id: pomoC
        WCard {
            editing: col.editing
            title: "Pomodoro"
            icon: "clock"
            actions: Txt { text: Pomodoro.label + (Pomodoro.done ? " · ronda " + (Pomodoro.done + 1) : ""); muted: true; size: 11 }
            Txt { Layout.alignment: Qt.AlignHCenter; text: Pomodoro.time; size: 40; weight: Font.Medium; tabular: true }
            Progress {
                Layout.fillWidth: true; Layout.preferredHeight: 6
                value: Pomodoro.progress
                period: 1000            // avanza segundo a segundo, sin saltos
                busy: false
                track: Theme.fill2
                color: Pomodoro.mode === "foco" ? Theme.p : Theme.ter
            }
            RowLayout {
                Layout.fillWidth: true
                spacing: 8
                WBtn { text: Pomodoro.running ? "Pausar" : "Empezar"; icon: Pomodoro.running ? "pause" : "play"; onClicked: Pomodoro.toggle() }
                WBtn { text: "Reiniciar"; icon: "restart"; onClicked: Pomodoro.reset() }
            }
        }
    }

    Component {
        id: notesC
        WCard {
            editing: col.editing
            title: "Notas"
            icon: "edit"
            NotesBox { Layout.fillWidth: true; Layout.preferredHeight: implicitHeight }
        }
    }

    Component { id: mediaC; WMedia { editing: col.editing } }
    Component { id: galleryC; WGallery { editing: col.editing } }

    Component {
        id: netC
        WCard {
            editing: col.editing
            RowLayout {
                Layout.fillWidth: true
                spacing: 12
                Rectangle {
                    Layout.preferredWidth: 34; Layout.preferredHeight: 34; radius: Theme.r(9)
                    color: Net.connected ? Theme.p : Theme.s4
                    Icon { anchors.centerIn: parent; name: Net.type === "ethernet" ? "globe" : "wifi"; size: 16; color: Net.connected ? Theme.pText : Theme.t }
                }
                ColumnLayout {
                    Layout.fillWidth: true
                    spacing: 1
                    Txt { text: Net.connected ? (Net.type === "ethernet" ? "Cable" : Net.ssid || "Wi-Fi") : "Sin conexión"; weight: Font.DemiBold }
                    Txt { text: Net.connected ? (Net.type === "wifi" ? "Señal " + Net.signal + " %" : "Conectado") : (Net.wifiEnabled ? "Wi-Fi activado" : "Wi-Fi desactivado"); muted: true; size: 11.5 }
                }
                WBtn { Layout.fillWidth: false; text: "Redes"; onClicked: { col.closeRequested(); Shell.open("ajustes", "wifi"); } }
            }
        }
    }
}
