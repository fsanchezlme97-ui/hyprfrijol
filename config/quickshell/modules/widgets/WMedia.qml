// Widget «Reproductor»: carátula, título, artista y app de lo que suena (services/Media.qml, MPRIS), barra de avance
// (clic para saltar) y anterior / pausa / siguiente. Mide lo mismo suene algo o no: los bloques del escritorio no se
// apartan entre sí.
import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    readonly property var player: Media.active
    property real pos: 0
    // Duración en segundos: metadatos MPRIS (µs) o `length` (como MediaControls.qml)
    readonly property real len: {
        const us = Number((player?.metadata ?? {})["mpris:length"] ?? 0);
        return us > 0 ? us / 1e6 : (player?.lengthSupported ? player.length : 0);
    }
    readonly property real frac: len > 0 ? Math.max(0, Math.min(1, pos / len)) : 0
    function fmt(s: real): string {
        s = isFinite(s) && s > 0 ? Math.floor(s) : 0;
        return Math.floor(s / 60) + ":" + String(s % 60).padStart(2, "0");
    }
    spacing: 8

    // MPRIS no avisa del avance: se pregunta cada segundo mientras suena y la tarjeta está a la vista
    Timer {
        running: w.visible && Media.playing
        interval: 1000; repeat: true; triggeredOnStart: true
        onTriggered: { w.player.positionChanged(); w.pos = w.player.position; }
    }
    Connections {
        target: w.player
        function onPositionChanged() { w.pos = w.player.position; }
        function onTrackChanged() { w.pos = 0; }
    }
    onPlayerChanged: pos = player?.position ?? 0
    Component.onCompleted: pos = player?.position ?? 0

    RowLayout {
        Layout.fillWidth: true
        spacing: 12
        ClippingRectangle {
            Layout.preferredWidth: 76; Layout.preferredHeight: 76
            radius: Math.min(Theme.panelRadius, Theme.inner(Theme.panelRadius, 8))
            color: Theme.fill2
            Icon { anchors.centerIn: parent; visible: cover.status !== Image.Ready; name: "music"; size: 28; color: Theme.tv }
            Image {
                id: cover
                anchors.fill: parent
                source: Media.art
                sourceSize: Qt.size(152, 152)
                fillMode: Image.PreserveAspectCrop
                asynchronous: true
            }
        }
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2
            Txt { Layout.fillWidth: true; text: Media.title || "Nada sonando"; weight: Font.DemiBold; size: 14 }
            Txt { Layout.fillWidth: true; text: Media.artist || (w.player ? "" : "Abre música o un vídeo"); muted: true; size: 12 }
            Txt { Layout.fillWidth: true; text: Media.appOf(w.player).name; muted: true; size: 11 }
        }
    }
    Item {
        Layout.fillWidth: true
        Layout.preferredHeight: 12
        Rectangle {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width; height: 4; radius: 2
            color: Theme.fill2
            Rectangle { width: parent.width * w.frac; height: parent.height; radius: 2; color: Theme.p }
        }
        MouseArea {
            anchors.fill: parent
            enabled: (w.player?.canSeek ?? false) && (w.player?.positionSupported ?? false) && w.len > 0
            cursorShape: Qt.PointingHandCursor
            onClicked: e => { const t = w.len * Math.max(0, Math.min(1, e.x / width)); w.player.position = t; w.pos = t; }
        }
    }
    RowLayout {
        Layout.fillWidth: true
        Layout.topMargin: -6
        Txt { Layout.fillWidth: true; text: w.fmt(w.pos); muted: true; size: 11; tabular: true }
        Txt { text: w.fmt(w.len); muted: true; size: 11; tabular: true }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        WBtn { icon: "chevron_left"; enabled: w.player?.canGoPrevious ?? false; onClicked: Media.previous() }
        WBtn { icon: Media.playing ? "pause" : "play"; primary: true; enabled: w.player?.canTogglePlaying ?? false; onClicked: Media.toggle() }
        WBtn { icon: "chevron_right"; enabled: w.player?.canGoNext ?? false; onClicked: Media.next() }
    }
}
