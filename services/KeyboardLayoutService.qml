pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property string currentLayout: ""
    property string activeKeymap: ""
    property bool notifyLayoutChange: true

    property QtObject internal: QtObject {
        id: internal
        property bool firstTime: true
    }

    function update() {
        getStatusProc.running = true;
    }

    function switchNextLayout() {
        switchLayoutProc.running = true;
    }

    onActiveKeymapChanged: {
        if (internal.firstTime) {
            internal.firstTime = false;
            return;
        }
        if (root.notifyLayoutChange) {
            Quickshell.execDetached(["notify-send", "-u", "low", `Keyboard layout : ${activeKeymap}`]);
        }
    }

    readonly property Process switchLayout: Process {
        id: switchLayoutProc
        running: false
        command: ["hyprctl", "switchxkblayout", "current", "next"]

        onExited: function (exitCode, exitStatus) {
            root.update();
        }
    }

    readonly property Process getStatusProc: Process {
        id: getStatusProc
        running: true
        command: ["hyprctl", "devices", "-j"]
        stdout: StdioCollector {
            onStreamFinished: {
                const json = JSON.parse(text);
                if (!json) {
                    console.error(`error parsing json`);
                    return;
                }
                const keyboards = json["keyboards"];
                if (!keyboards) {
                    console.error(`keyboards prop not found`);
                    return;
                }
                const mainKeyboard = keyboards.find(kbd => kbd.main);
                if (!mainKeyboard) {
                    console.error(`could not find main keyboard`);
                    return;
                }
                const layouts = mainKeyboard["layout"].split(",");
                const idx = mainKeyboard["active_layout_index"];
                const layout = layouts[idx];
                if (!layout) {
                    console.log(`error finding layout`);
                    return;
                }
                root.currentLayout = layout;
                root.activeKeymap = mainKeyboard["active_keymap"];
            }
        }
    }
}
