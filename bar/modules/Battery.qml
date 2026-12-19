pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.UPower
import Quickshell.Wayland

import qs.config as Config
import qs.utils as Utils
import qs.widgets as Widgets

import "root:/utils/Utils.js" as UtilsJS

Widgets.Chip {
    id: root

    enum DisplayMode {
        DisplayFull, // name + icon + level
        DisplayIcon, // icon + level
        DisplayIconOnly, // icon
        DisplayNone
    }

    readonly property JsonObject settings: Config.Settings.bar.battery
    readonly property var displayDevice: UPower.displayDevice
    readonly property var devices: UPower.devices
    readonly property bool charging: root.displayDevice.state == UPowerDeviceState.Charging
    readonly property real chargeLevel: root.displayDevice.percentage

    property int displayMode: UtilsJS.enumStringToValue(Battery.DisplayMode, "Battery.DisplayMode", settings.displayMode, Battery.DisplayMode.DisplayNone)
    property bool ignoreBluetoothDevices: settings.ignoreBluetoothDevices
    property color foreground: charging ? Config.Settings.colors.success : Utils.Display.batteryLevelTextColor(chargeLevel)

    enableHover: true

    Component.onDestruction: {
        console.log(`battery on destruction : ${root}`)
    }

    onLeftClicked: {
        if (!settings.leftClickedCmd || settings.leftClickedCmd.length == 0) {
            Utils.Globals.logoutMenu.visible = true;
        } else {
            Quickshell.execDetached(settings.leftClickedCmd);
        }
    }

    onRightClicked: {
        idleInhibitor.enabled = !idleInhibitor.enabled;
    }

    IdleInhibitor {
        id: idleInhibitor
        window: Utils.Globals.bar
    }

    component BatteryLevelChip: Widgets.Chip {
        id: chip

        required property string model
        required property real battery
        required property int type
        required property bool isBluetoothDevice

        property color foreground: Config.Settings.colors.background

        visible: {
            if (root.ignoreBluetoothDevices && isBluetoothDevice) {
                return false;
            }
            return type != UPowerDeviceType.LinePower && type != UPowerDeviceType.Battery;
        }

        height: root.height - root.padding * 2
        bgColor: Utils.Display.batteryLevelBgColor(battery)

        content: Row {
            spacing: 4

            Widgets.Text {
                anchors.verticalCenter: parent.verticalCenter
                visible: root.displayMode == Battery.DisplayMode.DisplayFull
                text: chip.model
                color: chip.foreground
                font.pointSize: 10
            }
            Widgets.MaterialIcon {
                anchors.verticalCenter: parent.verticalCenter
                text: Utils.MaterialIcons.getUPowerDeviceIcon(chip.type)
                color: chip.foreground
                font.pointSize: 12
            }
            Widgets.Text {
                anchors.verticalCenter: parent.verticalCenter
                visible: root.displayMode == Battery.DisplayMode.DisplayFull || root.displayMode == Battery.DisplayMode.DisplayIcon
                text: Utils.Display.formatPercentage(chip.battery)
                color: chip.foreground
                font.pointSize: 10
            }
        }
    }

    content: Row {
        spacing: 4

        Widgets.MaterialIcon {
            id: icon
            anchors.verticalCenter: parent.verticalCenter
            font.pointSize: 14
            text: root.charging ? Utils.MaterialIcons.getBatteryChargingIcon(root.chargeLevel) : Utils.MaterialIcons.getBatteryIcon(root.chargeLevel)
            color: root.foreground
        }

        Widgets.Text {
            anchors.verticalCenter: parent.verticalCenter
            text: Utils.Display.formatPercentage(root.chargeLevel)
            color: root.foreground
        }

        Widgets.MaterialIcon {
            id: idleInhibitorIcon
            anchors.verticalCenter: parent.verticalCenter
            font.pointSize: 13
            text: "lock_clock"
            color: Config.Settings.colors.success
            visible: idleInhibitor.enabled
        }

        Row {
            anchors.verticalCenter: parent.verticalCenter
            spacing: 4
            visible: root.displayMode != Battery.DisplayMode.DisplayNone
            Repeater {
                model: root.devices
                delegate: BatteryLevelChip {
                    required property var modelData
                    model: modelData.model
                    battery: modelData.percentage
                    type: modelData.type
                    isBluetoothDevice: modelData.nativePath.startsWith("/org/bluez")
                }
            }
        }
    }
}
