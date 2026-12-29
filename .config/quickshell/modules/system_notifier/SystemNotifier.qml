import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import qs.modules.bar.components
import qs.services
import qs.components
import qs.components.animations

import qs.commons

Variants {
    model: Quickshell.screens

    BarPanel {
        id: root

        implicitHeight: Config.bar.height + Config.padding
        container.implicitWidth: 224
        container.bottomLeftRadius: Config.bar.radius
        container.bottomRightRadius: Config.bar.radius
        visible: container.implicitHeight > 0

        container.state: "idle"
        container.states: [
            State {
                name: "idle"
                PropertyChanges {
                    root.container.implicitHeight: 0
                    runningComponent.opacity: 0
                    runningComponent.sourceComponent: null
                }
            },
            State {
                name: "volume"
                PropertyChanges {
                    runningComponent.sourceComponent: volumeSlider
                    runningComponent.opacity: 1
                    root.container.implicitHeight: Config.bar.height + Config.padding
                }
            },
            State {
                name: "brightness"
                PropertyChanges {
                    runningComponent.sourceComponent: brightnessSlider
                    runningComponent.opacity: 1
                    root.container.implicitHeight: Config.bar.height + Config.padding
                }
            }
        ]

        container.transitions: [
            Transition {
                from: "idle"
                to: "*"
                SequentialAnimation {
                    EnterAnimation {
                        target: root.container
                        duration: Config.animation.duration.slow
                        properties: "implicitHeight"
                    }
                    PropertyAction {
                        target: runningComponent
                        property: "sourceComponent"
                    }
                    EnterAnimation {
                        target: runningComponent
                        property: "opacity"
                    }
                }
            },
            Transition {
                from: "*"
                to: "idle"
                SequentialAnimation {
                    ExitAnimation {
                        target: runningComponent
                        property: "opacity"
                    }
                    PropertyAction {
                        target: runningComponent
                        property: "sourceComponent"
                    }
                    ExitAnimation {
                        target: root.container
                        duration: Config.animation.duration.slow
                        properties: "implicitHeight"
                    }
                }
            }
        ]

        anchors {
            top: true
        }

        WlrLayershell.layer: WlrLayer.Overlay

        HoverHandler {
            onHoveredChanged: {
                if (hovered) {
                    hideTimer.stop();
                } else {
                    hideTimer.restart();
                }
            }
        }

        Timer {
            id: hideTimer
            interval: 2000
            onTriggered: root.container.state = "idle"
        }

        function displayNotification() {
            hideTimer.stop();
            hideTimer.restart();
        }

        Connections {
            target: VolumeService
            function onVolumeChanged() {
                root.container.state = "volume";
                root.displayNotification();
            }
            function onIsMutedChanged() {
                root.container.state = "volume";
                root.displayNotification();
            }
        }

        Connections {
            target: BrightnessService
            function onBrightnessChanged() {
                root.container.state = "brightness";
                root.displayNotification();
            }
        }

        Loader {
            id: runningComponent
            Layout.preferredWidth: 200
        }

        Component {
            id: volumeSlider
            VolumeSlider {}
        }
        Component {
            id: brightnessSlider
            BrightnessSlider {}
        }
    }
}
