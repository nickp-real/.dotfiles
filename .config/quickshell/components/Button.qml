import QtQuick
import QtQuick.Controls

import qs.commons

AbstractButton {
    id: root
    property bool highlighted: false
    property alias style: styleButton

    implicitWidth: Config.button.width
    implicitHeight: Config.button.height

    background: ButtonBase {
        id: styleButton
        opacity: enabled ? 1 : 0.6
    }
}
