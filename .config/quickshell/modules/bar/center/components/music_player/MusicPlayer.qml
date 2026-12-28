import QtQuick
import QtQuick.Layouts
import QtQuick.Effects
import Quickshell.Services.Mpris
import qs.modules.bar.components
import qs.components
import qs.services

import "root:config.js" as Config

FadeItem {
    id: root
    implicitWidth: 320
    implicitHeight: 96
    property MprisPlayer player: MusicPlayerService.player

    RowLayout {
        spacing: Config.padding * 2
        width: root.implicitWidth
        height: root.implicitHeight

        MusicJacket {
            Layout.preferredWidth: root.implicitHeight
            Layout.preferredHeight: root.implicitHeight
            source: root.player?.trackArtUrl
            isPlaying: root.player?.isPlaying
        }

        ColumnLayout {
            spacing: Config.padding
            Layout.fillWidth: true

            ColumnLayout {
                Layout.fillWidth: true

                TextMarquee {
                    Layout.fillWidth: true
                    text.text: root.player?.trackTitle
                    text.wrapMode: Text.Wrap
                }
                StyledText {
                    Layout.fillWidth: true
                    text: root.player?.trackArtist
                    wrapMode: Text.NoWrap
                    elide: Text.ElideRight
                    font.pixelSize: Config.font.sm
                }
            }

            Item {
                Layout.fillHeight: true
            }

            StyledSlider {
                id: progress
                enabled: root.player?.canSeek ?? false
                Layout.fillWidth: true
                Layout.preferredHeight: 8

                from: 0
                to: root.player?.length ?? 1
                onPressedChanged: if (!pressed)
                    MusicPlayerService.jumpTo(value)

                FrameAnimation {
                    running: root.player && !progress.pressed
                    onTriggered: progress.value = root.player?.position
                }
            }

            Row {
                spacing: Config.padding
                Layout.alignment: Qt.AlignRight | Qt.AlignBottom

                Button {
                    enabled: root.player?.canGoPrevious
                    onClicked: MusicPlayerService.prev()
                    contentItem: Icon {
                        source: "media-skip-backward"
                    }
                }
                Button {
                    enabled: root.player?.canTogglePlaying
                    onClicked: MusicPlayerService.togglePlayback()
                    contentItem: Icon {
                        source: root.player?.isPlaying ? "media-playback-pause" : "media-playback-start"
                    }
                }
                Button {
                    enabled: root.player?.canGoNext
                    onClicked: MusicPlayerService.next()
                    contentItem: Icon {
                        source: "media-skip-forward"
                    }
                }
            }
        }
    }
}
