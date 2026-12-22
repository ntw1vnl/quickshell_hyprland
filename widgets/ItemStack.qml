pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Widgets

import qs.config.modules
import qs.utils

WrapperItem {
    id: root

    property list<Item> items
    property string name: ""

    signal aboutToBeDestroyed

    Component.onCompleted: {
        if (root.name != "") {
            Globals.ipcManager.registerStackHandler(root.name, root);
        }
    }

    Component.onDestruction: {
        for (let i = 0; i < items.length; i++) {
            let item = items[i];
            if (item.parent == null) {
                item.destroy();
            }
        }
        aboutToBeDestroyed();
    }

    onItemsChanged: {
        if (items && items.length > 0) {
            internal.currentIndex = 0;
        }
    }

    property QtObject internal: QtObject {
        id: internal
        property int currentIndex: -1

        function getNextIndex() {
            if (currentIndex + 1 == root.items.length) {
                return 0;
            }
            return currentIndex + 1;
        }
    }

    function displayNext() {
        internal.currentIndex = internal.getNextIndex();
    }

    child: internal.currentIndex > -1 ? items[internal.currentIndex] : null

    TapHandler {
        acceptedButtons: Qt.RightButton
        onTapped: function (eventPoint, button) {
            root.displayNext();
        }
    }
}
