import QtQuick

QtObject {
    id: root

    enum DisplayMode {
        DisplayProfileNotIdentity,
        DisplayAlways
    }

    property int displayMode: NightLightCfg.DisplayProfileNotIdentity
    property list<string> leftClickedCmd
    property list<string> rightClickedCmd
}
