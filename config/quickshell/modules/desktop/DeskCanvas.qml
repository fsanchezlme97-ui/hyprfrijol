// Lienzo del escritorio, uno por pantalla (lo crea Desktop.qml), en la capa inferior, debajo de las ventanas. Sus
// bloques (DeskTile.qml) se mueven a gusto sobre una grilla: el panel de iconos (hijo que pone Desktop.qml) y, con
// "deskWidgets", un bloque por widget de "deskWidgetsList" (los de Super + G, modules/widgets/WidgetColumn.qml).
// Cada widget está en una pantalla y, si se quiere, en un solo espacio (clic derecho, DeskMenu.qml): ajuste
// "deskWidgetsAt" = { widget: { mon, ws } }. Sin entrada, o con su pantalla desconectada: la principal, en todos.
// Sitios: ajuste "deskLayout" = { pantalla: { bloque: [columna, fila] } }. Sin sitio guardado, el panel va arriba a la
// izquierda y los widgets apilados en la esquina "deskWidgetsPos" (sup-der · sup-izq · inf-der · inf-izq).
// Tamaño de cada bloque: ajuste "deskScale" = { bloque: factor } (tirador de la esquina o menú).
// La grilla se ve solo mientras se arrastra; el resto del lienzo deja pasar el ratón.
// shortcut: cada widget está en un solo sitio, no se arrastra de una pantalla a otra (se mueve por el menú) y los
// bloques no se apartan entre sí (si uno crece, puede tapar al de abajo); subir a un ajuste por pantalla si hace falta.
import QtQuick
import Quickshell
import Quickshell.Wayland
import "../.."
import "../widgets"

