import QtQuick

QtObject {
    id: root

    enum DisplayMode {
        DisplayFull, // name + icon + level
        DisplayIcon, // icon + level
        DisplayIconOnly, // icon
        DisplayNone
    }

    property int displayMode: BatteryCfg.DisplayMode.DisplayFull
    property bool ignoreBluetoothDevices: true
    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
}
