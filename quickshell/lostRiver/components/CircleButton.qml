import QtQuick
import QtQuick.Layouts

import qs.config

Rectangle {
    id: rootComponent

    property real pixelSize: 50
    property real padding: 0
    signal clicked

    implicitWidth: pixelSize + padding * 2
    implicitHeight: pixelSize + padding * 2
    radius: height / 2

    color: mouseArea.containsMouse ? Qt.alpha(colorSource, 0.22) : Qt.alpha(colorSource, 0.12)
    border.color: mouseArea.containsMouse ? Qt.alpha(colorSource, 0.5) : Qt.alpha(colorSource, 0.25)
    border.width: 1

    y: mouseArea.containsMouse ? -2 : 0

    property color colorSource: Theme.fg

    Behavior on color {
        ColorAnimation {
            duration: 150
        }
    }

    Behavior on border.color {
        ColorAnimation {
            duration: 150
        }
    }

    Behavior on y {
        NumberAnimation {
            duration: 150
            easing.type: Easing.OutQuad
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: rootComponent.clicked()
    }

    default property alias content: layout.data

    RowLayout {
        id: layout
        anchors.centerIn: parent
    }
}
