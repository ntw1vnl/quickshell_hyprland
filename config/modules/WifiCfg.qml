import QtQuick

QtObject {
    id: root

    enum DisplayMode {
        DisplayName,
        DisplayNone
    }

    enum DisplayNameStyle {
        DisplayNameText,
        DisplayNameChip
    }

    property int displayMode: WifiCfg.DisplayMode.DisplayNone
    property int displayNameStyle: WifiCfg.DisplayNameStyle.DisplayNameChip
    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
}