PanelWindow {
    id: win
    property bool iconsShown: false     // panel de iconos a la vista (o desvaneciéndose)
    property bool widgetsShown: false   // widgets encendidos (cada lienzo enseña los suyos)
    property int wsId: -1               // espacio activo de la pantalla
    default property alias tiles: field.data

    readonly property int cell: 24
    readonly property int edge: 8       // la grilla empieza a este margen
    readonly property int widgetW: 332
    readonly property string monName: screen?.name ?? ""
    readonly property var saved: Settings.get("deskLayout", ({}))[monName] ?? ({})
    // el lado de los iconos ("deskIconsSide"): ahí sale el panel ordenado sin sitio guardado, y los clásicos
    readonly property bool iconsRight: Settings.get("deskIconsSide", "izquierda") === "derecha"
    property real classicW: 0           // ancho que ocupan los iconos clásicos en su lado (0 = apagados)
    readonly property var places: Settings.get("deskWidgetsAt", ({}))
    // Los de este lienzo, en texto: así el modelo solo cambia (y se rehacen los bloques) cuando cambia la lista
    readonly property string mine: {
        if (!widgetsShown) return "";
        const primary = (Shell.primaryScreen ?? Quickshell.screens[0])?.name ?? "";
        const names = Quickshell.screens.map(s => s.name);
        return (Settings.get("deskWidgetsList", ["calendario", "proxima", "zonas"]) ?? []).filter(k => {
            const at = places[k], own = at && names.includes(at.mon);
            return (own ? at.mon : primary) === monName && (!own || !at.ws || at.ws === wsId);
        }).join(",");
    }
    property string menuKey: ""
    property point menuAt
    function openMenu(key: string, p: point): void { if (key !== "iconos") { menuAt = p; menuKey = key; } }
    onMineChanged: menuKey = ""
    function setPlace(key: string, mon: string, ws: int): void {
        const all = Object.assign({}, places);
        all[key] = { mon: mon, ws: ws };
        Settings.set("deskWidgetsAt", all);
    }
    readonly property var shownTiles: Array.from(field.children).filter(c => c.isTile === true && c.visible)
    readonly property var dragged: shownTiles.find(t => t.dragging) ?? null

    function clamp(x: real, y: real, w: real, h: real): point {
        return Qt.point(Math.max(0, Math.min(x, field.width - w)), Math.max(0, Math.min(y, field.height - h)));
    }
    readonly property var scales: Settings.get("deskScale", ({}))
    function fitScale(v: real): real { return Math.max(0.6, Math.min(1.6, Math.round(v * 20) / 20)); }      // de 0,05 en 0,05
    function scaleOf(key: string): real { return fitScale(Number(scales[key]) || 1); }
    function setScale(key: string, k: real): void {
        const all = Object.assign({}, scales);
        all[key] = fitScale(k);
        Settings.set("deskScale", all);
    }
    // con algún bloque a otro tamaño, el texto se dibuja en vectorial (components/Txt.qml)
    readonly property bool textScaled: shownTiles.some(t => Math.abs(t.k - 1) > 0.001)
    function snap(v: real): int { return Math.max(0, Math.round((v - edge) / cell)); }
    function place(key: string, w: real, h: real): point {
        const c = saved[key] ?? (key === "iconos" ? (iconsRight ? [999, 0] : [0, 0]) : stacked[key]) ?? [0, 0];
        return clamp(edge + c[0] * cell, edge + c[1] * cell, w, h);
    }
    // Widgets sin sitio guardado: en columna desde su esquina, y otra columna al lado si no caben
    readonly property var stacked: {
        const pos = Settings.get("deskWidgetsPos", "sup-der"), out = {};
        const right = pos.endsWith("der"), bottom = pos.startsWith("inf");
        // dónde caen las columnas, de su esquina hacia dentro, saltando las que pisarían el panel de iconos
        const ix = iconsShown ? edge + (saved["iconos"]?.[0] ?? (iconsRight ? 999 : 0)) * cell : -1;
        const iconsAt = iconsShown ? Math.max(0, Math.min(ix, field.width - 368)) : -1;
        const columns = [];
        for (let n = 0; n < 12; n++) {
            const x = right ? field.width - edge - widgetW - n * (widgetW + 12) : edge + n * (widgetW + 12);
            if (x < 0 || x + widgetW > field.width) break;
            const underClassic = classicW > 0 && (iconsRight ? x + widgetW > field.width - classicW : x < classicW);
            if (!underClassic && (iconsAt < 0 || x + widgetW <= iconsAt || x >= iconsAt + 368)) columns.push(x);
        }
        if (!columns.length) columns.push(right ? Math.max(0, field.width - edge - widgetW) : edge);
        let column = 0, used = 0;
        for (let i = 0; i < widgets.count; i++) {
            const t = widgets.itemAt(i);
            if (!t || saved[t.key]) continue;
            if (used > 0 && used + t.height > field.height - 2 * edge) { column++; used = 0; }
            const x = columns[Math.min(column, columns.length - 1)];
            const y = bottom ? field.height - edge - used - t.height : edge + used;
            out[t.key] = [Math.max(0, Math.floor((x - edge) / cell)), Math.max(0, bottom ? Math.floor((y - edge) / cell) : Math.ceil((y - edge) / cell))];
            used += Math.ceil((t.height + 8) / cell) * cell;
        }
        return out;
    }
    // Al soltar se fijan también los demás donde están: así ninguno se recoloca solo al sacar uno de la pila
    function drop(tile): void {
        const m = Object.assign({}, saved);
        for (const t of shownTiles)
            if (t === tile || !m[t.key]) m[t.key] = [snap(t.x), snap(t.y)];
        const all = Object.assign({}, Settings.get("deskLayout", ({})));
        all[monName] = m;
        Settings.set("deskLayout", all);
    }

    visible: iconsShown || mine !== ""
    color: "transparent"
    WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.namespace: "hq-desk"
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    exclusionMode: ExclusionMode.Normal
    exclusiveZone: 0
    anchors { top: true; bottom: true; left: true; right: true }
    // Entrada: los bloques; mientras se arrastra uno o está el menú abierto, toda la ventana
    mask: Region { item: win.dragged || win.menuKey ? field : null; regions: regs.instances }
    Variants {
        id: regs
        model: win.shownTiles
        Region { required property var modelData; item: modelData }
    }

    Item {
        id: field
        anchors.fill: parent

        // La grilla y el hueco donde caerá el bloque
        Loader {
            anchors.fill: parent
            active: !!win.dragged
            sourceComponent: Item {
                Canvas {
                    anchors.fill: parent
                    onPaint: {
                        const g = getContext("2d");
                        g.reset();
                        g.fillStyle = Qt.alpha(Theme.p, 0.7);
                        for (let x = win.edge; x < width; x += win.cell)
                            for (let y = win.edge; y < height; y += win.cell) g.fillRect(x - 1, y - 1, 2, 2);
                    }
                }
                Rectangle {
                    readonly property var t: win.dragged
                    readonly property point to: t ? win.clamp(win.edge + win.snap(t.x) * win.cell, win.edge + win.snap(t.y) * win.cell, t.width, t.height) : Qt.point(0, 0)
                    x: to.x; y: to.y; width: t?.width ?? 0; height: t?.height ?? 0
                    radius: Theme.panelRadius
                    color: Qt.alpha(Theme.p, 0.15)
                    border.width: 1; border.color: Theme.p
                }
            }
        }

        // Un bloque por widget; solo existen (y sus servicios solo miden) mientras están a la vista
        Repeater {
            id: widgets
            model: win.mine ? win.mine.split(",") : []
            delegate: DeskTile {
                id: wt
                required property string modelData
                key: modelData
                canvas: win
                WidgetColumn {
                    width: win.widgetW
                    only: wt.modelData
                    showButtons: false
                }
            }
        }

        // Menú del widget; un clic fuera lo cierra
        MouseArea { anchors.fill: parent; z: 200; visible: win.menuKey !== ""; acceptedButtons: Qt.AllButtons; onPressed: win.menuKey = "" }
        DeskMenu {
            z: 201
            visible: win.menuKey !== ""
            key: win.menuKey
            canvas: win
            x: Math.max(0, Math.min(win.menuAt.x, field.width - width))
            y: Math.max(0, Math.min(win.menuAt.y, field.height - height))
            onDone: win.menuKey = ""
        }
    }
}
