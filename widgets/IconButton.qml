import QtQuick
import QtQuick.Controls

import qs.widgets as Widgets
import qs.config as Config

Button {
    id: root

    property int size: Config.Style.Size.Medium

    property string materialIcon

    function implicitBgColor() {
        if (!root.enabled) {
            return Config.Settings.colors.background;
        }
        if (root.pressed) {
            return Config.Settings.colors.surfaceSunken;
        }
        if (root.hovered || root.highlighted) {
            return Config.Settings.colors.surfaceRaised;
        }
        return Config.Settings.colors.surface;
    }

    property color bgColor: implicitBgColor()

    contentItem: Row {
        spacing: 8
        leftPadding: 8
        rightPadding: 8
        Widgets.MaterialIcon {
            id: iconItem
            anchors.verticalCenter: parent.verticalCenter
            verticalAlignment: Text.AlignVCenter
            font.pointSize: 32
            text: root.materialIcon
        }
        Widgets.Text {
            anchors.verticalCenter: parent.verticalCenter
            leftPadding: (root.indicator ? root.indicator.width : 0) + root.spacing
            verticalAlignment: Text.AlignVCenter
            horizontalAlignment: Text.AlignHCenter
            elide: Text.ElideRight
            text: root.text
            size: root.size
        }
    }

    background: Rectangle {
        id: bgRect
        implicitWidth: 100
        implicitHeight: Config.Style.buttonSize(root.size)
        color: root.bgColor
        border.color: Config.Settings.colors.border
        border.width: 2
        radius: Config.Style.buttonRadius
        Behavior on color {
            ColorAnimation {
                duration: 200
            }
        }
    }
}
