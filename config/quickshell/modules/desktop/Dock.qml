// Dock en un borde de la pantalla (side: WinMode.dockSide, ajuste "dockPos"): vertical a la izquierda o a la derecha,
// horizontal abajo o arriba (una ventana por pantalla; lo crea Desktop.qml). Del borde le separa el mismo hueco que a
// las ventanas y a la barra flotante (Settings.dockGap = gapsOut). Esquinas, fondo y filo siguen el tema (el redondeo de
// las ventanas, el cristal de la barra); iconos de 32 px.
// Se ve donde las ventanas flotan
// (modo flotante, o un espacio con la excepción de los ajustes rápidos) y en todos con "dockInTiling".
// Comportamiento ("dockBehavior", Ajustes › Escritorio y gestos › Dock):
//   "fijo"         siempre visible y reserva su franja (las ventanas maximizadas se quedan a su lado)
//   "auto"         escondido; aparece al llevar el cursor a su borde
//   "inteligente"  (por defecto) esquiva las ventanas: se aparta cuando una ventana pasa por su zona y vuelve
//                  cuando queda libre (WinMode.covered); en un espacio en mosaico reserva su sitio salvo con una
//                  ventana maximizada / a pantalla completa
//   "esquivar"     se aparta en cuanto cualquier ventana (también del mosaico) ocupa su zona (WinMode.coveredAll)
//                  y vuelve al quedar libre
// Los dos que esquivan vuelven tras un momento libre (backDelay), así una ventana arrastrada por encima no lo hace
// parpadear; con el cursor en su borde aparece siempre.
// "dockOnTop": siempre a la vista por encima de las ventanas, sin apartarse ni reservar su franja (manda sobre
// dockBehavior); en la capa Top, así una ventana a pantalla completa (vídeo, juegos) sí lo tapa.
// Apps: las fijadas ("dockApps") y las abiertas, con un punto por ventana (alargado = la activa, apagado =
// minimizada; la activa además con un velo de su color). Clic: ir a la app · en la activa: minimizarla · en una
// minimizada: traerla al espacio actual · clic central: nueva ventana · rueda: pasar por sus ventanas · arrastrar una
// fijada: cambiarla de sitio · clic derecho: DockMenu.qml (con la lista de ventanas si tiene varias). Al abrir una
// app su icono late hasta que sale la ventana.
import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import "../.."
import "../../components"
import "../../services"

