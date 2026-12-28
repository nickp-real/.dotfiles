import QtQuick
import Quickshell.Widgets

import "root:config.js" as Config

Item {
    id: root

    required property string source
    required property bool isPlaying

    ClippingRectangle {
        id: disk
        anchors.fill: parent
        radius: width / 2
        color: "transparent"
        border.width: 2
        border.color: Config.colors.border

        Image {
            anchors.fill: parent
            source: root.source
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
            cache: false
            sourceSize.height: root.height
            sourceSize.width: root.width
        }

        PropertyAnimation on rotation {
            from: 0
            to: 360
            duration: 6000
            loops: Animation.Infinite
            running: true
            paused: !root.isPlaying
        }
    }

    Item {
        height: parent.height * 0.8
        anchors.verticalCenter: disk.verticalCenter
        anchors.right: disk.right
        anchors.rightMargin: -2

        transformOrigin: Item.Top
        rotation: root.isPlaying ? 20 : 0

        Behavior on rotation {
            NumberAnimation {
                duration: 200
            }
        }

        Rectangle {
            id: stick
            color: Config.colors.border
            width: 4
            height: parent.height
            antialiasing: true
        }

        Rectangle {
            anchors.top: stick.top
            anchors.horizontalCenter: stick.horizontalCenter
            color: Config.colors.white
            height: 8
            width: 8
            antialiasing: true
        }

        Rectangle {
            anchors.bottom: stick.bottom
            anchors.horizontalCenter: stick.horizontalCenter
            color: Config.colors.white
            height: 8
            width: stick.width
            antialiasing: true
        }
    }
}
