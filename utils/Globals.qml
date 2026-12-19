pragma Singleton

import QtQuick
import Quickshell

import qs.widgets
import qs.wallpaper
import qs.services
import qs

Singleton {
    id: root

    property LogoutMenu logoutMenu: null
    property WallpaperSelector wpSelector: null
    property LockScreen lockScreen: null
    property IpcManager ipcManager: null

    readonly property SystemClock clock: SystemClock {
        precision: SystemClock.Minutes
    }
}
