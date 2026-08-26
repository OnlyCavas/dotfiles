import QtQuick

import qs.config

Rectangle {
    implicitWidth: Theme.dockIconSize
    implicitHeight: Theme.dockIconSize

    radius: Theme.dockIconSize * 0.28
    color: hover.hovered ? Theme.border : Theme.fgMuted

    Behavior on color {
        ColorAnimation {
            duration: 120
        }
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }
}
