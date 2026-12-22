pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland

import qs.config as Config
import qs.services as Services
import qs.utils as Utils
import qs.widgets as Widgets

PanelWindow {
    id: root
    WlrLayershell.layer: WlrLayer.Overlay

    anchors {
        bottom: true
        left: true
        right: true
    }

    margins.bottom: Math.round(screen.height * 0.10)
    implicitHeight: rect.implicitHeight
    implicitWidth: rect.implicitWidth
    exclusionMode: ExclusionMode.Ignore
    screen: Utils.HyprlandHelper.getFocusedScreen()
    color: "transparent"
    visible: false

    function display() {
        visible = true;
        timer.restart();
    }

    Connections {
        target: Services.AudioService
        function onDisplayOsdRequested() {
            contentLoader.source = "OsdVolume.qml";
            root.display();
        }
    }

    Connections {
        target: Services.BrightnessService
        function onDisplayOsdRequested() {
            contentLoader.source = "OsdBrightness.qml";
            root.display();
        }
    }

    Timer {
        id: timer
        interval: 1000
        onTriggered: {
            root.visible = false;
        }
    }

    Rectangle {
        id: rect

        anchors.horizontalCenter: parent.horizontalCenter

        color: Config.Settings.theme.palette.background
        border.width: 2
        border.color: Config.Settings.theme.palette.border
        radius: Config.Style.buttonRadius

        implicitWidth: 380
        implicitHeight: contentLoader.implicitHeight + 24

        Loader {
            id: contentLoader
            width: parent.width
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.leftMargin: 16
            anchors.rightMargin: 16
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
