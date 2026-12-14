import Quickshell
import Quickshell.Wayland
import QtQuick

import qs.services as Services
import qs.config as Config

PanelWindow {
    id: root

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Background
    color: Config.Settings.theme.palette.background

    WallpaperImage {
        anchors.fill: parent
        visible: source != ""
    }
}
