import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Hyprland
import qs.modules.bar.components
import qs.services
import qs.components
import qs.utils
import qs.components.animations

import qs.commons

Variants {
    model: Quickshell.screens

    BarPanel {
        id: root
        readonly property int topGap: Math.floor(modelData.height / 64)
        property Component nextComponent
        readonly property int containerWidth: 224
        readonly property int containerSlideOffset: containerWidth * 0.4

        anchors {
            top: true
        }

        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "quickshell:notifier"

        implicitHeight: Config.bar.height + Config.padding + topGap

        container.implicitHeight: Config.bar.height + Config.padding
        container.implicitWidth: containerWidth
        container.radius: Config.bar.radius

        visible: false

        container.state: "idle"
        container.states: [
            State {
                name: "idle"
                PropertyChanges {
                    root.container.y: -root.container.implicitHeight
                }
            },
            State {
                name: "visible"
                PropertyChanges {
                    root.container.y: root.topGap
                }
            }
        ]

        container.transitions: [
            Transition {
                from: "idle"
                to: "visible"
                EnterAnimation {
                    target: root.container
                    duration: Config.animation.duration.slow
                    properties: "y"
                }
            },
            Transition {
                from: "visible"
                to: "idle"
                SequentialAnimation {
                    ExitAnimation {
                        target: root.container
                        duration: Config.animation.duration.slow
                        properties: "y"
                    }
                    ScriptAction {
                        script: root.visible = false
                    }
                }
            }
        ]

        HoverHandler {
            id: hover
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

        SequentialAnimation {
            id: swap
            ParallelAnimation {
                ExitAnimation {
                    target: runningComponent
                    duration: Config.animation.duration.fast
                    to: 0
                    property: "opacity"
                }
                ExitAnimation {
                    target: slide
                    duration: Config.animation.duration.fast
                    to: root.containerSlideOffset
                    property: "x"
                }
            }
            ScriptAction {
                script: {
                    runningComponent.sourceComponent = root.nextComponent;
                }
            }
            ParallelAnimation {
                EnterAnimation {
                    target: runningComponent
                    duration: Config.animation.duration.fast
                    from: 0
                    to: 1
                    property: "opacity"
                }
                EnterAnimation {
                    target: slide
                    duration: Config.animation.duration.fast
                    from: -root.containerSlideOffset
                    to: 0
                    property: "x"
                }
            }
        }

        function displayNotification(component: Component) {
            if (!MonitorUtils.isFocused(modelData))
                return;

            if (component != nextComponent) {
                nextComponent = component;
                if (container.state === "visible")
                    swap.restart();
                else
                    runningComponent.sourceComponent = component;
            }

            visible = true;
            container.state = "visible";

            if (!hover.hovered)
                hideTimer.restart();
        }

        Connections {
            target: VolumeService
            function onVolumeChanged() {
                root.displayNotification(volumeSlider);
            }
            function onIsMutedChanged() {
                root.displayNotification(volumeSlider);
            }
        }

        Connections {
            target: BrightnessService
            function onBrightnessChanged() {
                root.displayNotification(brightnessSlider);
            }
        }

        Loader {
            id: runningComponent
            Layout.preferredWidth: 200
            transform: Translate {
                id: slide
            }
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
