import QtQuick

QtObject {
    id: root

    //TODO: Add DisplayMode enum for more configuration options

    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
    property int minTreshold: 0
    property int warningTreshold: 25
    property int criticalTreshold: 50
}
