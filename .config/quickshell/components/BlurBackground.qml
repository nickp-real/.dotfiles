import QtQuick
import Quickshell
import Quickshell.Wayland

import "root:config.js" as Config

PanelWindow {
    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.namespace: "quickshell:blur"
    exclusionMode: ExclusionMode.Ignore
    color: "transparent"

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    Rectangle {
        id: background
        anchors.fill: parent
        color: Config.colors.surface
        opacity: 0.8
    }
}
