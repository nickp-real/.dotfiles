pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
    id: root
    property string device
    property int brightness
    property int maxBrightness
    property real percentage: recalculatePercentage(brightness)

    // get device on mount
    Process {
        command: ["brightnessctl", "-m", "-c", "backlight"]
        running: true
        stdout: StdioCollector {
            onStreamFinished: {
                const values = this.text.split(",");
                root.device = values[0];
                root.maxBrightness = values[4];
            }
        }
    }

    FileView {
        watchChanges: true
        path: root.device ? `/sys/class/backlight/${root.device}/actual_brightness` : ""
        onFileChanged: reload()
        onLoaded: root.brightness = parseInt(text())
    }

    Process {
        id: setBrightnessProcess
        running: false
    }

    function setValue(value) {
        setBrightnessProcess.command = ["brightnessctl", "set", value];
        setBrightnessProcess.running = true;
        root.percentage = recalculatePercentage(value);
    }

    function recalculatePercentage(value) {
        if (maxBrightness === 0)
            return 0;
        return value / maxBrightness;
    }
}
