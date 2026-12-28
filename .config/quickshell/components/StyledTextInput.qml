import QtQuick
import QtQuick.Controls

import "root:config.js" as Config

TextField {
    property alias border: background.border

    font.family: Config.font.family
    font.pixelSize: Config.font.md
    color: Config.colors.text
    width: 240
    height: 40
    padding: 8

    background: Rectangle {
        id: background
        radius: Config.radius
        color: Config.colors.surface
        border.color: parent.focus ? Config.colors.focusRing : Config.colors.surface
        border.width: 4
    }
}
