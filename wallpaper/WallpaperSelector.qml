import Qt.labs.folderlistmodel
import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Wayland

import qs.utils as Utils
import qs.config as Config
import qs.services as Services
import qs.widgets as Widgets

import "../utils/Utils.js" as UtilsJS

PanelWindow {
    id: root

    WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive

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

    property real imgMiniatureWidth: 180
    property real imgMiniatureHeight: 130
    property real spacing: 16
    property string imgDirPath: Quickshell.env("HOME") + "/Pictures/wallpaper_temp"

    function close() {
        root.visible = false;
    }

    Component.onCompleted: {
        Utils.Globals.wpSelector = root;
    }

    Component.onDestruction: {
        Utils.Globals.wpSelector = null;
    }

    QtObject {
        id: internal

        property string selectedPath: ""
        property int currentWallpaperIndex: getCurrentWallpaperIndex()

        function getCurrentWallpaperIndex() {
            const current = Config.Cache.wallpaperPath;
            if (current == "") {
                return -1;
            }
            for (let i = 0; i < imgDirModel.count; i++) {
                const path = imgDirModel.get(i, "filePath");
                if (path == current) {
                    return i;
                }
            }
            return 0;
        }

        function setWallpaper(index: int) {
            if (index < 0 || index >= imgDirModel.count) {
                return;
            }
            const path = imgDirModel.get(index, "filePath");
            Config.Cache.wallpaperPath = path;
            root.close();
        }
    }

    FolderListModel {
        id: imgDirModel
        caseSensitive: false
        folder: "file://" + root.imgDirPath
        nameFilters: ["*.jpg", "*.png", "*.jpeg", "*.webp"]
        showDirs: false
        showFiles: true
    }

    GridView {
        id: gridView
        anchors.fill: parent
        anchors.margins: 16
        cellWidth: root.imgMiniatureWidth + root.spacing
        cellHeight: root.imgMiniatureHeight + root.spacing
        model: imgDirModel
        clip: true
        focus: root.visible
        currentIndex: internal.currentWallpaperIndex

        ScrollBar.vertical: Widgets.ScrollBar {}

        Keys.onEscapePressed: {
            root.close();
        }

        Keys.onReturnPressed: {
            internal.setWallpaper(currentIndex);
        }

        Keys.onPressed: function (event: KeyEvent) {
            if (event.key === Qt.Key_Q) {
                root.close();
                event.accepted = true;
            } else if (event.key === Qt.Key_Up || event.key === Qt.Key_K) {
                moveCurrentIndexUp();
                event.accepted = true;
            } else if (event.key === Qt.Key_Down || event.key === Qt.Key_J) {
                moveCurrentIndexDown();
                event.accepted = true;
            } else if (event.key === Qt.Key_Left || event.key === Qt.Key_H) {
                moveCurrentIndexLeft();
                event.accepted = true;
            } else if (event.key === Qt.Key_Right || event.key === Qt.Key_L) {
                moveCurrentIndexRight();
                event.accepted = true;
            }
        }

        delegate: Item {
            id: delegate
            required property int index
            required property url fileUrl
            required property string fileName
            readonly property string filePath: fileUrl.toString().replace("file://", "")

            width: column.implicitWidth
            height: column.implicitHeight

            clip: true

            Column {
                id: column
                Rectangle {
                    width: root.imgMiniatureWidth
                    height: root.imgMiniatureHeight
                    color: "transparent"
                    border.color: delegate.GridView.isCurrentItem ? Config.Settings.theme.palette.primary : "transparent"
                    border.width: 4
                    radius: 8

                    Image {
                        anchors.fill: parent
                        anchors.margins: 4
                        source: fileUrl
                        sourceSize.height: parent.height
                        sourceSize.width: parent.width
                        fillMode: Image.PreserveAspectCrop
                        asynchronous: true
                        cache: true
                    }
                }

                Widgets.Text {
                    text: delegate.fileName
                    elide: Text.ElideRight
                    width: parent.width
                }
            }

            HoverHandler {
                onHoveredChanged: {
                    if (hovered) {
                        gridView.currentIndex = index;
                    }
                }
            }

            TapHandler {
                onTapped: {
                    internal.setWallpaper(index);
                }
            }
        }
    }
}
