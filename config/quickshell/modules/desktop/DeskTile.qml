// Un bloque movible del escritorio (DeskCanvas.qml): el panel de iconos o un widget. Se arrastra desde cualquier zona
// sin botones (lo de dentro conserva sus clics); al soltar encaja en la grilla y se recuerda su sitio. Con el cursor
// encima sale un tirador en la esquina para cambiarle el tamaño (0,6 a 1,6): se escala entero y el texto pasa a
// dibujarse en vectorial (DeskCanvas › textScaled), así no se emborrona.
import QtQuick
import "../.."

Item {
    id: tile
    required property string key         // "iconos" o el widget: con él se guarda el sitio (ajuste "deskLayout")
    required property var canvas
    readonly property bool isTile: true
    readonly property bool dragging: area.dragging
    default property alias content: holder.data
    property var dragPos: null
    readonly property point home: canvas.place(key, width, height)

    property real liveScale: 0          // mientras se tira de la esquina
    readonly property real k: liveScale || canvas.scaleOf(key)
    readonly property bool resizing: grip.pressed
    width: holder.childrenRect.width * k
    height: holder.childrenRect.height * k
    x: dragPos ? dragPos.x : home.x
    y: dragPos ? dragPos.y : home.y
    z: dragging || resizing ? 100 : 0
    scale: dragging ? 1.01 : 1

    // debajo del contenido: solo recibe lo que nadie de arriba usa
    MouseArea {
        id: area
        anchors.fill: parent
        preventStealing: true
        acceptedButtons: Qt.LeftButton | Qt.RightButton       // derecho: menú del widget (DeskMenu.qml)
        cursorShape: dragging ? Qt.ClosedHandCursor : Qt.OpenHandCursor
        property bool dragging: false
        property point from                // cursor y bloque al pulsar, en coordenadas del lienzo (no se mueven con él)
        property point at
        onPressed: e => {
            from = mapToItem(tile.parent, e.x, e.y); at = Qt.point(tile.x, tile.y);
            if (e.button === Qt.RightButton) tile.canvas.openMenu(tile.key, from);
        }
        onPositionChanged: e => {
            if (!(pressedButtons & Qt.LeftButton)) return;
            const p = mapToItem(tile.parent, e.x, e.y), dx = p.x - from.x, dy = p.y - from.y;
            if (!dragging && Math.abs(dx) + Math.abs(dy) < 8) return;
            dragging = true;
            tile.dragPos = tile.canvas.clamp(at.x + dx, at.y + dy, tile.width, tile.height);
        }
        onReleased: {
            if (dragging) tile.canvas.drop(tile);
            dragging = false;
            tile.dragPos = null;
        }
        onCanceled: { dragging = false; tile.dragPos = null; }
    }
    Item { id: holder; width: childrenRect.width; height: childrenRect.height; scale: tile.k; transformOrigin: Item.TopLeft }

    HoverHandler { id: over }
    Rectangle {
        anchors { right: parent.right; bottom: parent.bottom; margins: 2 }
        width: 18; height: 18; radius: Theme.ctl(18)
        z: 2
        visible: over.hovered || grip.pressed
        color: grip.containsMouse || grip.pressed ? Theme.p : Qt.alpha(Theme.s4, 0.9)
        // dos rayas en diagonal, como el tirador de una ventana
        Repeater {
            model: [9, 5]
            Rectangle {
                required property int modelData
                required property int index
                width: modelData; height: 1.5; rotation: -45
                x: 9 - modelData / 2 + index * 2; y: 9 + index * 2
                color: grip.containsMouse || grip.pressed ? Theme.pText : Theme.t
            }
        }
        MouseArea {
            id: grip
            anchors.fill: parent
            anchors.margins: -3
            preventStealing: true
            hoverEnabled: true
            cursorShape: Qt.SizeFDiagCursor
            property point from
            property real startK: 1
            onPressed: e => { from = mapToItem(tile.parent, e.x, e.y); startK = tile.k; }
            onPositionChanged: e => {
                if (!pressed) return;
                const p = mapToItem(tile.parent, e.x, e.y);
                const d = ((p.x - from.x) + (p.y - from.y)) / (holder.width + holder.height);
                tile.liveScale = tile.canvas.fitScale(startK + d);
            }
            onReleased: { if (tile.liveScale) tile.canvas.setScale(tile.key, tile.liveScale); tile.liveScale = 0; }
            onCanceled: tile.liveScale = 0
        }
    }
}
