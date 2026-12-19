import QtQuick
import Quickshell.Io

// import "./" as Services
import qs.services as Services
import qs.utils as Utils

QtObject {
    id: root

    property IpcHandler nightlightHandler: IpcHandler {
        target: "nightlight"
        function refreshStatus(): void {
            Services.NightLightService.refreshStatus();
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
