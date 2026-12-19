pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Io
import Quickshell.Widgets

WrapperItem {
    id: root

    property list<Item> items
    property string name: ""

    Component {
        id: ipcHandlerComp
        IpcHandler {
            function next(): void {
                root.displayNext();
            }
            Component.onDestruction: {
                console.log(`IpcHandler destruction: ${this}`);
            }
        }
    }

    Component.onCompleted: {
        if (root.name != "") {
            const ipcHandler = ipcHandlerComp.createObject(root, {
                "target": `stack_${root.name}`
            });
        }
    }

    Component.onDestruction: {
        console.log(`switchable onDestruction : ${this}`);
        for (let i = 0; i < items.length; i++) {
            let item = items[i];
            console.log(`item at ${i} = ${item}`);
            console.log(`item at ${i} parent = ${item.parent}`);
            if (item.parent == null) {
                item.destroy();
            }
        }
    }

    onItemsChanged: {
        if (items && items.length > 0) {
            internal.currentIndex = 0;
        }
        console.log(`switchable items changed : ${items}`);
        for (let i = 0; i < items.length; i++) {
            // items[i].parent = root;
            console.log(`item at ${i} = ${items[i]}`);
            console.log(`item at ${i} parent = ${items[i].parent}`);
        }
    }

    property QtObject internal: QtObject {
        id: internal
        property int currentIndex: -1

        onCurrentIndexChanged: {
            console.log(`currentIndex = ${currentIndex}`);
        }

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

    onChildChanged: {
        console.log(`switchable child changed : ${child}`);
    }

    TapHandler {
        acceptedButtons: Qt.RightButton
        onTapped: function (eventPoint, button) {
            root.displayNext();
        }
    }
}

// StackLayout {
//     id: root
//
//     implicitWidth: currentIndex != -1 ? children[currentIndex].implicitWidth : 0
//     implicitHeight: currentIndex != -1 ? children[currentIndex].implicitHeight : 0
//
//     onImplicitWidthChanged: {
//         console.log(`switchable implicitWidth changed: ${implicitWidth}`);
//     }
//
//     onImplicitHeightChanged: {
//         console.log(`switchable implicitHeight changed: ${implicitHeight}`);
//     }
//
//     onCurrentIndexChanged: {
//         console.log(`switchable currentIndex changedd : ${currentIndex}, child = ${children[currentIndex]}`)
//     }
//
//     TapHandler {
//         acceptedButtons: Qt.RightButton
//         onTapped: function (eventPoint, button) {
//             root.displayNext();
//         }
//     }
//
//     function displayNext() {
//         currentIndex = getNextIndex();
//     }
//
//     function getNextIndex() {
//         if (currentIndex + 1 == children.length) {
//             return 0;
//         }
//         return currentIndex + 1;
//     }
// }

