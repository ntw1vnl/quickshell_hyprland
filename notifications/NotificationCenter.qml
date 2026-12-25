pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Wayland
import Quickshell.Services.Notifications

import qs.widgets as Widgets
import qs.config as Config

PanelWindow {
    id: root
    WlrLayershell.layer: WlrLayer.Overlay

    anchors.top: true
    anchors.right: true

    color: "transparent"

    implicitWidth: 440
    implicitHeight: column.implicitHeight + 2 * column.anchors.margins

    ListModel {
        id: notificationModel
    }

    NotificationServer {
        id: server
        actionsSupported: true
        actionIconsSupported: true
        bodyImagesSupported: true
        imageSupported: true
        onNotification: function (notification: Notification) {
            notification.tracked = true;
            notification.closed.connect(function (reason) {
                for (let i = 0; i < notificationModel.count; i++) {
                    if (notificationModel.get(i).notification == notification) {
                        notificationModel.remove(i, 1);
                    }
                }
            });
            notificationModel.insert(0, {
                "notification": notification
            });
        }
    }

    Column {
        id: column
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.margins: 12
        spacing: 8

        Repeater {
            model: notificationModel

            delegate: NotificationPopup {
                required property Notification modelData
                notification: modelData
                anchors.right: parent.right
            }
        }
    }
}
