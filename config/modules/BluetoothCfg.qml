import QtQuick

QtObject {
    id: root

    enum DisplayMode {
        DisplayFull, // name + icon + battery level
        DisplayName, // name + icon
        DisplayBattery, // icon + battery
        DisplayIconOnly, // icon only
        DisplayNone // display nothing
    }

    property string displayMode: BluetoothCfg.DisplayMode.DisplayIconOnly
    property bool batteryLevelAsBackground: true
    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
    // expected array of Objects as :
    // {
    //  "pattern": "regex",
    //  "alias": "replacement"
    // }
    property list<var> deviceAliases
}
