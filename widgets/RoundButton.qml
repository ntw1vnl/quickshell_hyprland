import QtQuick
import QtQuick.Controls as QQC

import qs.widgets as Widgets
import qs.config as Config

QQC.RoundButton {
    id: root

    property int size: Config.Style.Size.Medium

    function implicitBgColor() {
        if (!root.enabled) {
            return Config.Settings.colors.background;
        }
        if (root.pressed) {
            return Config.Settings.colors.surfaceSunken;
        }
        if (root.hovered) {
            return Config.Settings.colors.surfaceRaised;
        }
        return Config.Settings.colors.surface;
    }

    property color bgColor: implicitBgColor()

    contentItem: Widgets.Text {
        leftPadding: root.indicator.width + root.spacing
        padding: 0
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
        text: root.text
        size: root.size
    }

    background: Rectangle {
        id: bgRect
        implicitWidth: implicitHeight
        implicitHeight: Config.Style.buttonSize(root.size)
        radius: height / 2
        color: root.bgColor
        visible: !root.flat || root.down || root.highlighted || root.hovered
        Behavior on color {
            ColorAnimation {
                duration: 200
            }
        }
    }
}
