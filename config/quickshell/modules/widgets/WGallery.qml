// Widget «Galería»: carrusel de las imágenes de una carpeta, la más reciente primero. Pasa solo cada 8 s (parado con
// el cursor encima), con flechas y «abrir» al pasar el cursor. Carpeta: ajuste "galleryDir"; vacío =
// ~/Imágenes/Fondos o Wallpapers si existen y, si no, ~/Imágenes. Solo esa carpeta, sin subcarpetas.
// Sin MouseArea ni TapHandler sobre la imagen: es el asa para arrastrar el bloque en el escritorio (DeskTile.qml; con un
// TapHandler encima no se arrastraba).
import QtQuick
import QtQuick.Layouts
import Qt.labs.folderlistmodel
import Quickshell
import Quickshell.Io
import Quickshell.Widgets
import "../.."
import "../../components"

WCard {
    id: g
    pad: 1
    readonly property string chosen: String(Settings.get("galleryDir", "")).trim().replace(/^~(?=\/|$)/, Paths.home)
    property string found: ""
    readonly property string dir: chosen || found
    property int index: 0
    readonly property string current: dir && files.status === FolderListModel.Ready && files.count
        ? String(files.get(((index % files.count) + files.count) % files.count, "fileUrl")) : ""
    // Dos imágenes que se funden: se carga en la de detrás y pasa delante cuando está lista. Se dice cuál va delante
    // (no se alterna): con la foto ya en caché el aviso llega dentro de la propia asignación y alternar lo deshacía.
    property Item front: a
    property Item loading: null
    function show(u: string): void {
        loading = front === a ? b : a;
        loading.source = u;
        if (u && loading.status === Image.Ready) front = loading;
    }
    onCurrentChanged: show(current)
    function open(): void {
        if (Quickshell.env("HQ_TRY") === "1") console.info("[galería] (HQ_TRY) abrir " + current);
        else Qt.openUrlExternally(current);
    }

    Process {
        running: !g.chosen
        command: ["sh", "-c", 'p="$(xdg-user-dir PICTURES)"; for d in "$p/Fondos" "$p/Wallpapers" "$p"; do [ -d "$d" ] && break; done; printf %s "$d"']
        stdout: StdioCollector { onStreamFinished: g.found = text }
    }
    FolderListModel {
        id: files
        folder: g.dir ? "file://" + g.dir.split("/").map(encodeURIComponent).join("/") : ""
        nameFilters: ["*.jpg", "*.jpeg", "*.png", "*.webp", "*.gif"]
        caseSensitive: false
        showDirs: false
        sortField: FolderListModel.Time
    }
    Timer {
        running: g.visible && files.count > 1 && !hover.hovered
        interval: 8000; repeat: true
        onTriggered: g.index++
    }

    component Shot: Image {
        anchors.fill: parent
        sourceSize: Qt.size(640, 400)       // nunca la foto entera en memoria
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        opacity: g.front === this ? 1 : 0
        onStatusChanged: if (status === Image.Ready && g.loading === this) g.front = this
        Behavior on opacity { NumberAnimation { duration: Theme.ms(450); easing.type: Easing.InOutQuad } }
    }

    ClippingRectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 206
        radius: Math.max(0, Theme.panelRadius - g.pad)
        color: Theme.fill2
        // nombre y posición, sobre un degradado, al pasar el cursor
        Rectangle {
            z: 1
            anchors { left: parent.left; right: parent.right; bottom: parent.bottom }
            height: 48
            opacity: hover.hovered && g.current ? 1 : 0
            Behavior on opacity { NumberAnimation { duration: Theme.durShort } }
            gradient: Gradient {
                GradientStop { position: 0; color: "transparent" }
                GradientStop { position: 1; color: Qt.rgba(0, 0, 0, 0.7) }
            }
            RowLayout {
                anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: 8 }
                spacing: 8
                Txt { Layout.fillWidth: true; text: decodeURIComponent(g.current.split("/").pop()).replace(/\.[^.]+$/, ""); size: 11.5; color: "#ffffff"; elide: Text.ElideMiddle }
                Txt { text: files.count ? (((g.index % files.count) + files.count) % files.count + 1) + " / " + files.count : ""; size: 11; color: "#ffffff"; tabular: true }
            }
        }
        Shot { id: a }
        Shot { id: b }

        Column {
            anchors.centerIn: parent
            visible: !g.current
            spacing: 4
            Icon { anchors.horizontalCenter: parent.horizontalCenter; name: "image"; size: 24; color: Theme.tv }
            Txt { anchors.horizontalCenter: parent.horizontalCenter; text: "Sin imágenes"; weight: Font.DemiBold }
            Txt { anchors.horizontalCenter: parent.horizontalCenter; text: g.dir.replace(Paths.home, "~"); muted: true; size: 11 }
        }

        HoverHandler { id: hover }

        // Flechas y posición, al pasar el cursor
        Repeater {
            model: [{ i: "chevron_left", d: -1 }, { i: "chevron_right", d: 1 }, { i: "external", d: 0 }]     // 0 = abrir
            delegate: Rectangle {
                required property var modelData
                z: 2
                visible: hover.hovered && (modelData.d ? files.count > 1 : !!g.current)
                x: modelData.d < 0 ? 8 : parent.width - width - 8
                y: modelData.d ? (parent.height - height) / 2 : 8
                width: 28; height: 28; radius: Theme.ctl(28)
                color: Qt.rgba(0, 0, 0, am.containsMouse ? 0.7 : 0.45)
                Icon { anchors.centerIn: parent; name: parent.modelData.i; size: 16; color: "#ffffff" }
                MouseArea { id: am; anchors.fill: parent; hoverEnabled: true; cursorShape: Qt.PointingHandCursor; onClicked: parent.modelData.d ? g.index += parent.modelData.d : g.open() }
            }
        }
    }
}
