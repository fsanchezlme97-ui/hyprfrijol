// Tarjeta de widget (vidrio, padding 14, contorno discontinuo al editar). Con «title», cabecera común: icono con velo del
// acento, título y, a la derecha, lo que se ponga en «actions».
import QtQuick
import QtQuick.Layouts
import "../.."
import "../../components"

Glass {
    id: card
    property bool editing: false
    property real pad: 14
    default property alias body: inner.data
    property alias spacing: inner.spacing
    property string title: ""
    property string icon: ""
    property alias actions: acts.data
    property bool clickable: false
    signal clicked()
    kind: "panel"
    implicitHeight: outer.implicitHeight + pad * 2
    Layout.fillWidth: true
    Layout.preferredHeight: implicitHeight

    MouseArea {
        anchors.fill: parent
        visible: card.clickable
        cursorShape: Qt.PointingHandCursor
        onClicked: card.clicked()
    }
    ColumnLayout {
        id: outer
        anchors { left: parent.left; right: parent.right; top: parent.top; margins: card.pad }
        spacing: 12
        RowLayout {
            visible: card.title !== ""
            Layout.fillWidth: true
            Layout.preferredHeight: 24
            spacing: 8
            Rectangle {
                visible: card.icon !== ""
                Layout.preferredWidth: 24; Layout.preferredHeight: 24
                radius: Theme.ctl(24)
                color: Qt.alpha(Theme.p, 0.18)
                Icon { anchors.centerIn: parent; name: card.icon; size: 13; color: Theme.p }
            }
            Txt { Layout.fillWidth: true; text: card.title; weight: Font.DemiBold }
            Row { id: acts; spacing: 4; Layout.alignment: Qt.AlignVCenter }
        }
        ColumnLayout {
            id: inner
            Layout.fillWidth: true
            Layout.maximumWidth: 100000     // si no, una tarjeta con solo cosas de ancho fijo no se centra
            spacing: 12
        }
    }
    Canvas {
        anchors.fill: parent
        anchors.margins: -3
        visible: card.editing
        onVisibleChanged: requestPaint()
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()
        onPaint: {
            const g = getContext("2d");
            g.reset();
            g.strokeStyle = Qt.alpha(Theme.p, 0.8); g.lineWidth = 1.5; g.setLineDash([5, 3]);
            g.beginPath(); g.roundedRect(1, 1, width - 2, height - 2, Theme.panelRadius + 3, Theme.panelRadius + 3); g.stroke();
        }
    }
}
