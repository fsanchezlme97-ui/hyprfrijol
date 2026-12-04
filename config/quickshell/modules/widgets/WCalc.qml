// Widget «Calculadora»: la de mano, a clics (en el escritorio las tarjetas no reciben teclado). Cuenta: services/Games.qml.
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"
import "../../services"

WCard {
    id: w
    spacing: 8
    RowLayout {
        Layout.fillWidth: true
        Txt { text: "Calculadora"; weight: Font.DemiBold; Layout.fillWidth: true }
        Txt { text: Games.sum.op ? String(Games.sum.acc).replace(".", ",") + " " + Games.sum.op : ""; muted: true; size: 11.5; tabular: true }
    }
    Txt {
        Layout.fillWidth: true
        horizontalAlignment: Text.AlignRight
        text: Games.sum.shown.replace(".", ",")
        size: 28; weight: Font.Medium; tabular: true; elide: Text.ElideLeft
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
                text: modelData === "." ? "," : modelData
                primary: modelData === "="
                onClicked: Games.press(modelData)
            }
        }
    }
}
