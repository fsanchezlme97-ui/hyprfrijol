// Botón de tarjeta de widget (28 px, fondo fill2; «soft»: velo y texto del acento)
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"

Rectangle {
    id: b
    property string text: ""
    property string icon: ""
    property bool primary: false
    property bool danger: false
    property bool soft: false
    property real h: 28
    property real textSize: 12.5
    signal clicked()
    Layout.fillWidth: true
    Layout.preferredHeight: h
    implicitWidth: row.implicitWidth + 20
    implicitHeight: h
    radius: Theme.ctl(h)
    scale: ma.pressed ? 0.96 : 1
    Behavior on scale { NumberAnimation { duration: Theme.ms(80) } }
    color: primary ? (ma.containsMouse ? Qt.lighter(Theme.p, 1.08) : Theme.p) : danger && ma.containsMouse ? Qt.alpha(Theme.danger, 0.22)
         : soft ? Qt.alpha(Theme.p, ma.containsMouse ? 0.3 : 0.18) : ma.containsMouse ? Qt.alpha(Theme.t, 0.14) : Theme.fill2
    opacity: enabled ? 1 : 0.5
    Behavior on color { ColorAnimation { duration: Theme.durShort; easing.type: Easing.BezierSpline; easing.bezierCurve: Theme.ease } }
    Row {
        id: row
        anchors.centerIn: parent
        spacing: 8
        Icon { visible: b.icon !== ""; name: b.icon; size: 13; color: b.primary ? Theme.pText : b.danger ? Theme.danger : b.soft ? Theme.p : Theme.t; anchors.verticalCenter: parent.verticalCenter }
        Txt { visible: b.text !== ""; text: b.text; size: b.textSize; color: b.primary ? Theme.pText : b.danger ? Theme.danger : b.soft ? Theme.p : Theme.t; anchors.verticalCenter: parent.verticalCenter }
    }
    MouseArea { id: ma; anchors.fill: parent; hoverEnabled: true; enabled: b.enabled; cursorShape: Qt.PointingHandCursor; onClicked: b.clicked() }
}
