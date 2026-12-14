pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

Singleton {
    id: root

    property alias wallpaperPath: adapter.wallpaperPath

    FileView {
        id: jsonFile
        path: Quickshell.cachePath("cache.json")

        onAdapterUpdated: {
            writeAdapter();
        }

        adapter: JsonAdapter {
            id: adapter
            property string wallpaperPath
        }
    }
}
