pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Networking

import qs.config as Config
import qs.config.modules
import qs.utils as Utils
import qs.widgets as Widgets

import "root:/utils/Utils.js" as UtilsJS

Widgets.Chip {
    id: root

    padding: 4
    enableHover: true

    property WifiCfg settings
    readonly property WifiDevice device: Networking.devices.values.find(device => device.type === DeviceType.Wifi) ?? null
    readonly property WifiNetwork network: device?.networks.values.find(network => network.connected == true) ?? null

    onLeftClicked: {
        if (!settings.leftClickedCmd || settings.leftClickedCmd.length == 0) {
            return;
        }
        Quickshell.execDetached(settings.leftClickedCmd);
    }

    onRightClicked: {
        if (!settings.rightClickedCmd || settings.rightClickedCmd.length == 0) {
            return;
        }
        Quickshell.execDetached(settings.rightClickedCmd);
    }

    Component {
        id: wifiNameChip
        Widgets.Chip {
            height: root.height - root.padding * 2
            bgColor: Config.Settings.colors.success
            content: Row {
                id: row
                spacing: 4

                Widgets.Text {
                    id: text
                    anchors.verticalCenter: parent.verticalCenter
                    color: Config.Settings.colors.background
                    text: root.network?.name ?? ""
                    font.pointSize: 10
                }
            }
        }
    }

    Component {
        id: wifiNameText
        Widgets.Text {
            anchors.verticalCenter: parent.verticalCenter
            text: root.network?.name ?? ""
            visible: root.settings.displayMode != WifiCfg.DisplayMode.DisplayNone && root.network && (root.network.connected || root.network.state == ConnectionState.Connecting)
        }
    }

    content: Row {
        spacing: 4

        Widgets.MaterialIcon {
            anchors.verticalCenter: parent.verticalCenter
            text: {
                if (!root.device) {
                    return "signal_wifi_off";
                }
                switch (root.device.state) {
                case ConnectionState.Connecting:
                case ConnectionState.Connected:
                    return Utils.MaterialIcons.getWifiConnectedIcon(root.network?.signalStrength);
                case ConnectionState.Disconnected:
                case ConnectionState.Disconnecting:
                    return "signal_wifi_statusbar_not_connected";
                case ConnectionState.Unknown:
                    return "signal_wifi_off";
                }
            }
            font.pointSize: 16
        }

        Loader {
            anchors.verticalCenter: parent.verticalCenter
            width: item ? item.implicitWidth : 0
            sourceComponent: {
                if (root.settings.displayMode != WifiCfg.DisplayMode.DisplayName) {
                    return undefined;
                }
                switch (root.settings.displayNameStyle) {
                case WifiCfg.DisplayNameStyle.DisplayNameChip:
                    return wifiNameChip;
                case WifiCfg.DisplayNameStyle.DisplayNameText:
                    return wifiNameText;
                }
            }
        }
    }
}
