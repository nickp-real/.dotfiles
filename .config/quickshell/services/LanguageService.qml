pragma Singleton

import Quickshell
import Quickshell.Io

Singleton {
    id: root
    property string keyboardLanguage
    readonly property string hyprSocketPath: `${Quickshell.env("XDG_RUNTIME_DIR")}/hypr/${Quickshell.env("HYPRLAND_INSTANCE_SIGNATURE")}/.socket2.sock`

    Socket {
        path: root.hyprSocketPath
        connected: true
        parser: SplitParser {
            onRead: line => {
                if (!line.startsWith("activelayout"))
                    return;

                root.keyboardLanguage = line.slice(line.indexOf(",") + 1).slice(0, 2);
            }
        }

        onError: error => console.warn("[LanguageService]: socket error, ", error)
    }

    Process {
        id: keyboardLanguageProcess
        running: true
        command: ["hyprctl", "-j", "devices"]
        stdout: StdioCollector {
            onStreamFinished: {
                const keyboards = JSON.parse(text).keyboards;
                const main = keyboards.find(keyboard => keyboard.main);

                if (main == undefined)
                    return;

                root.keyboardLanguage = main.active_keymap.slice(0, 2);
            }
        }
    }
}