PanelWindow {
    id: dockWin
    required property var desk          // Desktop.qml (dockItems, activate, launch, togglePin)
    property bool shown: false          // hay dock en el espacio activo de esta pantalla
    property int wsId: -1
    property string side: "izquierda"   // "izquierda" · "derecha" (vertical) · "abajo" · "arriba" (horizontal)
    readonly property bool horiz: side === "abajo" || side === "arriba"
    readonly property int gap: Settings.dockGap
    // ---------- medidas (como el dock de macOS) ----------
    readonly property int icon: 32                       // icono en reposo
    readonly property int pad: 6                         // hacia dentro y en las puntas
    readonly property int edgePad: 9                     // hacia el borde de la pantalla: ahí va el punto de las abiertas
    readonly property int thick: icon + pad + edgePad    // grosor del dock (47; Desktop.qml › dockFree lo repite)
    readonly property int space: 8                       // entre iconos
    readonly property int step: icon + space             // lo que ocupa cada icono en reposo
    readonly property int sepGap: 12                     // aire de más alrededor de un separador
    // El redondeo de las ventanas (tema o Ajustes › Apariencia); lo de dentro, concéntrico y nunca más curvo que el dock
    readonly property real radius: Settings.get("rounding", null) ?? Theme.winRadius
    readonly property real tileRadius: Math.min(radius, Theme.inner(radius, pad))
    // Ampliación: el icono bajo el cursor crece hasta ×magMax y sus vecinos menos, hasta magReach iconos de distancia;
    // crecen hacia fuera de la pantalla y el dock se alarga. Se calcula sobre las posiciones en reposo (no las ampliadas),
    // así no tiembla. Se apaga al arrastrar, con el menú abierto y sin animaciones.
    readonly property real magMax: 1.55
    readonly property real magReach: 2.6
    readonly property int slots: desk.dockItems.length + 1                     // las apps y «Aplicaciones»
    readonly property int firstOpen: desk.pinned.length > 0 && desk.pinned.length < desk.dockItems.length ? desk.pinned.length : -1
    function hasSep(i: int): bool { return i === firstOpen || (i === slots - 1 && slots > 1); }
    function sepsBefore(i: int): int { return (firstOpen > 0 && i >= firstOpen ? 1 : 0) + (i >= slots - 1 && slots > 1 ? 1 : 0); }
    readonly property real baseLen: slots * step + sepsBefore(slots - 1) * sepGap
    // centro en reposo del elemento i, medido desde el principio de la fila de iconos
    function baseCenter(i: int): real { return i * step + sepsBefore(i) * sepGap + step / 2; }
    // encima de un icono (lo dicen sus MouseArea: el HoverHandler de la ventana pierde el «encima» sobre ellos); al pasar
    // de uno al siguiente no se apaga (magHold)
    readonly property bool magOn: (hover >= 0 || magHold.running) && revealed && !menuOpen && dragFrom < 0 && !Theme.still
    onHoverChanged: if (hover < 0) magHold.restart()
    Timer { id: magHold; interval: 140 }
    function track(area, e): void { const p = area.mapToItem(full, e.x, e.y); cursorAlong = horiz ? p.x : p.y; }
    property real magT: magOn ? 1 : 0
    Behavior on magT { NumberAnimation { duration: Theme.ms(180); easing.type: Easing.OutCubic } }
    property real cursorAlong: 0
    function mag(i: int): real {
        if (magT <= 0) return 1;
        const c = (horiz ? width : height) / 2 - baseLen / 2 + baseCenter(i);
        const d = Math.abs(cursorAlong - c) / step;
        return d >= magReach ? 1 : 1 + (magMax - 1) * magT * (Math.cos(Math.PI * d / magReach) + 1) / 2;
    }
    // lo que sale el icono ampliado por fuera del dock (para la entrada del ratón)
    readonly property real overflow: icon * (magMax - 1) * magT

    readonly property string behavior: { const b = Settings.get("dockBehavior", "inteligente"); return ["fijo", "auto", "inteligente", "esquivar"].includes(b) ? b : "inteligente"; }
    readonly property bool onTop: Settings.get("dockOnTop", false) === true
    readonly property string monName: screen?.name ?? ""
    // Zona del dock en coordenadas globales (para saber si una ventana la tapa), con 8 px de margen
    readonly property var zone: {
        HyprClients.refreshes;
        const m = HyprClients.monitorByName(monName);
        if (!m) return null;
        const L = HyprClients.logical(m), r = m.reserved ?? [0, 0, 0, 0];
        // Con el dock fijo, la franja reservada de su lado ya incluye la suya
        const own = behavior === "fijo" && !onTop;
        if (horiz) {
            const w = L.w - r[0] - r[2], x = L.x + r[0] + (w - dock.width) / 2 - 8, h = gap + dock.height + 8;
            return side === "abajo" ? { x: x, y: L.y + L.h - (own ? 0 : r[3]) - h, w: dock.width + 16, h: h }
                                    : { x: x, y: L.y + (own ? 0 : r[1]), w: dock.width + 16, h: h };
        }
        const top = L.y + r[1], hh = L.h - r[1] - r[3], w = gap + dock.width + 8;
        return side === "izquierda" ? { x: L.x + (own ? 0 : r[0]), y: top + (hh - dock.height) / 2 - 8, w: w, h: dock.height + 16 }
                                    : { x: L.x + L.w - (own ? 0 : r[2]) - w, y: top + (hh - dock.height) / 2 - 8, w: w, h: dock.height + 16 };
    }
    readonly property bool covered: !onTop && shown && (behavior === "inteligente" && WinMode.covered(monName, zone) || behavior === "esquivar" && WinMode.coveredAll(monName, zone))
    readonly property bool reserve: { WinMode.overrides; WinMode.mode;
        return shown && !onTop && behavior === "fijo"; }
    property bool menuOpen: false
    property var menuItem: null
    property int menuIndex: -1
    readonly property bool dodges: behavior === "inteligente" || behavior === "esquivar"
    // se oculta al instante; vuelve cuando la zona lleva un momento libre
    property bool settled: true
    onCoveredChanged: { settled = false; if (!covered) backDelay.restart(); }
    Timer { id: backDelay; interval: 400; onTriggered: dockWin.settled = true }
    readonly property bool revealed: shown && (onTop || behavior === "fijo" || (dodges && !covered && settled)
                                               || hov.hovered || hover >= 0 || hideDelay.running || menuOpen)

    visible: shown || fade.running || slide.running || slideY.running
    color: "transparent"
    WlrLayershell.layer: behavior === "fijo" || onTop ? WlrLayer.Top : WlrLayer.Overlay
    WlrLayershell.namespace: "hq-dock"
    exclusionMode: ExclusionMode.Normal
    // Reserva hasta el filo del dock: Hyprland añade gaps_out, así que las ventanas quedan a la misma distancia de él que
    // de la barra
    exclusiveZone: reserve ? gap + thick : 0
    anchors { top: side !== "abajo"; bottom: side !== "arriba"; left: side !== "derecha"; right: side !== "izquierda" }
    // Sitio para el menú y el nombre: al lado del dock vertical, hacia el centro del horizontal
    implicitWidth: horiz ? 0 : gap + thick + 8 + 230
    implicitHeight: horiz ? gap + thick + 8 + 240 : 0
    // Entrada: el dock (o una franja de 2 px en el borde si está escondido); con el menú abierto, toda la ventana
    mask: Region { item: dockWin.menuOpen ? full : dockWin.revealed ? hitDock : strip }

    property int hover: -1
    // arrastrando una fijada: de dónde sale y dónde caería (las de en medio se apartan para hacerle sitio)
    property int dragFrom: -1
    property int dragTo: -1

    Item { id: full; anchors.fill: parent }
    Item {
        id: strip
        x: dockWin.side === "derecha" ? parent.width - 2 : 0
        y: dockWin.side === "abajo" ? parent.height - 2 : 0
        width: dockWin.horiz ? parent.width : 2
        height: dockWin.horiz ? 2 : parent.height
    }
    // el dock, el hueco hasta el borde y, ampliado, lo que sobresalen sus iconos
    Item {
        id: hitDock
        x: dockWin.horiz ? dock.x : dockWin.side === "izquierda" ? 0 : dock.x - dockWin.overflow
        y: !dockWin.horiz ? dock.y : dockWin.side === "arriba" ? 0 : dock.y - dockWin.overflow
        width: dockWin.horiz ? dock.width : (dockWin.side === "izquierda" ? dock.x + dock.width : parent.width - dock.x) + dockWin.overflow
        height: !dockWin.horiz ? dock.height : (dockWin.side === "arriba" ? dock.y + dock.height : parent.height - dock.y) + dockWin.overflow
    }
    // Con el menú abierto: clic fuera de él (en esta ventana o en otra) lo cierra
    MouseArea { anchors.fill: parent; enabled: dockWin.menuOpen; acceptedButtons: Qt.AllButtons; onClicked: dockWin.menuOpen = false }
    HyprlandFocusGrab { windows: [dockWin]; active: dockWin.menuOpen; onCleared: dockWin.menuOpen = false }
    onShownChanged: if (!shown) menuOpen = false
    function openMenu(i: int): void {
        const d = desk.dockItems[i];
        if (!d || !shown) return;
        menuItem = d; menuIndex = i;
        menuOpen = true;
    }
    Connections {
        target: dockWin.desk
        function onMenuRequested(i) { if (Hyprland.focusedMonitor?.name === dockWin.monName) dockWin.openMenu(i); }
    }

    Item {
        anchors.fill: parent
        HoverHandler {
            id: hov
            onHoveredChanged: if (!hovered && dockWin.behavior !== "fijo") hideDelay.restart()
        }
    }
    Timer { id: hideDelay; interval: 700 }

    // El fondo: la superficie del tema, con las esquinas de las ventanas. Los iconos van dentro pero sin recortar: al ampliarse
    // sobresalen hacia fuera de la pantalla, como en macOS
    Glass {
        id: dock
        x: dockWin.horiz ? (parent.width - width) / 2 : dockWin.side === "izquierda" ? dockWin.gap : parent.width - dockWin.gap - width
        y: !dockWin.horiz ? (parent.height - height) / 2 : dockWin.side === "arriba" ? dockWin.gap : parent.height - dockWin.gap - height
        width: dockWin.horiz ? dockCol.implicitWidth + dockWin.pad * 2 : dockWin.thick
        height: dockWin.horiz ? dockWin.thick : dockCol.implicitHeight + dockWin.pad * 2
        radius: dockWin.radius
        kind: "panel"
        // Como las píldoras de la barra: con cristal, sin trazo (el filo lo da el propio vidrio)
        showBorder: !Theme.glassy
        opacity: dockWin.shown ? 1 : 0
        Behavior on opacity { NumberAnimation { id: fade; duration: Theme.dur; easing.type: Easing.BezierSpline; easing.bezierCurve: Theme.ease } }
        transform: Translate {
            // escondido: fuera por su borde, también la sombra y lo que sobresalga
            x: dockWin.revealed || dockWin.horiz ? 0 : (dockWin.side === "izquierda" ? -1 : 1) * (dockWin.gap + dock.width + dockWin.overflow + 32)
            y: dockWin.revealed || !dockWin.horiz ? 0 : (dockWin.side === "arriba" ? -1 : 1) * (dockWin.gap + dock.height + dockWin.overflow + 32)
            Behavior on x { NumberAnimation { id: slide; duration: Theme.still ? 0 : Theme.durIn; easing.type: Easing.OutCubic } }
            Behavior on y { NumberAnimation { id: slideY; duration: Theme.still ? 0 : Theme.durIn; easing.type: Easing.OutCubic } }
        }

        Grid {
            id: dockCol
            anchors.centerIn: parent
            columns: dockWin.horiz ? 99 : 1     // una fila (abajo / arriba) o una columna (izquierda / derecha)
            spacing: 0                          // el aire va dentro de cada elemento (space), así la ampliación cuadra
            Repeater {
                id: rep
                model: dockWin.desk.dockItems
                delegate: DockIcon {
                    id: di
                    win: dockWin
                    required property var modelData
                    required property int index
                    readonly property var wins: modelData.wins
                    readonly property bool allMin: wins.length > 0 && wins.every(w => WinMode.isMin(w))
                    readonly property string name: modelData.entry?.name ?? HyprClients.appName(modelData.cls)
                    // abriéndose (Desktop.launch): rebota hasta que sale su ventana
                    starting: dockWin.desk.launchingId === modelData.id && wins.length === 0
                    slot: index
                    running: wins.length > 0
                    dim: allMin
                    pressed: dma.pressed && !dma.dragging
                    letter: name.charAt(0).toUpperCase()
                    source: modelData.entry?.icon ? HyprClients.entryIcon(modelData.entry.icon) : HyprClients.iconFor(modelData.cls)
                    tone: index % 3
                    // arrastrar una fijada: se desplaza «off» por el eje del dock y al soltar cambia de sitio
                    property real off: 0
                    readonly property bool dragging: dma.dragging
                    readonly property real shift: dragging || dockWin.dragFrom < 0 ? off
                        : index > dockWin.dragFrom && index <= dockWin.dragTo ? -dockWin.step
                        : index < dockWin.dragFrom && index >= dockWin.dragTo ? dockWin.step : 0
                    lift: dragging ? 1.12 : 1
                    z: dragging ? 10 : 0
                    transform: Translate {
                        x: dockWin.horiz ? di.shift : 0; y: dockWin.horiz ? 0 : di.shift
                        Behavior on x { enabled: !di.dragging; NumberAnimation { duration: Theme.durShort; easing.type: Easing.OutCubic } }
                        Behavior on y { enabled: !di.dragging; NumberAnimation { duration: Theme.durShort; easing.type: Easing.OutCubic } }
                    }
                    MouseArea {
                        id: dma
                        // el elemento y lo que sobresale su icono ampliado
                        x: dockWin.horiz ? 0 : dockWin.side === "izquierda" ? 0 : Math.min(0, di.iconX)
                        y: !dockWin.horiz ? 0 : dockWin.side === "arriba" ? 0 : Math.min(0, di.iconY)
                        width: dockWin.horiz ? di.width : Math.max(di.width, dockWin.side === "izquierda" ? di.iconX + di.size : di.width - di.iconX)
                        height: !dockWin.horiz ? di.height : Math.max(di.height, dockWin.side === "arriba" ? di.iconY + di.size : di.height - di.iconY)
                        hoverEnabled: true
                        acceptedButtons: Qt.LeftButton | Qt.MiddleButton | Qt.RightButton
                        property real start: 0
                        property bool dragging: false
                        property bool dragged: false          // el clic que llega tras soltar un arrastre no abre la app
                        // en coordenadas de la ventana: la fila de iconos se recoloca al recogerse la ampliación
                        function along(e): real { const p = mapToItem(full, e.x, e.y); return dockWin.horiz ? p.x : p.y; }
                        onContainsMouseChanged: dockWin.hover = containsMouse ? di.index : (dockWin.hover === di.index ? -1 : dockWin.hover)
                        onPressed: e => { start = along(e); dragged = false; }
                        onPositionChanged: e => {
                            dockWin.track(dma, e);
                            if (!pressed || !(pressedButtons & Qt.LeftButton) || !di.modelData.pinned) return;
                            const d = along(e) - start;
                            if (!dragging && Math.abs(d) > 8) { dragging = true; dockWin.hover = -1; }
                            if (dragging) {
                                // sin salirse de las fijadas
                                const n = dockWin.desk.pinned.length;
                                di.off = Math.max(-di.index * dockWin.step, Math.min((n - 1 - di.index) * dockWin.step, d));
                                dockWin.dragFrom = di.index;
                                dockWin.dragTo = di.index + Math.round(di.off / dockWin.step);
                            }
                        }
                        onReleased: {
                            if (!dragging) return;
                            const to = di.index + Math.round(di.off / dockWin.step);
                            dragging = false; dragged = true;
                            di.off = 0; dockWin.dragFrom = -1;
                            if (to !== di.index) DockPins.move(di.index, to);
                        }
                        onCanceled: { dragging = false; di.off = 0; dockWin.dragFrom = -1; }
                        // rueda: la siguiente o la anterior de sus ventanas
                        onWheel: w => { if (w.angleDelta.y !== 0) dockWin.desk.cycle(di.modelData, w.angleDelta.y < 0 ? 1 : -1); }
                        onClicked: e => {
                            if (dragged) return;
                            if (e.button === Qt.MiddleButton) dockWin.desk.launch(di.modelData);
                            else if (e.button === Qt.RightButton) dockWin.openMenu(di.index);
                            else dockWin.desk.activate(di.modelData);
                        }
                    }
                }
            }
            // «Aplicaciones»: una rejilla monocroma, sin el peso visual de un icono de aplicación más
            DockIcon {
                id: appsBtn
                win: dockWin
                slot: dockWin.slots - 1
                pressed: allMa.pressed
                hovered: allMa.containsMouse
                launcher: true
                MouseArea {
                    id: allMa
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onContainsMouseChanged: dockWin.hover = containsMouse ? 999 : (dockWin.hover === 999 ? -1 : dockWin.hover)
                    onPositionChanged: e => dockWin.track(allMa, e)
                    onClicked: Shell.open("spotlight", "mode:apps")
                }
            }
        }
    }

    // Un icono del dock: su hueco (crece con la ampliación), el icono pegado al lado del borde de la pantalla, el punto
    // de «abierta» entre el icono y el borde, el separador (si empieza grupo), el rebote al abrir y el oscurecido al pulsar
    component DockIcon: Item {
        id: cell
        required property var win             // el dock (una componente en línea no ve los id de fuera)
        property int slot: 0
        property bool running: false
        property bool dim: false              // todas sus ventanas minimizadas: el punto, apagado
        property bool pressed: false
        property bool hovered: false
        property bool starting: false
        property bool launcher: false
        property string source: ""
        property string letter: ""
        property int tone: 0
        property real lift: 1                 // arrastrándola, un poco más grande
        readonly property bool sep: cell.win.hasSep(slot)
        readonly property real size: cell.win.icon * cell.win.mag(slot) * lift
        readonly property real lead: cell.win.space / 2 + (sep ? cell.win.sepGap : 0)
        // hacia fuera de la pantalla: + a la izquierda / arriba del dock, − a la derecha / abajo
        readonly property int outward: cell.win.side === "izquierda" || cell.win.side === "arriba" ? 1 : -1
        readonly property real iconX: cell.win.horiz ? lead + (cell.win.icon * cell.win.mag(slot) - size) / 2
                                    : cell.win.side === "izquierda" ? cell.win.edgePad : cell.win.thick - cell.win.edgePad - size
        readonly property real iconY: !cell.win.horiz ? lead + (cell.win.icon * cell.win.mag(slot) - size) / 2
                                    : cell.win.side === "arriba" ? cell.win.edgePad : cell.win.thick - cell.win.edgePad - size
        width: cell.win.horiz ? cell.win.icon * cell.win.mag(slot) + cell.win.space + (sep ? cell.win.sepGap : 0) : cell.win.thick
        height: cell.win.horiz ? cell.win.thick : cell.win.icon * cell.win.mag(slot) + cell.win.space + (sep ? cell.win.sepGap : 0)

        // separador: una raya fina centrada en su aire
        Rectangle {
            visible: cell.sep
            x: cell.win.horiz ? (cell.win.sepGap + cell.win.space / 2) / 2 : (cell.win.thick - width) / 2
            y: cell.win.horiz ? (cell.win.thick - height) / 2 : (cell.win.sepGap + cell.win.space / 2) / 2
            width: cell.win.horiz ? 1 : cell.win.thick * 0.5; height: cell.win.horiz ? cell.win.thick * 0.5 : 1
            color: Theme.ov
        }

        // rebote al abrir: sube y baja hacia fuera de la pantalla hasta que sale su ventana
        property real bounce: 0
        SequentialAnimation {
            running: cell.starting && !Theme.still
            loops: Animation.Infinite
            onRunningChanged: if (!running) cell.bounce = 0
            NumberAnimation { target: cell; property: "bounce"; to: 16; duration: 260; easing.type: Easing.OutQuad }
            NumberAnimation { target: cell; property: "bounce"; to: 0; duration: 260; easing.type: Easing.InQuad }
            PauseAnimation { duration: 220 }
        }

        Item {
            id: art
            x: cell.iconX + (cell.win.horiz ? 0 : cell.outward * cell.bounce)
            y: cell.iconY + (cell.win.horiz ? cell.outward * cell.bounce : 0)
            width: cell.size; height: cell.size
            // al pulsar se oscurece, como en macOS (solo entonces se compone en una capa)
            layer.enabled: cell.pressed
            layer.effect: MultiEffect { brightness: -0.35 }
            Image {
                id: img
                anchors.fill: parent
                visible: !cell.launcher && status === Image.Ready
                source: cell.launcher ? "" : cell.source
                sourceSize: Qt.size(144, 144)       // nítido también ampliado y en pantallas con escala
                asynchronous: true
                smooth: true; mipmap: true
            }
            // sin icono: un icono dibujado con la inicial
            Rectangle {
                anchors.fill: parent
                visible: !cell.launcher && !img.visible
                radius: cell.win.tileRadius
                color: cell.tone === 0 ? Theme.pc : cell.tone === 1 ? Theme.s4 : Theme.sc
                Txt {
                    anchors.centerIn: parent
                    text: cell.letter
                    size: cell.size * 0.42; weight: Font.DemiBold
                    color: cell.tone === 0 ? Theme.pcText : cell.tone === 1 ? Theme.t : Theme.scText
                }
            }
            // «Aplicaciones»: rejilla monocroma y fondo transparente; solo un velo discreto al pasar el cursor
            Rectangle {
                anchors.fill: parent
                visible: cell.launcher
                radius: cell.win.tileRadius
                color: cell.hovered ? Theme.fill2 : "transparent"
                Behavior on color { ColorAnimation { duration: Theme.durShort } }
                Icon {
                    anchors.centerIn: parent
                    name: "apps"
                    size: cell.size * 0.58
                    color: cell.hovered ? Theme.t : Theme.tv
                }
            }
        }

        // punto de «abierta»: entre el icono y el borde de la pantalla
        Rectangle {
            visible: cell.running
            width: 4; height: 4; radius: 2
            x: cell.win.horiz ? cell.lead + cell.win.icon * cell.win.mag(cell.slot) / 2 - 2
                             : cell.win.side === "izquierda" ? (cell.win.edgePad - width) / 2 : cell.win.thick - (cell.win.edgePad + width) / 2
            y: !cell.win.horiz ? cell.lead + cell.win.icon * cell.win.mag(cell.slot) / 2 - 2
                              : cell.win.side === "arriba" ? (cell.win.edgePad - height) / 2 : cell.win.thick - (cell.win.edgePad + height) / 2
            color: Theme.t
            opacity: cell.dim ? 0.35 : 0.85
            Behavior on opacity { NumberAnimation { duration: Theme.dur } }
        }
    }

    // Menú de la app (clic derecho); con el menú abierto no hay ampliación, así que vale la posición en reposo
    DockMenu {
        id: menu
        readonly property real at: dockWin.pad + dockWin.baseCenter(Math.max(0, dockWin.menuIndex))
        // vertical: a su lado (hacia el centro), con la primera acción a la altura del icono · horizontal: encima o
        // debajo (hacia el centro), centrado en el icono
        x: dockWin.horiz ? Math.max(8, Math.min(dockWin.width - width - 8, dock.x + at - width / 2))
                         : dockWin.side === "izquierda" ? dock.x + dock.width + 10 : dock.x - width - 10
        y: !dockWin.horiz ? Math.max(8, Math.min(dockWin.height - height - 8, dock.y + at - 45))
                          : dockWin.side === "abajo" ? dock.y - height - 10 : dock.y + dock.height + 10
        visible: dockWin.menuOpen && dockWin.revealed
        item: dockWin.menuItem
        desk: dockWin.desk
        onDone: dockWin.menuOpen = false
    }

    // Nombre de la app al pasar el cursor: una pastilla junto al icono ampliado, hacia el centro de la pantalla
    Rectangle {
        id: tipBox
        readonly property var cell: dockWin.hover === 999 ? appsBtn : dockWin.hover >= 0 ? rep.itemAt(dockWin.hover) : null
        readonly property var item: dockWin.hover >= 0 && dockWin.hover !== 999 ? dockWin.desk.dockItems[dockWin.hover] : null
        visible: opacity > 0
        opacity: cell && dockWin.revealed && !dockWin.menuOpen && dockWin.dragFrom < 0 ? 1 : 0
        Behavior on opacity { NumberAnimation { duration: Theme.ms(120) } }
        // centro del icono a lo largo del dock y su borde exterior (ampliado)
        readonly property real at: cell ? (dockWin.horiz ? dock.x + dockCol.x + cell.x + cell.iconX : dock.y + dockCol.y + cell.y + cell.iconY) + cell.size / 2 : 0
        readonly property real reach: cell ? cell.size + dockWin.edgePad + 10 : 0
        x: dockWin.horiz ? Math.max(4, Math.min(dockWin.width - width - 4, at - width / 2))
                         : dockWin.side === "izquierda" ? dock.x + reach : dock.x + dock.width - reach - width
        y: !dockWin.horiz ? at - height / 2
                          : dockWin.side === "abajo" ? dock.y + dock.height - reach - height : dock.y + reach
        width: tip.implicitWidth + 22
        height: 28
        radius: Theme.r(8)
        color: Theme.glassPopup
        border.width: 1
        border.color: Theme.border
        Txt {
            id: tip
            anchors.centerIn: parent
            size: 12.5
            text: dockWin.hover === 999 ? "Aplicaciones"
                : tipBox.item ? (tipBox.item.entry?.name ?? HyprClients.appName(tipBox.item.cls))
                                + (tipBox.item.wins.length > 1 ? "  ·  " + tipBox.item.wins.length : "") : ""
        }
    }
}
