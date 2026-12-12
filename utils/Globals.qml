pragma Singleton

import QtQuick
import Quickshell

import qs.bar
import qs.widgets
import qs.wallpaper
import qs

Singleton {
    id: root

    property Bar bar
    property Switchable centerSwitchable
    property LogoutMenu logoutMenu
    property WallpaperSelector wpSelector
    property LockScreen lockScreen

    readonly property SystemClock clock: SystemClock {
        precision: SystemClock.Minutes
    }
}
