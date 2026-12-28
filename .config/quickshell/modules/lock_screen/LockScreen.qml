pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import qs.services.lock_screen
import qs.services
import qs.components

import "root:config.js" as Config

Variants {
    model: Quickshell.screens

    WlSessionLock {
        id: root
        required property ShellScreen modelData
        locked: LockScreenService.locked

        WlSessionLockSurface {
            id: lockSurface

            Item {
                width: root.modelData.width
                height: root.modelData.height

                Image {
                    id: wallpaper
                    source: Quickshell.shellDir + "/assets/wallpaper/lock-screen.png"
                    width: parent.width
                    height: parent.height
                    visible: false
                }

                MultiEffect {
                    source: wallpaper
                    anchors.fill: wallpaper
                    blurEnabled: true
                    autoPaddingEnabled: false
                    blur: 0.8
                    // blurMax: 64
                }
            }

            Column {
                anchors.centerIn: parent
                spacing: 40

                Column {
                    id: clockColumn
                    anchors.horizontalCenter: parent.horizontalCenter
                    spacing: 24

                    StyledText {
                        id: main
                        readonly property list<string> timeTextSplit: TimeService.time.split(" ")

                        anchors.horizontalCenter: parent.horizontalCenter
                        text: timeTextSplit[4].split(":").slice(0, 2).join(":")
                        font.pixelSize: 120
                        height: font.pixelSize

                        layer.enabled: true
                        layer.effect: MultiEffect {
                            shadowEnabled: true
                            shadowColor: Config.colors.surface
                            shadowBlur: 0.4
                            shadowHorizontalOffset: 2
                            shadowVerticalOffset: 3
                        }
                    }

                    StyledText {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: Qt.formatDateTime(TimeService.clock.date, "dddd, MMM d")
                        font.pixelSize: 24
                        height: font.pixelSize

                        layer.enabled: true
                        layer.effect: MultiEffect {
                            shadowEnabled: true
                            shadowColor: Config.colors.surface
                            shadowBlur: 0.4
                            shadowHorizontalOffset: 2
                            shadowVerticalOffset: 3
                        }
                    }
                }

                StyledTextInput {
                    anchors.horizontalCenter: parent.horizontalCenter
                    focus: true
                    echoMode: TextInput.Password
                    onAccepted: {
                        LockScreenService.tryUnlock(text);
                        text = "";
                    }
                }
            }

            StyledText {
                anchors {
                    right: parent.right
                    bottom: parent.bottom
                    rightMargin: 20
                    bottomMargin: 20
                }

                text: LanguageService.keyboardLanguage.toUpperCase()
                font.pixelSize: Config.font.lg
            }
        }
    }
}
