pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Hyprland

import qs.config as Config

Singleton {
    id: root

    function getFocusedScreen(): ShellScreen {
        const focusedMonitor = Hyprland.focusedMonitor;
        if (!focusedMonitor) {
            return null;
        }
        for (let i = 0; i < Quickshell.screens.length; i++) {
            const screen = Quickshell.screens[i];
            if (Hyprland.monitorFor(screen) == focusedMonitor) {
                return screen;
            }
        }
        return null;
    }
}
