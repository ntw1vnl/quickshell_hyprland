import QtQuick
import Quickshell

import qs.config as Config

PopupWindow {
    id: root

    default property alias contentData: inner.data

    property real spacing: 8
    property real padding: 16

    anchor.rect.x: (anchor.item.width - width) / 2
    anchor.rect.y: anchor.item.height + spacing

    implicitWidth: background.implicitWidth
    implicitHeight: background.implicitHeight

    color: "transparent"
    grabFocus: true
    visible: true

    Rectangle {
        id: background
        implicitWidth: inner.childrenRect.width + root.padding * 2
        implicitHeight: inner.childrenRect.height + root.padding * 2
        color: Config.Settings.theme.palette.background
        radius: Config.Style.buttonRadius
        Item {
            id: inner
            anchors.fill: parent
            anchors.margins: root.padding
        }
    }
}
