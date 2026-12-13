pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Hyprland

import "./" as Services
import qs.utils as Utils

QtObject {
    id: root

    signal toggleBarVisibilityRequested
    signal displayNextCenterModuleRequested

    property GlobalShortcut lockscreen: GlobalShortcut {
        description: "Displays the lockscreen"
        name: "lockscreen"
        onPressed: {
            const obj = Utils.Globals.lockScreen;
            if (obj) {
                obj.locked = true;
            }
        }
    }

    property GlobalShortcut toggleLogoutMenu: GlobalShortcut {
        description: "Toggles logout menu"
        name: "toggleLogoutMenu"
        onPressed: {
            const obj = Utils.Globals.logoutMenu;
            if (obj) {
                obj.visible = !obj.visible;
            }
        }
    }

    property GlobalShortcut toggleWallpaperSelector: GlobalShortcut {
        description: "Toggles wallpaper selector"
        name: "toggleWallpaperSelector"
        onPressed: {
            const obj = Utils.Globals.wpSelector;
            if (obj) {
                obj.visible = !obj.visible;
            }
        }
    }

    property GlobalShortcut toggleBarShortcut: GlobalShortcut {
        description: "Toggles bar visibility"
        name: "toggleBar"
        onPressed: {
            root.toggleBarVisibilityRequested();
        }
    }

    property GlobalShortcut toggleCenterModule: GlobalShortcut {
        description: "Displays next center module in bar"
        name: "nextCenterBarModule"
        onPressed: {
            root.displayNextCenterModuleRequested();
        }
    }

    property GlobalShortcut refreshAvailableUpdatesShortcut: GlobalShortcut {
        description: "Refreshes the available updates"
        name: "refreshAvailableUpdates"
        onPressed: {
            Services.UpdateHandler.refresh();
        }
    }
}
