import QtQuick
import Quickshell

import qs.config as Config

Loader {
    id: root
    active: true

    sourceComponent: internal.singleBar ? singleBarComp : multipleBarComp

    QtObject {
        id: internal

        readonly property bool singleBar: !Config.Settings.defaultBarCfg?.duplicateOnAllMonitors && Config.Settings.perMonitorBarCfg.length === 0

        function findBarSettings(screen) {
            const list = Config.Settings.perMonitorBarCfg;
            for (let i = 0; i < list.length; i++) {
                const setting = list[i];
                if (setting.screen == screen) {
                    return setting;
                }
            }
            return null;
        }
    }

    Component {
        id: singleBarComp
        Bar {
            barSettings: Config.Settings.defaultBarCfg
        }
    }

    Component {
        id: multipleBarComp
        Variants {
            model: Quickshell.screens
            Loader {
                id: barLoader
                required property ShellScreen modelData
                property Config.BarSettings cfg: internal.findBarSettings(modelData.name) ?? (Config.Settings.defaultBarCfg?.duplicateOnAllMonitors ? Config.Settings.defaultBarCfg : null)
                active: cfg !== null
                sourceComponent: Bar {
                    screen: barLoader.modelData
                    barSettings: barLoader.cfg
                }
            }
        }
    }
}
