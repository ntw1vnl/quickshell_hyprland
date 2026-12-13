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

    Variants {
        model: Quickshell.screens
        Bar {
            id: bar
            required property ShellScreen modelData
            screen: modelData

            function isDisplayedOnCurrenScreen() {
                //INFO: somehow the current monitor focused state is false even though the monitor's active workspace is focused
                return Hyprland.monitorFor(bar.screen).activeWorkspace.focused;
            }

            Connections {
                target: hyprlandShortcuts
                function onToggleBarVisibilityRequested() {
                    if (bar.isDisplayedOnCurrenScreen()) {
                        bar.visible = !bar.visible;
                    }
                }
                function onDisplayNextCenterModuleRequested() {
                    if (bar.isDisplayedOnCurrenScreen()) {
                        bar.centerSwitchableModule.displayNext();
                    }
                }
            }
        }
    }

    Variants {
        model: Quickshell.screens
        Wallpaper {
            required property ShellScreen modelData
            screen: modelData
        }
    }

    LogoutMenu {}

    LockScreen {}

    WallpaperSelector {}

    BatteryNotifier {}

    HyprlandShortcuts {
        id: hyprlandShortcuts
    }

    NotificationCenter {}

    IpcHandlers {}

    OsdManager {
        popup: osdPopup
    }

    OsdPopup {
        id: osdPopup
    }
}
