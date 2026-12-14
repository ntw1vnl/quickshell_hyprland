pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell.Services.Pam
import Quickshell.Wayland

import qs.config as Config
import qs.utils as Utils
import qs.widgets as Widgets
import qs.wallpaper as Wallpaper

WlSessionLock {
    id: root

    locked: false

    property int failedAttemptCount: 0
    signal authenticationFailed

    Component.onCompleted: {
        Utils.Globals.lockScreen = root;
    }

    Component.onDestruction: {
        Utils.Globals.lockScreen = null;
    }

    property PamContext pam: PamContext {
        id: pam

        onCompleted: function (result) {
            if (result === PamResult.Failed) {
                root.failedAttemptCount += 1;
                root.authenticationFailed();
            } else if (result === PamResult.Success) {
                root.locked = false;
                root.failedAttemptCount = 0;
            }
        }
    }

    onLockedChanged: {
        if (locked) {
            pam.start();
        }
    }

    surface: WlSessionLockSurface {
        id: surface

        color: Config.Settings.theme.palette.background

        Wallpaper.WallpaperImage {
            id: image
            anchors.fill: parent
            visible: false
        }

        MultiEffect {
            anchors.fill: image
            source: image
            blurEnabled: true
            blur: 1.0
            blurMax: 64
        }

        Column {
            id: clock
            anchors.horizontalCenter: parent.horizontalCenter
            y: (surface.height / 4) - (height / 2)
            spacing: 0
            Widgets.Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.formatDateTime(Utils.Globals.clock.date, "hh:mm")
                font.pointSize: 72
            }
            Widgets.Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.formatDateTime(Utils.Globals.clock.date, "ddd MMM dd yyyy")
                font.pointSize: 22
            }
        }

        Widgets.ButtonTextField {
            id: buttonTextField

            anchors.centerIn: parent
            width: 400
            height: 78

            function tryLogin() {
                if (pam.responseRequired) {
                    pam.respond(textField.text);
                }
            }

            textField {
                cursorDelegate: Item {}
                echoMode: button.checked ? TextInput.Normal : TextInput.Password
                horizontalAlignment: TextInput.AlignHCenter
                font.pointSize: 18
                focus: true
                onAccepted: {
                    tryLogin();
                }
            }

            button {
                checkable: true
                text: button.checked ? "visibility_off" : "visibility"
                iconFont.pointSize: 18
                size: 42
                Keys.onReturnPressed: {
                    tryLogin();
                }
            }

            Widgets.Text {
                id: placeholderLabel
                anchors.centerIn: parent
                visible: parent.textField.text.length === 0
                font.pointSize: parent.textField.font.pointSize
            }

            enabled: pam.responseRequired && state === "enterPassword"

            Connections {
                target: root
                function onAuthenticationFailed() {
                    buttonTextField.textField.clear();
                    buttonTextField.state = "authenticationFailed";
                    stateChangeTimer.start();
                }
            }

            Timer {
                id: stateChangeTimer
                interval: 3000
                onTriggered: {
                    pam.start();
                    buttonTextField.state = "enterPassword";
                }
            }

            state: "enterPassword"
            states: [
                State {
                    name: "enterPassword"
                    PropertyChanges {
                        target: placeholderLabel
                        text: "Enter Password..."
                        color: Config.Settings.theme.palette.textMuted
                    }
                    PropertyChanges {
                        target: buttonTextField.border
                        color: Config.Settings.theme.palette.border
                    }
                    PropertyChanges {
                        target: buttonTextField.button
                        visible: true
                    }
                },
                State {
                    name: "authenticationFailed"
                    PropertyChanges {
                        target: placeholderLabel
                        text: `Authentication failed (${root.failedAttemptCount})`
                        color: Config.Settings.theme.palette.danger
                    }
                    PropertyChanges {
                        target: buttonTextField.border
                        color: Config.Settings.theme.palette.danger
                    }
                    PropertyChanges {
                        target: buttonTextField.button
                        visible: false
                    }
                }
            ]
        }
    }
}
