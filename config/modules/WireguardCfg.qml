import QtQuick

QtObject {
    id: root

    enum DisplayMode {
        DisplayAll, //Display all available wireguard connections
        DisplayPreferred //Only display wireguard connections defined in "preferredConnections" array
    }

    property int displayMode: WireguardCfg.DisplayMode.DisplayAll
    property bool displayOnlyActiveConnections: false
    property string displayPattern
    property list<string> preferredConnections
    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
}
