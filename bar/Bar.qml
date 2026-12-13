import QtQuick
import Quickshell

import qs.config as Config
import qs.bar.modules as Modules
import qs.utils as Utils
import qs.widgets as Widgets

PanelWindow {
    id: root

    anchors {
        top: true
        left: true
        right: true
    }

    margins {
        left: spacing
        right: spacing
    }

    implicitHeight: 32
    color: "transparent"
    // color: Config.Settings.theme.palette.surface
    aboveWindows: false

    property alias centerSwitchableModule: centerSwitchableModule
    property real spacing: 4

    Row {
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing
        Modules.Workspaces {}
        Modules.Mpris {}
    }

    Row {
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: root.spacing
        Widgets.Switchable {
            id: centerSwitchableModule
            items: [
                Modules.Clock {},
                Modules.Weather {},
                Modules.WindowInfo {}
            ]
        }
    }

    Row {
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing
        Modules.NightLight {}
        Modules.Updates {}
        Modules.Volume {}
        Modules.Bluetooth {}
        Modules.Wifi {}
        Modules.WiredNetwork {}
        Modules.Wireguard {}
        Modules.SystemTray {}
        Modules.Battery {}
    }
}
