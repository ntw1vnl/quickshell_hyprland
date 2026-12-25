pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Io

import qs.services as Services
import qs.utils as Utils
import qs.widgets as Widgets
import qs.bar

import "private"

QtObject {
    id: root

    Component.onCompleted: {
        Utils.Globals.ipcManager = this;
    }

    function findBarHandlerForBar(item: Bar) {
        return barHandlers.find(handler => handler.isItemRegistered(item));
    }

    function findBarHandlerForName(name: string) {
        return __findMultiItemHandler(barHandlers, "bar", name);
    }

    function registerStackHandler(name: string, item: Widgets.ItemStack) {
        __registerMultiItemHandler(item, stackHandlers, name, "stack", itemStackIpcHandlerComp);
    }

    function registerBarHandler(name: string, item: Bar) {
        __registerMultiItemHandler(item, barHandlers, name, "bar", barIpcHandlerComp);
    }

    function __findMultiItemHandler(array, prefix, name: string) {
        return array.find(handler => handler.ipcHandler.target === `${prefix}_${name}`);
    }

    function __registerMultiItemHandler(item, array, name: string, prefix: string, handlerComp) {
        let handler = __findMultiItemHandler(array, prefix, name);
        if (handler) {
            handler.registerItem(item);
        } else {
            const handler = handlerComp.createObject(root, {
                "name": name,
                "itemRefs": [item]
            });
            handler.requestDestruction.connect(function () {
                let index = array.indexOf(handler);
                if (index > -1) {
                    array.splice(index, 1);
                }
                handler.destroy();
            });
            array.push(handler);
        }
    }

    property Component itemStackIpcHandlerComp: Component {
        id: itemStackIpcHandlerComp
        MultiItemIpcHandler {
            ipcHandler: IpcHandler {
                target: `stack_${name}`
                function next(): void {
                    itemRefs.forEach(item => {
                        item.displayNext();
                    });
                }
            }
        }
    }

    property Component barIpcHandlerComp: Component {
        id: barIpcHandlerComp
        MultiItemIpcHandler {
            ipcHandler: IpcHandler {
                target: `bar_${name}`
                function toggle() {
                    itemRefs.forEach(item => {
                        item.toggleVisible();
                    });
                }
            }
        }
    }

    property var stackHandlers: []
    property var barHandlers: []

    property IpcHandler nightlightHandler: IpcHandler {
        target: "nightlight"
        function refreshStatus(): void {
            Services.NightLightService.refreshStatus();
        }
    }

    property IpcHandler keyboardLayoutHandler: IpcHandler {
        target: "keyboard"
        function nextLayout(): void {
            Services.KeyboardLayoutService.switchNextLayout();
        }
    }

    property IpcHandler display: IpcHandler {
        target: "display"

        function lockscreen(): void {
            const obj = Utils.Globals.lockScreen;
            if (obj) {
                obj.locked = true;
            }
        }

        function logoutmenu(): void {
            const obj = Utils.Globals.logoutMenu;
            if (obj) {
                obj.visible = !obj.visible;
            }
        }

        function wallpaper(type: string): void {
            if (type === "grid") {
                const obj = Utils.Globals.wpSelector;
                if (obj) {
                    obj.visible = !obj.visible;
                }
            }
        }
    }

    // OSD
    property IpcHandler volumeHandler: IpcHandler {
        target: "volume"

        function up(): void {
            Services.AudioService.volumeUp();
        }

        function down(): void {
            Services.AudioService.volumeDown();
        }

        function toggleMute(): void {
            Services.AudioService.toggleMute();
        }
    }

    property IpcHandler brightnessHandler: IpcHandler {
        target: "brightness"

        function up(): void {
            Services.BrightnessService.brightnessUp();
        }

        function down(): void {
            Services.BrightnessService.brightnessDown();
        }
    }
}
