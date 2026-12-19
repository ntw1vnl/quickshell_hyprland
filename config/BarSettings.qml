import QtQuick

QtObject {
    id: root

    property string name: "" //used to create ipc handlers
    property bool duplicateOnAllMonitors: true
    property string screen: "" //this will be ignored if duplicateOnAllMonitors is true

    property list<var> leftModules
    property list<var> centerModules
    property list<var> rightModules
}
