import QtQuick
import Quickshell.Networking

import qs.components

import "root:config.js" as Config

Column {
    id: root
    required property WifiNetwork modelData
    property alias passwordField: field

    onVisibleChanged: {
        field.text = "";
        if (visible)
            field.forceActiveFocus();
    }

    StyledTextInput {
        id: field
        focus: root.visible
        placeholderText: "Password"
        width: 200
        height: 32
        font.pixelSize: Config.font.sm

        color: Config.colors.text
        echoMode: TextInput.Password
        border.width: 2
    }
}
