import QtQuick

import qs.config as Config

Image {
    id: root

    source: Config.Cache.wallpaperPath
    fillMode: Image.PreserveAspectCrop
    asynchronous: true
}
