pragma Singleton

import QtQuick
import "root:/utils/Utils.js" as UtilsJS
import "./modules"

QtObject {
    id: root

    function createObject(url) {
        const component = Qt.createComponent(url);
        if (component.status !== Component.Ready) {
            console.error(`Error creating component : ${component.errorString()}`);
            return null;
        }
        return component.createObject();
    }

    function parseBarArray(arr) {
        let ret = new Array();
        for (let i = 0; i < arr.length; i++) {
            const elt = arr[i];
            if (elt === null || typeof elt !== "object") {
                console.error(`Unexpected value in bar array, expected object but got : ${JSON.stringify(elt)}`);
            } else {
                const bar = parseBarObj(elt);
                if (bar) {
                    ret.push(bar);
                }
            }
        }
        return ret;
    }

    function parseBarObj(obj) {
        let barCfg = createObject("./BarSettings.qml");
        if (!barCfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "name")) {
            barCfg.name = obj["name"];
            console.log(`has name prop : ${barCfg.name}`);
        }
        if (UtilsJS.objHasBoolProperty(obj, "duplicateOnAllMonitors")) {
            barCfg.duplicateOnAllMonitors = obj["duplicateOnAllMonitors"];
        } else if (UtilsJS.objHasStringProperty(obj, "screen")) {
            barCfg.screen = obj["screen"];
        }
        if (!UtilsJS.objHasObjectProperty(obj, "modules")) {
            console.error(`Missing 'modules' property on 'bar' object : ${JSON.stringify(obj)}`);
            return null;
        }
        parseModulesObj(obj["modules"], barCfg);
        return barCfg;
    }

    function parseModulesObj(obj, barCfg) {
        if (UtilsJS.objHasObjectProperty(obj, "left")) {
            const arr = parseModuleArr(obj["left"]);
            if (arr) {
                barCfg.leftModules = arr;
            }
        }
        if (UtilsJS.objHasObjectProperty(obj, "center")) {
            const arr = parseModuleArr(obj["center"]);
            if (arr) {
                barCfg.centerModules = arr;
            }
        }
        if (UtilsJS.objHasObjectProperty(obj, "right")) {
            const arr = parseModuleArr(obj["right"]);
            if (arr) {
                barCfg.rightModules = arr;
            }
        }
    }

    function parseModuleArr(arr) {
        let modulesCfg = new Array();
        for (let i = 0; i < arr.length; i++) {
            const elt = arr[i];
            if (elt === null || typeof elt !== "object") {
                console.warn(`Unexpected value in module array, expected object but got : ${JSON.stringify(elt)}`);
            } else {
                let obj = parseModuleObj(elt);
                if (obj) {
                    modulesCfg.push(obj);
                }
            }
        }
        return modulesCfg;
    }

    function parseModuleObj(obj) {
        if (!UtilsJS.objHasStringProperty(obj, "type")) {
            console.error(`Error with module 'type' property. Either the property does not exist or is not of type "string": ${JSON.stringify(obj)}`);
            return null;
        } else {
            const type = obj["type"];
            if (type === "clock") {
                return parseClockSettings(obj);
            } else if (type === "workspaces") {
                return parseWorkspaceSettings(obj);
            } else if (type === "mpris") {
                return parseMprisSettings(obj);
            } else if (type === "nightlight") {
                return parseNightLightSettings(obj);
            } else if (type === "updates") {
                return parseUpdatesSettings(obj);
            } else if (type === "volume") {
                return parseVolumeSettings(obj);
            } else if (type === "bluetooth") {
                return parseBluetoothSettings(obj);
            } else if (type == "wifi") {
                return parseWifiSettings(obj);
            } else if (type == "wirednetwork") {
                return parseWiredNetworkSettings(obj);
            } else if (type == "wireguard") {
                return parseWireguardSettings(obj);
            } else if (type == "systemtray") {
                return parseSystemTraySettings(obj);
            } else if (type == "battery") {
                return parseBatterySettings(obj);
            } else if (type == "stack") {
                return parseStackSettings(obj);
            } else if (type == "windowinfo") {
                return parseWindowInfoSettings(obj);
            } else if (type == "weather") {
                return parseWeatherSettings(obj);
            } else if (type == "keyboardlayout") {
                return parseKeyboardLayoutSettings(obj);
            }
            console.error(`Invalid 'type' value found : ${type}`);
        }
        return null;
    }

    function parseBatterySettings(obj) {
        let cfg = createObject("modules/BatteryCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(BatteryCfg.DisplayMode, "BatteryCfg.DisplayMode", obj["displayMode"], BatteryCfg.DisplayMode.DisplayFull);
        }
        if (UtilsJS.objHasBoolProperty(obj, "ignoreBluetoothDevices")) {
            cfg.ignoreBluetoothDevices = obj["ignoreBluetoothDevices"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        return cfg;
    }

    function parseBluetoothSettings(obj) {
        let cfg = createObject("modules/BluetoothCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(BluetoothCfg.DisplayMode, "BluetoothCfg.DisplayMode", obj["displayMode"], BluetoothCfg.DisplayMode.DisplayIconOnly);
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        if (UtilsJS.objHasBoolProperty(obj, "batteryLevelAsBackground")) {
            cfg.batteryLevelAsBackground = obj["batteryLevelAsBackground"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "deviceAliases")) {
            cfg.deviceAliases = obj["deviceAliases"];
        }
        return cfg;
    }

    function parseClockSettings(obj) {
        let cfg = createObject("modules/ClockCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty("format")) {
            cfg.format = obj["format"];
        }
        return cfg;
    }

    function parseKeyboardLayoutSettings(obj) {
        let cfg = createObject("modules/KeyboardLayoutCfg.qml");
        if (!cfg) {
            return null;
        }
        return cfg;
    }

    function parseMprisSettings(obj) {
        let cfg = createObject("modules/MprisCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasBoolProperty(obj, "displayProgressBar")) {
            cfg.displayProgressBar = obj["displayProgressBar"];
        }
        if (UtilsJS.objHasBoolProperty(obj, "ignoreBrowsers")) {
            cfg.ignoreBrowsers = obj["ignoreBrowsers"];
        }
        if (UtilsJS.objHasBoolProperty(obj, "alwaysPrioritizeMediaPlayers")) {
            cfg.alwaysPrioritizeMediaPlayers = obj["alwaysPrioritizeMediaPlayers"];
        }
        if (UtilsJS.objHasNumberProperty(obj, "maxDisplayTextWidth")) {
            cfg.maxDisplayTextWidth = obj["maxDisplayTextWidth"];
        }
        return cfg;
    }

    function parseNightLightSettings(obj) {
        let cfg = createObject("modules/NightLightCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(NightLightCfg.DisplayMode, "NightLight.DisplayMode", obj["displayMode"], NightLightCfg.DisplayMode.DisplayProfileNotIdentity);
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        return cfg;
    }

    function parseUpdatesSettings(obj) {
        let cfg = createObject("modules/UpdatesCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        if (UtilsJS.objHasNumberProperty(obj, "minTreshold")) {
            cfg.minTreshold = obj["minTreshold"];
        }
        if (UtilsJS.objHasNumberProperty(obj, "warningTreshold")) {
            cfg.warningTreshold = obj["warningTreshold"];
        }
        if (UtilsJS.objHasNumberProperty(obj, "criticalTreshold")) {
            cfg.criticalTreshold = obj["criticalTreshold"];
        }
        return cfg;
    }

    function parseStackSettings(obj) {
        let cfg = createObject("modules/StackCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "name")) {
            cfg.name = obj["name"];
        }
        if (!UtilsJS.objHasArrayProperty(obj, "modules")) {
            console.error(`Missing 'modules' property for 'stack' module`);
            return null;
        }
        const arr = parseModuleArr(obj["modules"]);
        if (arr) {
            cfg.modules = arr;
        }
        return cfg;
    }

    function parseSystemTraySettings(obj) {
        let cfg = createObject("modules/SystemTrayCfg.qml");
        if (!cfg) {
            return null;
        }
        return cfg;
    }

    function parseVolumeSettings(obj) {
        let cfg = createObject("modules/VolumeCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(VolumeCfg.DisplayMode, "VolumeCfg.DisplayMode", obj["displayMode"], VolumeCfg.DisplayMode.DisplayIconOnly);
        }
        if (UtilsJS.objHasStringProperty(obj, "deviceDisplayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(VolumeCfg.DeviceDisplayMode, "VolumeCfg.DeviceDisplayMode", obj["deviceDisplayMode"], VolumeCfg.DeviceDisplayMode.DeviceDisplayIconOnly);
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        return cfg;
    }

    function parseWeatherSettings(obj) {
        let cfg = createObject("modules/WeatherCfg.qml");
        if (!cfg) {
            return null;
        }
        return cfg;
    }

    function parseWifiSettings(obj) {
        let cfg = createObject("modules/WifiCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(WifiCfg.DisplayMode, "WifiCfg.DisplayMode", obj["displayMode"], WifiCfg.DisplayMode.DisplayNone);
        }
        if (UtilsJS.objHasStringProperty(obj, "displayNameStyle")) {
            cfg.displayNameStyle = UtilsJS.enumStringToValue(WifiCfg.DisplayNameStyle, "WifiCfg.DisplayNameStyle", obj["displayNameStyle"], WifiCfg.DisplayNameStyle.DisplayNameChip);
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        return cfg;
    }

    function parseWindowInfoSettings(obj) {
        let cfg = createObject("modules/WindowInfoCfg.qml");
        if (!cfg) {
            return null;
        }
        return cfg;
    }

    function parseWiredNetworkSettings(obj) {
        let cfg = createObject("modules/WiredNetworkCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(WiredNetworkCfg.DisplayMode, "WiredNetworkCfg.DisplayMode", obj["displayMode"], WiredNetworkCfg.DisplayMode.DisplayNone);
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        return cfg;
    }

    function parseWireguardSettings(obj) {
        let cfg = createObject("modules/WireguardCfg.qml");
        if (!cfg) {
            return null;
        }
        if (UtilsJS.objHasStringProperty(obj, "displayMode")) {
            cfg.displayMode = UtilsJS.enumStringToValue(WireguardCfg.DisplayMode, "WireguardCfg.DisplayMode", obj["displayMode"], WireguardCfg.DisplayMode.DisplayAll);
        }
        if (UtilsJS.objHasBoolProperty(obj, "displayOnlyActiveConnections")) {
            cfg.displayOnlyActiveConnections = obj["displayOnlyActiveConnections"];
        }
        if (UtilsJS.objHasStringProperty(obj, "displayPattern")) {
            cfg.displayPattern = obj["displayPattern"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "preferredConnections")) {
            cfg.preferredConnections = obj["preferredConnections"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "leftClickedCmd")) {
            cfg.leftClickedCmd = obj["leftClickedCmd"];
        }
        if (UtilsJS.objHasArrayProperty(obj, "rightClickedCmd")) {
            cfg.rightClickedCmd = obj["rightClickedCmd"];
        }
        return cfg;
    }

    function parseWorkspaceSettings(obj) {
        let cfg = createObject("modules/WorkspacesCfg.qml");
        if (!cfg) {
            return null;
        }
        return cfg;
    }
}
