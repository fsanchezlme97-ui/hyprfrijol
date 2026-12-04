// Un bloque movible del escritorio (DeskCanvas.qml): el panel de iconos o un widget. Se arrastra desde cualquier zona
// sin botones (lo de dentro conserva sus clics); al soltar encaja en la grilla y se recuerda su sitio.
import QtQuick

Item {
    id: tile
    required property string key         // "iconos" o el widget: con él se guarda el sitio (ajuste "deskLayout")
    required property var canvas
    readonly property bool isTile: true
    readonly property bool dragging: area.dragging
    default property alias content: holder.data
    property var dragPos: null
    readonly property point home: canvas.place(key, width, height)

    width: holder.childrenRect.width
    height: holder.childrenRect.height
    x: dragPos ? dragPos.x : home.x
    y: dragPos ? dragPos.y : home.y
    z: dragging ? 100 : 0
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
    Item { id: holder; width: childrenRect.width; height: childrenRect.height }
}
