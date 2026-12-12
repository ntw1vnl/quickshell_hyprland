import QtQuick
import QtQuick.Layouts
import QtQuick.Controls as QQC

import qs.widgets as Widgets
import qs.config as Config
import "impl"

TextFieldBackground {
    id: root

    property alias textField: textField
    property alias button: buttonItem

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 16
        anchors.rightMargin: 16

        QQC.TextField {
            id: textField
            Layout.fillWidth: true
            background: Item {}
            font.bold: true
            color: Config.Settings.colors.textPrimary
        }

        Widgets.MaterialButton {
            id: buttonItem
            Layout.alignment: Qt.AlignCenter
            flat: true
        }
    }
}

