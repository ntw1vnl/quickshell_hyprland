import QtQuick

import qs.config as Config

Text {
    id: root

    property int size: Config.Style.Size.Medium
    property bool highlight: false
    property color highlightColor: Config.Settings.colors.textSecondary
    property color regularColor: Config.Settings.colors.textPrimary

    color: !enabled ? Config.Settings.colors.textMuted : highlight ? highlightColor : regularColor
    font.bold: true
    font.pointSize: Config.Style.fontPointSize(root.size)
    verticalAlignment: Text.AlignVCenter
}
