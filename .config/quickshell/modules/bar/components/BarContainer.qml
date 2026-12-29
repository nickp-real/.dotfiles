import QtQuick
import QtQuick.Layouts

import qs.commons
import qs.components.animations

Rectangle {
    id: root
    default property alias content: row.data

    color: Config.colors.surface
    implicitHeight: Config.bar.height
    implicitWidth: row.implicitWidth + Config.padding * 2

    transitions: Transition {
        from: "*"
        to: "*"
        SequentialAnimation {
            PauseAnimation {
                duration: Config.animation.duration.normal
            }
            StandardAnimation {
                target: root
                duration: Config.animation.duration.slow
                properties: "implicitWidth,implicitHeight"
            }
        }
    }

    RowLayout {
        id: row
        spacing: Config.padding
        anchors.fill: parent
        anchors.margins: Config.padding
    }
}
