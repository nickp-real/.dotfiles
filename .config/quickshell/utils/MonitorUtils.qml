pragma Singleton

import Quickshell
import Quickshell.Hyprland

Singleton {
    function isFocused(monitor: ShellScreen): bool {
        return Hyprland.monitorFor(monitor) === Hyprland.focusedMonitor;
    }
}
