import QtQuick

QtObject {
    id: root

    enum DeviceDisplayMode {
        DeviceDisplayFull,
        DeviceDisplayIconOnly,
        DeviceDisplayNone
    }

    enum DisplayMode {
        DisplayFull,
        DisplayIconOnly
    }

    property int displayMode: VolumeCfg.DisplayMode.DisplayIconOnly
    property int deviceDisplayMode: VolumeCfg.DeviceDisplayMode.DeviceDisplayIconOnly
    property list<string> leftClickedCmd
}
