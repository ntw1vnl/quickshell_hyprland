pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property alias battery: adapter.battery
    property alias location: adapter.location
    property alias bar: adapter.bar
    property alias style: adapter.style
    property alias wallpaper: adapter.wallpaper
    property alias logoutMenu: adapter.logoutMenu
    property alias lockScreen: adapter.lockScreen
    property alias wallpaperSelector: adapter.wallpaperSelector
    property alias notifications: adapter.notifications
    property alias osd: adapter.osd

    property Theme theme: Style.getThemeByName(style.theme, style.customThemes)

    readonly property ColorPalette colors: theme?.palette ?? Style.defaultTheme.palette

    property BarSettings defaultBarCfg
    property list<BarSettings> perMonitorBarCfg

    signal configLoaded

    FileView {
        path: Quickshell.shellPath("config.json")
        watchChanges: true
        onFileChanged: reload()

        onLoaded: {
            root.configLoaded();
        }

        JsonAdapter {
            id: adapter

            property JsonObject bar: JsonObject {
                property bool enabled: true
                property var defaultBar //obj
                property var perMonitor //array

                onDefaultBarChanged: {
                    const str = JSON.stringify(defaultBar);
                    const normalized = JSON.parse(str);
                    if (!normalized || typeof normalized !== "object") {
                        console.error(`Unexpected value for 'defaultBar' : ${str}`);
                        return;
                    }
                    const cfg = BarJsonParser.parseBarObj(normalized);
                    if (!cfg) {
                        console.error(`error parsing bar config`);
                        return;
                    }
                    if (cfg.name === "") {
                        cfg.name = "default";
                    }
                    root.defaultBarCfg = cfg;
                }

                onPerMonitorChanged: {
                    const str = JSON.stringify(perMonitor);
                    const normalized = JSON.parse(str);
                    if (!normalized || !Array.isArray(normalized)) {
                        console.error(`Error parsing 'bar' configuration : 'perMonitor' value is expected to be of array type.`);
                        return;
                    }
                    for (let i = 0; i < normalized.length; i++) {
                        const cfg = BarJsonParser.parseBarObj(normalized[i]);
                        if (cfg) {
                            root.perMonitorBarCfg.push(cfg);
                        }
                    }
                }
            }

            property JsonObject battery: JsonObject {
                property bool notifyLowBattery: true
                property real warningTreshold: 0.25
                property real criticalTreshold: 0.10
                property real urgentTreshold: 0.03
                property JsonObject notifier: JsonObject {
                    property int warningIntervalSecs: 300
                    property int criticalIntervalSecs: 60
                    property int urgentIntervalSecs: 20
                }
            }
            property JsonObject location: JsonObject {
                property string latitude
                property string longitude
            }
            property JsonObject style: JsonObject {
                property string theme: "catpuccin-mocha"
                property list<var> customThemes
            }
            property JsonObject wallpaper: JsonObject {
                property bool enabled: true
            }
            property JsonObject logoutMenu: JsonObject {
                property bool enabled: true
            }
            property JsonObject lockScreen: JsonObject {
                property bool enabled: true
            }
            property JsonObject wallpaperSelector: JsonObject {
                property bool enabled: true
            }
            property JsonObject notifications: JsonObject {
                property bool enabled: true
            }
            property JsonObject osd: JsonObject {
                property bool enabled: true
            }
        }
    }
}
