import QtQuick
import Quickshell.Io

// TODO: Add description
QtObject {
    id: root

    //The final ipc target name shoul be of the form "prefix_${name}
    required property string name
    required property IpcHandler ipcHandler

    property var itemRefs: []

    signal requestDestruction

    Component.onCompleted: {
        itemRefs.forEach(item => {
            item.aboutToBeDestroyed.connect(function () {
                root.__clearItemOnDestruction(item);
            });
        });
    }

    function registerItem(item) {
        item.aboutToBeDestroyed.connect(function () {
            root.__clearItemOnDestruction(item);
        });
        itemRefs.push(item);
    }

    function isItemRegistered(item) {
        return itemRefs.indexOf(item) != -1;
    }

    function unregisterItem(item) {
        let index = itemRefs.indexOf(item);
        if (index === -1) {
            return;
        }
        itemRefs.splice(index, 1);
    }

    function __clearItemOnDestruction(item) {
        let arr = root.itemRefs;
        let index = arr.indexOf(item);
        if (index > -1) {
            arr.splice(index, 1);
        }
        if (arr.length == 0) {
            root.requestDestruction();
        }
    }
}
