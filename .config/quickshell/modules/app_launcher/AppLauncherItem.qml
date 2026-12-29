import QtQuick
import QtQuick.Layouts
import qs.components
import qs.components.animations

import qs.commons

Rectangle {
    id: item
    required property string name
    required property string icon
    required property string description
    required property string entryId
    property bool isCurrentItem: ListView.isCurrentItem
    property bool isSettled: false

    width: ListView.view.width
    implicitHeight: rowItem.implicitHeight + Config.padding * 2
    color: isCurrentItem ? Config.colors.accent : "transparent"

    Component.onCompleted: Qt.callLater(() => item.isSettled = true)

    Behavior on color {
        enabled: item.isSettled
        StandardColorAnimation {}
    }

    RowLayout {
        id: rowItem

        anchors.fill: parent
        anchors.leftMargin: Config.padding
        spacing: Config.padding

        Icon {
            id: icon
            source: item.icon
            colorization: false
        }

        StyledText {
            Layout.fillWidth: true
            text: item.name
            color: item.isCurrentItem ? Config.colors.accentFg : Config.colors.text
            Behavior on color {
                enabled: item.isSettled
                StandardColorAnimation {}
            }
        }
    }
}
