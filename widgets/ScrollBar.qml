import QtQuick
import QtQuick.Controls

import qs.config

ScrollBar {
    id: root

    contentItem: Rectangle {
        implicitWidth: 6
        implicitHeight: 100
        radius: width / 2
        color: root.pressed ? Settings.theme.palette.textPrimary : Settings.theme.palette.textMuted
    }

    background: Rectangle {
        implicitWidth: 6
        radius: width / 2
        color: Settings.theme.palette.surfaceRaised
    }
}
