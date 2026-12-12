pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Io

import qs.config as Config
import qs.utils as Utils
import qs.widgets as Widgets

Widgets.Chip {
    id: root

    leftPadding: 16
    rightPadding: 16
    enableHover: true

    readonly property JsonObject settings: Config.Settings.modules.clock
    readonly property string defaultFormat: "ddd dd - hh:mm"
    property string format: settings.format ?? defaultFormat

    content: Widgets.Text {
        id: text
        verticalAlignment: Text.AlignVCenter
        text: Qt.formatDateTime(Utils.Globals.clock.date, root.format)
    }
}
