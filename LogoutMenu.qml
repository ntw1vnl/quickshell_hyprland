pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland

import qs.utils as Utils
import qs.config as Config
import qs.services as Services
import qs.widgets as Widgets

import "utils/Utils.js" as UtilsJS

PanelWindow {
    id: root

    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
    BackgroundEffect.blurRegion: Region {
        item: root.contentItem
    }

    anchors {
        top: true
        left: true
        right: true
        bottom: true
    }

    visible: false
    focusable: visible
    screen: Utils.HyprlandHelper.getFocusedScreen()

    color: UtilsJS.addAlpha(Config.Settings.theme.palette.background, 0.9)

    // color: "transparent"//UtilsJS.addAlpha(Config.Settings.theme.palette.background, 0.9)

    Component.onCompleted: {
        Utils.Globals.logoutMenu = root;
    }

    Component.onDestruction: {
        Utils.Globals.logoutMenu = null;
    }

    function close() {
        root.visible = false;
    }

    QtObject {
        id: internal

        property int currentIndex: 0

        function moveDown() {
            if (currentIndex == model.length - 1) {
                currentIndex = 0;
            } else {
                currentIndex += 1;
            }
        }

        function moveUp() {
            if (currentIndex == 0) {
                currentIndex = model.length - 1;
                return;
            } else {
                currentIndex -= 1;
            }
        }

        function runAction() {
            model[currentIndex].action();
            root.close();
        }
    }

    component EntryItem: Widgets.IconButton {}

    property var model: [
        {
            display: "Shutdown",
            icon: "power_settings_new",
            action: function () {
                Quickshell.execDetached(["sh", "-c", "systemctl poweroff"]);
            }
        },
        {
            display: "Restart",
            icon: "refresh",
            action: function () {
                Quickshell.execDetached(["sh", "-c", "systemctl reboot"]);
            }
        },
        {
            display: "Logout",
            icon: "logout",
            action: function () {
                Quickshell.execDetached(["sh", "-c", "loginctl terminate-user $USER"]);
            }
        },
        {
            display: "Lock",
            icon: "lock",
            action: function () {
                const lockScreen = Utils.Globals.lockScreen;
                if (lockScreen) {
                    lockScreen.locked = true;
                }
            }
        },
        {
            display: "Suspend",
            icon: "bedtime",
            action: function () {
                Quickshell.execDetached(["sh", "-c", "systemctl sleep"]);
            }
        }
    ]

    TapHandler {
        onTapped: {
            root.close();
        }
    }

    Grid {
        id: column
        columns: 1
        spacing: 8
        anchors.centerIn: parent

        focus: root.visible
        Keys.onPressed: function (event: KeyEvent) {
            if (event.key === Qt.Key_Q || event.key === Qt.Key_Escape) {
                root.close();
                event.accepted = true;
            } else if (event.key === Qt.Key_Up || event.key === Qt.Key_K) {
                internal.moveUp();
                event.accepted = true;
            } else if (event.key === Qt.Key_Down || event.key === Qt.Key_J) {
                internal.moveDown();
                event.accepted = true;
            } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                internal.runAction();
                event.accepted = true;
            }
        }

        Repeater {
            model: root.model
            Widgets.IconButton {
                width: 240
                height: 72
                required property int index
                required property var modelData
                text: modelData.display
                materialIcon: modelData.icon
                highlighted: index == internal.currentIndex
                onHoveredChanged: {
                    if (hovered) {
                        internal.currentIndex = index;
                    }
                }
                onClicked: {
                    internal.runAction();
                }
            }
        }
    }
}
