import QtQuick

import qs.commons
import qs.components.animations

Rectangle {
    radius: Config.innerRadius
    color: Config.colors.buttonBg

    Behavior on color {
        StandardColorAnimation {}
    }

    Behavior on opacity {
        StandardAnimation {
            duration: Config.animation.duration.fast
        }
    }
}
