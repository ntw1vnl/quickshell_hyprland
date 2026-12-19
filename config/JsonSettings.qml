pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    component ClockModule: JsonObject {
        property string format: "ddd dd - hh:mm"
        property list<string> leftClickedCmd
    }

    component UpdatesModule: JsonObject {
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
        property int minTreshold: 0
        property int warningTreshold: 25
        property int criticalTreshold: 50
    }

    component BluetoothModule: JsonObject {
        property string displayMode: "DisplayIconOnly"
        property bool batteryLevelAsBackground: true
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
        // expected array of Objects as :
        // {
        //  "pattern": "regex",
        //  "alias": "replacement"
        // }
        property list<var> deviceAliases
    }

    component WifiModule: JsonObject {
        property string displayMode: "DisplayNone"
        property string displayNameStyle: "DisplayNameChip"
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
    }

    component WiredNetworkModule: JsonObject {
        property string displayMode: "DisplayNone"
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
    }

    component Wireguard: JsonObject {
        property string displayMode: "DisplayAll"
        property bool displayOnlyActiveConnections: false
        property string displayPattern
        property list<string> preferredConnections
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
    }

    component VolumeModule: JsonObject {
        property string displayMode: "DisplayIconOnly"
        property string deviceDisplayMode: "DeviceDisplayIconOnly"
        property list<string> leftClickedCmd
    }

    component BatteryModule: JsonObject {
        property string displayMode: "DisplayFull"
        property bool ignoreBluetoothDevices: false
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
    }

    component MprisModule: JsonObject {
        property bool displayProgressBar: true
        property bool ignoreBrowsers: false
        property bool alwaysPrioritizeMediaPlayers: false
        property real maxDisplayTextWidth: 200
    }

    component NightLightModule: JsonObject {
        property string displayMode: "DisplayProfileNotIdentity"
        property list<string> leftClickedCmd
        property list<string> rightClickedCmd
    }

    component BarConfig: QtObject {
        property string screen: ""
        property bool duplicateOnAllScreens: false
        property var leftModules: []
        property var centerModules: []
        property var rightModules: []
    }

    Component {
        id: barConfigComp
    }

    // component BarSettings: QtObject {
    //     property bool barEnabled: true
    //     property var bars: []
    //     // property bool
    // }

    //Bar
    property bool enableBar: true
    property list<BarConfig> barConfig

    FileView {
        id: file
        path: Quickshell.shellPath(`config.json`)
        onLoaded: {
            internal.parseJson(file.text());
        }
    }

    QtObject {
        id: internal

        function parseJson(text) {
            try {
                const json = JSON.parse(text);
                if (!json || typeof json === "object") {
                    //TODO: log error
                    return;
                }
                if (json.hasOwnProperty("bar")) {
                    parseBar(json["bar"]);
                }
            } catch (e) {
                console.error(e.message);
            }
        }

        function parseBar(bar) {
            if (typeof bar === "object") {
                parseBarObj(bar);
            }
        }

        // function parseBarObj(barObj) {
        //     let barConfig = barConfigComp.createObject(root);
        //     if (barObj.hasOwnProperty("screen")) {
        //         barConfig.screen = barObj["screen"];
        //     } else if (barObj.hasOwnProperty("duplicateOnAllScreens"))
        //         barConfig.duplicateOnAllScreens = barObj["duplicateOnAllScreens"];
        //     }
        //     if (barObj.hasOwnProperty("leftModules") {
        //         let leftModules = parseModules(barObj["leftModules"]);
        //         if (leftModules) {
        //             barConfig.leftModules = leftModules;
        //         }
        //     }
        // }
        //
        // function parseModules(modulesArray) {
        //
        // }

    }
}
