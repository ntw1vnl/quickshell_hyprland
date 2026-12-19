import Quickshell
import Quickshell.Hyprland
import QtQuick

import "bar"
import "config"
import "notifications"
import "osd"
import "services"
import "wallpaper"

ShellRoot {
    id: root

    settings.watchFiles: true

    Connections {
        target: Settings
        function onConfigLoaded() {
            WeatherForecast.getData();
        }
    }

    IpcManager {
        id: ipcManager
    }

    HyprlandShortcuts {
        id: hyprlandShortcuts
    }

    BarHandler {
        id: barHandler
        active: Settings.bar.enabled
    }

    // function isDisplayedOnCurrenScreen() {
    //     //INFO: somehow the current monitor focused state is false even though the monitor's active workspace is focused
    //     return Hyprland.monitorFor(bar.screen).activeWorkspace.focused;
    // }

    Loader {
        active: Settings.wallpaper.enabled
        sourceComponent: Variants {
            model: Quickshell.screens
            Wallpaper {
                required property ShellScreen modelData
                screen: modelData
            }
        }
    }

    Loader {
        active: Settings.logoutMenu.enabled
        sourceComponent: LogoutMenu {}
    }

    Loader {
        active: Settings.lockScreen.enabled
        sourceComponent: LockScreen {}
    }

    Loader {
        active: Settings.wallpaperSelector.enabled
        sourceComponent: WallpaperSelector {}
    }

    Loader {
        active: Settings.battery.notifyLowBattery
        sourceComponent: BatteryNotifier {}
    }

    Loader {
        active: Settings.notifications.enabled
        sourceComponent: NotificationCenter {}
    }

    Loader {
        active: Settings.osd.enabled
        sourceComponent: OsdPopup {}
    }
}
