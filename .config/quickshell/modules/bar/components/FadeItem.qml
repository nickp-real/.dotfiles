import QtQuick

import qs.commons
import qs.components.animations

Item {
    id: root
    required property bool shown
    state: shown ? "visible" : "hidden"

    states: [
        State {
            name: "visible"
            PropertyChanges {
                root.opacity: 1
                root.visible: true
            }
        },
        State {
            name: "hidden"
            PropertyChanges {
                root.opacity: 0
                root.visible: false
            }
        }
    ]

    transitions: [
        Transition {
            from: "hidden"
            to: "visible"
            SequentialAnimation {
                PauseAnimation {
                    duration: Config.animation.duration.normal + Config.animation.duration.slow
                }
                PropertyAction {
                    target: root
                    property: "visible"
                }
                EnterAnimation {
                    target: root
                    property: "opacity"
                }
            }
        },
        Transition {
            from: "visible"
            to: "hidden"
            SequentialAnimation {
                ExitAnimation {
                    target: root
                    property: "opacity"
                }
                PropertyAction {
                    target: root
                    property: "visible"
                }
            }
        }
    ]
}
