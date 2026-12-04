// Widget «Volumen»: salida y micrófono con silencio, y de qué altavoces o auriculares sale (services/Audio.qml).
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 8
    title: "Volumen"
    icon: "volume"
    actions: Txt { text: Audio.muted ? "silenciado" : Math.round(Audio.volume * 100) + " %"; muted: true; size: 11.5; tabular: true }
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        IconBtn { implicitWidth: 30; implicitHeight: 30; icon: Audio.icon; active: Audio.muted; tooltip: "Silenciar"; onClicked: Audio.toggleMute() }
        SliderBar { Layout.fillWidth: true; icon: "volume"; value: Audio.volume; to: Audio.maxVolume; onMoved: v => Audio.setVolume(v) }
    }
    RowLayout {
        Layout.fillWidth: true
        spacing: 8
        IconBtn { implicitWidth: 30; implicitHeight: 30; icon: Audio.micMuted ? "mic_off" : "mic"; active: Audio.micMuted; tooltip: "Silenciar el micrófono"; onClicked: Audio.toggleMic() }
        SliderBar { Layout.fillWidth: true; icon: "mic"; value: Audio.micVolume; onMoved: v => Audio.setMic(v) }
    }
    Repeater {
        model: Audio.sinks.slice(0, 3)
        delegate: WBtn {
            required property var modelData
            readonly property bool on: modelData === Audio.sink
            text: { const n = Audio.nodeName(modelData); return n.length > 38 ? n.slice(0, 37) + "…" : n; }
            icon: on ? "check" : "speaker"
            soft: on
            textSize: 11.5
            onClicked: Audio.setDefault(modelData)
        }
    }
}
