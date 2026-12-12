import QtQuick

import qs.widgets as Widgets
import qs.config as Config

Rectangle {
    id: root

    property int size: Config.Style.Size.Medium

    implicitWidth: 100
    implicitHeight: Config.Style.buttonSize(root.size)
    border.color: Config.Settings.theme.palette.border
    border.width: 2
    color: Config.Settings.colors.surface
    radius: Config.Style.buttonRadius
}
