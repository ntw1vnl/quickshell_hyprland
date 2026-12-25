pragma ComponentBehavior: Bound

import QtQuick

import qs.config.modules
import qs.config as Config
import qs.popups as Popups
import qs.utils as Utils
import qs.services as Services
import qs.widgets as Widgets

Widgets.Chip {
    id: root

    leftPadding: 8
    rightPadding: 8
    enableHover: true

    onLeftClicked: {
        Services.KeyboardLayoutService.switchNextLayout();
    }

    content: Row {
        spacing: 4

        Widgets.MaterialIcon {
            id: icon
            anchors.verticalCenter: parent.verticalCenter
            font.pointSize: 14
            text: "keyboard"
        }

        Widgets.Text {
            verticalAlignment: Text.AlignVCenter
            text: Services.KeyboardLayoutService.currentLayout
        }
    }
}
