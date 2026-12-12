import Quickshell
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

    Bar {}

    LogoutMenu {}

    LockScreen {}

    Wallpaper {}

    WallpaperSelector {}

    BatteryNotifier {}

    HyprlandShortcuts {}

    NotificationCenter {}

    IpcHandlers {}

    OsdManager {
        popup: osdPopup
    }

    OsdPopup {
        id: osdPopup
    }
}
