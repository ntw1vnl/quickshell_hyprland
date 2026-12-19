import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.config as Config
import qs.widgets as Widgets

Widgets.Popup {
    id: root

    property date now: new Date()
    property date displayedDate: now

    //TODO: add keyboard handling

    function nextMonth() {
        displayedDate = new Date(displayedDate.getFullYear(), displayedDate.getMonth() + 1, 1);
    }

    function previousMonth() {
        displayedDate = new Date(displayedDate.getFullYear(), displayedDate.getMonth() - 1, 1);
    }

    function resetDate() {
        displayedDate = now;
    }

    onVisibleChanged: {
        if (!visible) {
            resetDate();
        }
    }

    ColumnLayout {
        width: 360

        RowLayout {
            Layout.fillWidth: true
            Widgets.MaterialButton {
                text: "chevron_left"
                size: 34
                flat: true
                onClicked: {
                    root.previousMonth();
                }
            }
            Widgets.Text {
                Layout.fillWidth: true
                horizontalAlignment: Text.AlignHCenter
                text: grid.title
                font.pointSize: 18
                TapHandler {
                    onTapped: {
                        resetDate();
                    }
                }
            }
            Widgets.MaterialButton {
                text: "chevron_right"
                size: 34
                flat: true
                onClicked: {
                    root.nextMonth();
                }
            }
        }

        GridLayout {
            id: layout
            Layout.fillWidth: true
            Layout.fillHeight: true
            columns: 2
            columnSpacing: 8
            rowSpacing: 8

            DayOfWeekRow {
                locale: grid.locale
                Layout.column: 1
                Layout.fillWidth: true
                delegate: Widgets.Text {
                    required property string shortName
                    text: shortName
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.pointSize: 12
                }
            }

            WeekNumberColumn {
                month: grid.month
                year: grid.year
                locale: grid.locale
                Layout.fillHeight: true
                delegate: Widgets.Text {
                    required property int weekNumber
                    text: weekNumber
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    font.pointSize: 12
                }
            }

            MonthGrid {
                id: grid
                Layout.fillWidth: true
                Layout.fillHeight: true
                locale: Qt.locale("en_GB")
                month: root.displayedDate.getMonth()//Dnow.getMonth()
                year: root.displayedDate.getFullYear()
                delegate: Item {
                    required property var model
                    Rectangle {
                        id: background
                        anchors.centerIn: parent
                        radius: height / 2
                        visible: model.today
                        implicitHeight: 26
                        implicitWidth: 26
                        color: Config.Settings.colors.primary
                    }
                    Widgets.Text {
                        z: background + 1
                        anchors.centerIn: parent
                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter
                        color: {
                            if (model.today) {
                                return Config.Settings.colors.background;
                            } else if (model.month === grid.month) {
                                return Config.Settings.colors.textPrimary;
                            }
                            return Config.Settings.colors.textSecondary;
                        }
                        text: model.day
                        font.bold: model.today
                        font.pointSize: 11
                    }
                }
            }
        }
    }
}
