import QtQuick

QtObject {
    id: root

    enum DisplayMode {
        DisplayName,
        DisplayNone
    }

    property int displayMode: WiredNetworkCfg.DisplayMode.DisplayNone
    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
}
