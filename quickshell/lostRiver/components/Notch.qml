pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.config

Pane {
    id: root

    default property alias content: layout.data
    readonly property real cornerRadius: height / 2
    property alias notchSpacing: layout.spacing

    Layout.fillHeight: true
    horizontalPadding: cornerRadius

    background: Rectangle {
        color: Theme.bgAlt

        radius: 12

        border.color: Theme.border
        border.width: 2
    }

    RowLayout {
        id: layout
        spacing: 8

        anchors.verticalCenter: parent.verticalCenter
    }
}
