pragma ComponentBehavior: Bound

import QtQuick
import Quickshell

import qs.config as Config
import qs.config.modules
import qs.utils as Utils
import qs.widgets as Widgets
import qs.services as Services

import "root:/utils/Utils.js" as UtilsJS

Widgets.Chip {
    id: root

    property NightLightCfg settings

    visible: {
        switch (settings.displayMode) {
        case NightLightCfg.DisplayMode.DisplayAlways:
            return true;
        case NightLightCfg.DisplayMode.DisplayProfileNotIdentity:
            return !Services.NightLightService.isIdentityProfile;
        }
    }

    enableHover: true

    onLeftClicked: {
        if (!settings.leftClickedCmd || settings.leftClickedCmd.length == 0) {
            return;
        }
        Quickshell.execDetached(settings.leftClickedCmd);
    }

    onRightClicked: {
        if (!settings.rightClickedCmd || settings.rightClickedCmd.length == 0) {
            return;
        }
        Quickshell.execDetached(settings.rightClickedCmd);
    }

    QtObject {
        id: internal
    }

    content: Row {
        spacing: 4

        Widgets.MaterialIcon {
            anchors.verticalCenter: parent.verticalCenter
            font.pointSize: 16
            text: "dark_mode"
            color: Config.Settings.colors.danger
        }
    }
}
