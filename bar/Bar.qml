import QtQuick
import Quickshell
import Quickshell.Widgets
import Quickshell.Io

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

    // property alias centerSwitchableModule: centerSwitchableModule
    property real spacing: 4

    function createObject(modelData, parent) {
        if (typeof modelData == 'object' && modelData.hasOwnProperty("modules")) {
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
        } else if (modelData === "battery") {
            return batteryComp.createObject(parent);
        } else if (modelData === "bluetooth") {
            return bluetoothComp.createObject(parent);
        } else if (modelData === "clock") {
            return clockComp.createObject(parent);
        } else if (modelData === "mpris") {
            return mprisComp.createObject(parent);
        } else if (modelData === "nightlight") {
            return nightlightComp.createObject(parent);
        } else if (modelData === "systemTray") {
            return systemTrayComp.createObject(parent);
        } else if (modelData === "updates") {
            return updatesComp.createObject(parent);
        } else if (modelData === "volume") {
            return volumeComp.createObject(parent);
        } else if (modelData === "weather") {
            return weatherComp.createObject(parent);
        } else if (modelData === "windowInfo") {
            return windowInfoComp.createObject(parent);
        } else if (modelData === "wifi") {
            return wifiComp.createObject(parent);
        } else if (modelData === "wireguard") {
            return wireguardComp.createObject(parent);
        } else if (modelData === "wiredNetwork") {
            return wiredNetworkComp.createObject(parent);
        } else if (modelData === "workspaces") {
            return workspacesComp.createObject(parent);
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
        // delegate: Loader {
        //     required property var modelData
        //     width: item.visible ? item.implicitWidth : 0
        //     sourceComponent: {
        //         // console.log(`modelData = ${modelData}`);
        //         // console.log(`modelData json = ${JSON.stringify(modelData)}`);
        //         // console.log(`modelData.switchable = ${modelData.switchable}`);
        //         // console.log(`modelData keys = ${Object.keys(modelData)}`);
        //         // if (modelData instanceof JsonObject) {
        //         //     console.log(`modelData is JsonObject : ${modelData}`);
        //         // }
        //         // if (typeof modelData == 'object' && modelData.hasOwnProperty("switchable") && Array.isArray(modelData.switchable)) {
        //         if (typeof modelData == 'object' && modelData.hasOwnProperty("switchable")) {
        //             const switchable = modelData.switchable;
        //
        //             console.log(`switchable.length = ${switchable.length}`);
        //             if (typeof modelData.switchable == 'object') {
        //                 console.log(`modelData.switchable is object`);
        //             }
        //             console.log(`modelData : ${modelData}`);
        //             console.log(`Object.keys(modelData.switchable) : ${Object.keys(modelData.switchable)}`);
        //             console.log(`Object.values(modelData.switchable) : ${Object.values(modelData.switchable)}`);
        //             console.log(`Object.entries(modelData.switchable) : ${Object.entries(modelData.switchable)}`);
        //             console.log(`modelData.switchable.toString() : ${modelData.switchable.toString()}`);
        //             console.log(`modelData.switchable : ${modelData.switchable}`);
        //             console.log(`Array.isArray(modelData.switchable) : ${Array.isArray(modelData.switchable)}`);
        //         } else if (modelData === "battery") {
        //             return batteryComp;
        //         } else if (modelData === "bluetooth") {
        //             return bluetoothComp;
        //         } else if (modelData === "clock") {
        //             return clockComp;
        //         } else if (modelData === "mpris") {
        //             return mprisComp;
        //         } else if (modelData === "nightlight") {
        //             return nightlightComp;
        //         } else if (modelData === "systemTray") {
        //             return systemTrayComp;
        //         } else if (modelData === "updates") {
        //             return updatesComp;
        //         } else if (modelData === "volume") {
        //             return volumeComp;
        //         } else if (modelData === "weather") {
        //             return weatherComp;
        //         } else if (modelData === "windowInfo") {
        //             return windowInfoComp;
        //         } else if (modelData === "wifi") {
        //             return wifiComp;
        //         } else if (modelData === "wireguard") {
        //             return wireguardComp;
        //         } else if (modelData === "wiredNetwork") {
        //             return wiredNetworkComp;
        //         } else if (modelData === "workspaces") {
        //             return workspacesComp;
        //         }
        //     }
        // }
    }

    Row {
        id: leftModules
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing
        ModuleRepeater {
            moduleList: Config.Settings.bar.modules.left
        }
    }

    Row {
        id: centerModules
        anchors.verticalCenter: parent.verticalCenter
        // anchors.left: parent.left
        // anchors.leftMargin: 800
        anchors.horizontalCenter: parent.horizontalCenter
        spacing: root.spacing

        ModuleRepeater {
            moduleList: Config.Settings.bar.modules.center
        }
        // Widgets.Switchable {
        //     id: centerSwitchableModule
        //     items: [
        //         Modules.Clock {},
        //         Modules.Weather {},
        //         Modules.WindowInfo {}
        //     ]
        // }
    }

    Row {
        id: rightModules
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.spacing

        ModuleRepeater {
            moduleList: Config.Settings.bar.modules.right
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
