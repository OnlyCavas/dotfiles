pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import qs.config

Pane {
    id: root
    padding: 0

    readonly property real animDuration: 100
    default property alias content: layout.data
    readonly property real cornerRadius: 7

    /* Button Component Properties */
    property color color: Theme.bgAlt
    signal clicked

    Layout.fillHeight: true
    implicitWidth: root.height

    states: [
        State {
            name: "pressed"
            when: tap.pressed
            PropertyChanges {
                rect.color: Qt.darker(root.color, .5)
            }
        },
        State {
            name: "hovered"
            when: hover.hovered
            PropertyChanges {
                rect.color: Qt.darker(root.color, 1.5)
            }
        }
    ]

    background: Rectangle {
        id: rect
        color: root.color
        radius: root.cornerRadius

        HoverHandler {
            id: hover
            cursorShape: Qt.PointingHandCursor
        }

        Behavior on color {
            ColorAnimation {
                duration: root.animDuration
            }
        }
    }

    RowLayout {
        id: layout
        spacing: 8

        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
    }

    TapHandler {
        id: tap
        onTapped: root.clicked()
    }
}
