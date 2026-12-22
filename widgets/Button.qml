import QtQuick
import QtQuick.Controls as QQC

import qs.widgets as Widgets
import qs.config as Config

QQC.Button {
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
        leftPadding: (root.indicator ? root.indicator.width : 0) + root.spacing
        verticalAlignment: Text.AlignVCenter
        horizontalAlignment: Text.AlignHCenter
        elide: Text.ElideRight
        text: root.text
        size: root.size
    }

    background: Rectangle {
        id: bgRect
        implicitWidth: 100
        implicitHeight: Config.Style.buttonSize(root.size)
        // opacity: enabled ? 1 : 0.3
        color: root.bgColor
        Behavior on color {
            ColorAnimation {
                duration: 200
            }
        }
        radius: Config.Style.buttonRadius
    }
}
