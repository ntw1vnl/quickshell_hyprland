pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Hyprland

import "./" as Services
import qs.utils as Utils

QtObject {
    id: root

    signal toggleBarVisibilityRequested

    property GlobalShortcut toggleBarShortcut: GlobalShortcut {
        description: "Toggles bar visibility"
        name: "toggleBar"
        onPressed: {
            root.toggleBarVisibilityRequested();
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
