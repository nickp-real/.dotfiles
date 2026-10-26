import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Wayland

PanelWindow {
    id: root
    property bool open: false
    signal close

    default property alias content: content.data

    WlrLayershell.layer: WlrLayer.Overlay
    exclusionMode: ExclusionMode.Ignore

    HyprlandFocusGrab {
        active: root.open
        windows: [root]
        onCleared: {
            root.close();
        }
    }

    Item {
        id: content
        anchors.fill: parent

        Keys.onEscapePressed: event => {
            root.close();
            event.accepted = true;
        }
    }
}
