import QtQuick
import QtQuick.Controls

import qs.commons
import qs.components.animations

ScrollBar {
    id: root
    property bool show: root.active || root.hovered
    policy: ScrollBar.AsNeeded

    state: root.show ? "visible" : "hidden"

    states: [
        State {
            name: "hidden"
            PropertyChanges {
                content.opacity: 0
            }
        },
        State {
            name: "visible"
            PropertyChanges {
                content.opacity: 1
            }
        }
    ]

    transitions: [
        Transition {
            from: "hidden"
            to: "visible"
            EnterAnimation {
                target: content
                duration: Config.animation.duration.fast
                property: "opacity"
            }
        },
        Transition {
            from: "visible"
            to: "hidden"
            ExitAnimation {
                target: content
                duration: Config.animation.duration.slower
                property: "opacity"
            }
        }
    ]

    contentItem: Rectangle {
        id: content
        implicitWidth: 8
        color: Config.colors.accent
        radius: Config.radius
    }
}
