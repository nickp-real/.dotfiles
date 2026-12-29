import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts
import qs.components

import qs.commons

Rectangle {
    id: card
    required property Notification modelData

    Layout.fillWidth: true
    Layout.preferredHeight: layout.implicitHeight + 20
    color: Config.colors.surface
    radius: 8
    border.width: 2
    border.color: modelData.urgency === NotificationUrgency.Critical ? Config.colors.errorFg : Config.colors.border

    Timer {
        running: card.modelData.urgency !== NotificationUrgency.Critical
        interval: Config.notifications.timeout
        onTriggered: card.modelData.dismiss()
    }

    RowLayout {
        id: layout
        anchors.fill: parent
        anchors.margins: Config.padding
        spacing: Config.padding

        Icon {
            Layout.preferredHeight: 36
            Layout.preferredWidth: 36
            Layout.alignment: Qt.AlignTop
            // fillMode: Image.PreserveAspectFit
            visible: source.toString() !== ""
            source: card.modelData.image || card.modelData.appIcon || ""
            colorization: false
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 2

            StyledText {
                Layout.fillWidth: true
                text: card.modelData.summary
                color: Config.colors.infoFg
                font.pixelSize: Config.font.size.md
                font.weight: Config.font.weight.mediumBold
                elide: Text.ElideRight
            }

            StyledText {
                Layout.fillWidth: true
                visible: text !== ""
                text: card.modelData.body
                color: Config.colors.mutedFg
                font.pixelSize: Config.font.size.sm - 1
                wrapMode: Text.WordWrap
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        onClicked: card.modelData.dismiss()
    }
}
