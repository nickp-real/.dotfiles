pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root
    property alias clock: systemClock

    readonly property string time: {
        Qt.formatDateTime(systemClock.date, "ddd d MMM yyyy hh:mm:ss AP");
    }

    SystemClock {
        id: systemClock
        precision: SystemClock.Seconds
    }
}
