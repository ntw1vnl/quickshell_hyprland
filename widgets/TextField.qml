import QtQuick
import QtQuick.Controls

import qs.widgets as Widgets
import qs.config as Config
import "impl"

TextField {
    id: root

    property int size: Config.Style.Size.Medium

    background: TextFieldBackground {
        size: root.size
    }
}
}
