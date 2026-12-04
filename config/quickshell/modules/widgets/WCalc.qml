// Widget «Calculadora»: la de mano, a clics (en el escritorio las tarjetas no reciben teclado). Cuenta: services/WidgetState.qml.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 8
    title: "Calculadora"
    icon: "grid"
    actions: Txt { text: WidgetState.sum.op ? String(WidgetState.sum.acc).replace(".", ",") + " " + WidgetState.sum.op : ""; muted: true; size: 12; tabular: true }
    Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 52
        radius: Theme.panelRadius
        color: Qt.alpha(Theme.t, 0.06)
        Txt {
            anchors { fill: parent; leftMargin: 12; rightMargin: 12 }
            horizontalAlignment: Text.AlignRight; verticalAlignment: Text.AlignVCenter
            text: WidgetState.sum.shown.replace(".", ",")
            size: WidgetState.sum.shown.length > 11 ? 22 : 30; weight: Font.Medium; tabular: true; elide: Text.ElideLeft
        }
    }
    GridLayout {
        Layout.fillWidth: true
        columns: 4
        columnSpacing: 4
        rowSpacing: 4
        Repeater {
            model: ["C", "⌫", "%", "÷", "7", "8", "9", "×", "4", "5", "6", "−", "1", "2", "3", "+", "±", "0", ".", "="]
            delegate: WBtn {
                required property string modelData
                Layout.preferredWidth: 1
                h: 34
                textSize: 14
                text: modelData === "." ? "," : modelData
                primary: modelData === "="
                soft: ["÷", "×", "−", "+"].includes(modelData)
                danger: modelData === "C"
                onClicked: WidgetState.press(modelData)
            }
        }
    }
}
