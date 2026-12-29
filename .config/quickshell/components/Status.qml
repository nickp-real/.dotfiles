import QtQuick
import qs.components

Item {
    id: root
    property alias text: text.text
    property alias pixelSize: text.font.pixelSize
    property alias textWidth: text.width
    property alias icon: icon

    implicitHeight: row.implicitHeight
    implicitWidth: row.implicitWidth

    Row {
        id: row
        spacing: 2

        Icon {
            id: icon
            anchors.verticalCenter: parent.verticalCenter
        }

        StyledText {
            id: text
            anchors.verticalCenter: parent.verticalCenter
            width: 32
            horizontalAlignment: Text.AlignRight
        }
    }
}
