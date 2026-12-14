pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Wayland
import qs.widgets

Singleton {
    id: root

    property PanelWindow bar
    property Switchable centerSwitchable
    property PanelWindow logoutMenu
    property PanelWindow wpSelector
}
