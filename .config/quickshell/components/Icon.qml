pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Widgets

import qs.commons
import qs.components.animations

Item {
    id: root

    property color color: Config.colors.text
    property string source
    property bool colorization: true

    implicitWidth: Config.icon.width
    implicitHeight: Config.icon.height

    Behavior on opacity {
        StandardAnimation {
            duration: Config.animation.duration.fast
        }
    }

    IconImage {
        anchors.fill: parent
        source: {
            if (root.source.startsWith("image://"))
                return root.source;

            if (root.source.endsWith(".svg")) {
                const iconFolder = Qt.resolvedUrl(Quickshell.shellPath("assets/icons"));
                const iconSource = `${iconFolder}/${root.source}`;
                return iconSource;
            }

            return Quickshell.iconPath(root.source);
        }

        layer.enabled: root.colorization
        layer.effect: MultiEffect {
            brightness: 1.0
            colorization: 1.0
            colorizationColor: root.color
        }
    }
}
