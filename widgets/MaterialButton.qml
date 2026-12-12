import QtQuick
import QtQuick.Controls

import qs.widgets as Widgets
import qs.config as Config

Widgets.RoundButton {
    id: root

    property real size: 24
    property alias iconFont: content.font

    implicitWidth: size
    implicitHeight: size

    contentItem: Widgets.MaterialIcon {
        id: content
        anchors.centerIn: parent
        horizontalAlignment: Text.AlignHCenter
        text: root.text
    }
}
