pragma Singleton

import QtQuick
import Quickshell

Singleton {
    id: root

    component Colors: QtObject {
        readonly property color text: "#abb2bf"

        readonly property color mutedBg: "#353b45"
        readonly property color mutedFg: "#c8ccd4"

        readonly property color surface: "#282c34"
        readonly property color surfaceElevated: "#282c34"

        readonly property color border: "#3e4451"
        readonly property color borderMuted: "#353b45"
        readonly property color divider: "#3e4451"

        readonly property color textSecondary: "#7f848e"
        readonly property color textDisabled: "#5c6370"
        readonly property color placeholder: "#7f848e"

        readonly property color accent: "#61afef"
        readonly property color accentFg: "#282c34"
        readonly property color accentHover: "#8fc6f4"
        readonly property color accentActive: "#4a9ad4"
        readonly property color accentMuted: "#2d3d4d"

        readonly property color hoverBg: "#353b45"
        readonly property color pressedBg: "#3e4451"
        readonly property color disabledBg: "#353b45"
        readonly property color disabledFg: "#5c6370"
        readonly property color buttonBg: "#353b45"

        readonly property color focusRing: "#61afef"
        readonly property color scrim: "#00000080"

        readonly property color errorFg: "#e06c75"
        readonly property color errorBg: "#3d2b2e"
        readonly property color errorBorder: "#5a3a3e"

        readonly property color successFg: "#98c379"
        readonly property color successBg: "#2c3a2d"
        readonly property color successBorder: "#3f5a3a"

        readonly property color warningFg: "#e5c07b"
        readonly property color warningBg: "#3d3626"
        readonly property color warningBorder: "#5d5138"

        readonly property color infoFg: "#56b6c2"
        readonly property color infoBg: "#24414a"
        readonly property color infoBorder: "#33565e"

        readonly property color red: "#e06c75"
        readonly property color green: "#98c379"
        readonly property color yellow: "#e5c07b"
        readonly property color blue: "#61afef"
        readonly property color purple: "#c678dd"
        readonly property color cyan: "#56b6c2"
        readonly property color white: "#abb2bf"
        readonly property color black: "#282c34"
        readonly property color brightBlack: "#3e4451"
        readonly property color brightRed: "#e9969d"
        readonly property color brightGreen: "#b3d39c"
        readonly property color brightYellow: "#edd4a6"
        readonly property color brightBlue: "#8fc6f4"
        readonly property color brightPurple: "#d7a1e7"
        readonly property color brightCyan: "#7bc6d0"
        readonly property color brightWhite: "#c8cdd5"
    }

    component FontSize: QtObject {
        readonly property int sm: 12
        readonly property int md: 14
        readonly property int base: 16
        readonly property int lg: 18
        readonly property int xl: 20
    }

    component FontWeight: QtObject {
        readonly property int normal: 400
        readonly property int medium: 500
        readonly property int mediumBold: 600
    }

    component Font: QtObject {
        readonly property string family: "Google Sans Flex"
        readonly property FontSize size: FontSize {}
        readonly property FontWeight weight: FontWeight {}
    }

    component IconSize: QtObject {
        readonly property int width: 20
        readonly property int height: 20
    }

    // Inline components cannot see `root`, so values derived from it are required.
    component Bar: QtObject {
        readonly property int height: 40
        required property int radius
        required property int leftRightGap
        required property int topBottomGap
        required property int insideMargin
    }

    component Slider: QtObject {
        readonly property int width: 32
        readonly property int height: 32
        required property int radius
        required property IconSize icon
    }

    component Notifications: QtObject {
        readonly property int timeout: 5000
    }

    component Button: QtObject {
        required property int width
        required property int height
    }

    component StartupMenuButtonIcon: QtObject {
        readonly property int size: 50
    }

    component StartupMenuButton: QtObject {
        required property int spacing
        readonly property int size: 100
        readonly property StartupMenuButtonIcon icon: StartupMenuButtonIcon {}
    }

    component StartupMenu: QtObject {
        required property int spacing
        required property StartupMenuButton button
    }

    component AppLauncherInput: QtObject {
        readonly property int height: 32
    }

    component AppLauncherListView: QtObject {
        required property int spacing
    }

    component AppLauncher: QtObject {
        required property int spacing
        required property int padding
        readonly property AppLauncherInput input: AppLauncherInput {}
        required property AppLauncherListView listView
    }

    component WallpaperTransition: QtObject {
        readonly property string type: "grow"
        readonly property string step: "20"
        readonly property string duration: "1"
        readonly property string bezier: "0.65,0,0.35,1"
        readonly property int fps: 60
    }

    component Wallpaper: QtObject {
        readonly property WallpaperTransition transition: WallpaperTransition {}
    }

    component AnimDuration: QtObject {
        readonly property int fast: 100
        readonly property int normal: 150
        readonly property int slow: 200
        readonly property int slower: 500
    }

    component AnimCurve: QtObject {
        readonly property int enter: Easing.OutCubic
        readonly property int exit: Easing.InCubic
        readonly property int standard: Easing.InOutCubic
    }

    component Anim: QtObject {
        readonly property AnimDuration duration: AnimDuration {}
        readonly property AnimCurve curve: AnimCurve {}
    }

    readonly property Colors colors: Colors {}

    readonly property int radius: 8
    readonly property int innerRadius: root.radius / 2

    readonly property Font font: Font {}

    readonly property int padding: 8

    readonly property IconSize icon: IconSize {}

    readonly property Bar bar: Bar {
        radius: root.radius
        leftRightGap: root.padding
        topBottomGap: root.padding
        insideMargin: root.padding
    }

    // const workspace = {
    //   height: 24,
    //   width: 24,
    //   radius: innerRadius,
    // };

    readonly property Slider slider: Slider {
        radius: root.innerRadius * 3
        icon: root.icon
    }

    readonly property Notifications notifications: Notifications {}

    readonly property Button button: Button {
        width: 20 + root.innerRadius
        height: 20 + root.innerRadius
    }

    readonly property StartupMenu startupMenu: StartupMenu {
        spacing: root.padding * 3
        button: StartupMenuButton {
            spacing: root.padding * 2
        }
    }

    readonly property AppLauncher appLauncher: AppLauncher {
        spacing: root.padding * 2
        padding: root.padding * 2
        listView: AppLauncherListView {
            spacing: root.padding
        }
    }

    readonly property Wallpaper wallpaper: Wallpaper {}
    readonly property Anim animation: Anim {}
}
