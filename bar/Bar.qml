import QtQuick
import Quickshell
import Quickshell.Widgets

import qs.config as Config
import qs.config.modules as ModulesCfg
import qs.bar.modules as Modules
import qs.utils as Utils
import qs.widgets as Widgets

PanelWindow {
    id: root

    Component.onDestruction: {
        aboutToBeDestroyed();
    }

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

    property Config.BarSettings barSettings

    onBarSettingsChanged: {
        if (!barSettings || !Utils.Globals.ipcManager) {
            return;
        }
        const handler = Utils.Globals.ipcManager.findBarHandlerForBar(root);
        if (handler) {
            handler.unregisterItem(root);
        }
        if (barSettings.name != "") {
            Utils.Globals.ipcManager.registerBarHandler(barSettings.name, root);
        }
    }

    property real spacing: 4

    signal aboutToBeDestroyed

    function toggleVisible() {
        visible = !visible;
    }

    function createObject(modelData, parent = null) {
        if (modelData instanceof ModulesCfg.StackCfg) {
            let children = [];
            modelData.modules.forEach(elt => {
                const child = createObject(elt);
                children.push(child);
            });
            let itemStack = itemStackComp.createObject(parent, {
                "items": children,
                "name": modelData.name ?? ""
            });
            return itemStack;
        } else if (modelData instanceof ModulesCfg.ClockCfg) {
            let obj = clockComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.WorkspacesCfg) {
            let obj = workspacesComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.MprisCfg) {
            let obj = mprisComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.NightLightCfg) {
            let obj = nightlightComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.UpdatesCfg) {
            let obj = updatesComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.VolumeCfg) {
            let obj = volumeComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.BluetoothCfg) {
            let obj = bluetoothComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.WifiCfg) {
            let obj = wifiComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.WiredNetworkCfg) {
            let obj = wiredNetworkComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.WireguardCfg) {
            let obj = wireguardComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.SystemTrayCfg) {
            let obj = systemTrayComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.BatteryCfg) {
            let obj = batteryComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.WindowInfoCfg) {
            let obj = windowInfoComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.WeatherCfg) {
            let obj = weatherComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        } else if (modelData instanceof ModulesCfg.KeyboardLayoutCfg) {
            let obj = keyboardLayoutComp.createObject(parent, {
                settings: modelData
            });
            return obj;
        }
    }

    component ModuleRepeater: Repeater {
        required property list<var> moduleList
        model: moduleList
        delegate: WrapperItem {
            required property var modelData
            child: createObject(modelData, this)
            implicitWidth: child.visible ? child.implicitWidth : 0
        }
    }

    Row {
        id: leftModules
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing
        ModuleRepeater {
            moduleList: root.barSettings?.leftModules ?? []
        }
    }

    Row {
        id: centerModules
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: root.spacing

        ModuleRepeater {
            moduleList: root.barSettings?.centerModules ?? []
        }
    }

    Row {
        id: rightModules
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing

        ModuleRepeater {
            moduleList: root.barSettings?.rightModules ?? []
        }
    }

    Component {
        id: itemStackComp
        Widgets.ItemStack {}
    }

    Component {
        id: batteryComp
        Modules.Battery {}
    }

    Component {
        id: bluetoothComp
        Modules.Bluetooth {}
    }

    Component {
        id: clockComp
        Modules.Clock {}
    }

    Component {
        id: keyboardLayoutComp
        Modules.KeyboardLayout {}
    }

    Component {
        id: mprisComp
        Modules.Mpris {}
    }

    Component {
        id: nightlightComp
        Modules.NightLight {}
    }

    Component {
        id: systemTrayComp
        Modules.SystemTray {}
    }

    Component {
        id: updatesComp
        Modules.Updates {}
    }

    Component {
        id: volumeComp
        Modules.Volume {}
    }

    Component {
        id: weatherComp
        Modules.Weather {}
    }

    Component {
        id: windowInfoComp
        Modules.WindowInfo {}
    }

    Component {
        id: wifiComp
        Modules.Wifi {}
    }

    Component {
        id: wireguardComp
        Modules.Wireguard {}
    }

    Component {
        id: wiredNetworkComp
        Modules.WiredNetwork {}
    }

    Component {
        id: workspacesComp
        Modules.Workspaces {}
    }
}
