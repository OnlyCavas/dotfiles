import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import qs.config

Slider {
    id: control

    Layout.fillWidth: true

    from: 0
    to: 1
    value: 0.67

    topPadding: 0
    bottomPadding: 0

    background: Rectangle {
        x: control.leftPadding
        y: (control.availableHeight - height) / 2

        implicitWidth: 200
        implicitHeight: 6

        width: control.availableWidth
        height: implicitHeight
        radius: 2
        color: "#3b3554"

        Rectangle {
            width: control.visualPosition * parent.width
            height: parent.height
            color: Theme.border
            radius: 2
        }
    }

    handle: Rectangle {
        x: control.leftPadding + control.visualPosition * (control.availableWidth - width)
        y: (control.availableHeight - height) / 2

        implicitWidth: 25
        implicitHeight: 25
        radius: width / 2

        color: Theme.bgAlt
        border.color: Theme.bgMuted
        border.width: 2
    }

    HoverHandler {
        cursorShape: Qt.PointingHandCursor
    }
}
