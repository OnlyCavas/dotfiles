import QtQuick
import QtQuick.Layouts

import qs.config

Rectangle {
    id: root

    enum Variant {
        Default,
        Ghost,
        Danger,
        Accent
    }

    default property alias content: layout.data

    /* Button Properties */

    property int padding: 8
    property bool active: false
    property int variant: StyledButton.Default
    property int cornerRadius: 12

    readonly property int animationDuration: 150

    signal clicked

    /* Button Styles */

    property var overrides: ({})

    readonly property var styles: ({
            [StyledButton.Default]: {
                bg: Theme.bg,
                bgActive: Theme.success,
                border: "transparent",
                fg: Theme.fgMuted,
                fgActive: Theme.accent
            },
            [StyledButton.Ghost]: {
                bg: Theme.bg,
                bgActive: Theme.accent,
                border: Theme.border,
                fg: Theme.fg,
                fgActive: Theme.accent
            }
        })

    Layout.preferredWidth: implicitWidth
    Layout.preferredHeight: implicitHeight
    implicitHeight: layout.implicitHeight + root.padding
    implicitWidth: layout.implicitWidth + root.padding

    radius: root.cornerRadius

    /* Style Configuration */

    readonly property var currentStyle: Object.assign({}, styles[variant], overrides)

    color: active ? currentStyle.bgActive : currentStyle.bg
    border.width: currentStyle.border === "transparent" ? 0 : 1
    border.color: currentStyle.border

    readonly property color fgColor: active ? currentStyle.fgActive : currentStyle.fg

    states: [
        State {
            name: "pressed"
            when: clickArea.pressed
            PropertyChanges {
                root.color: Qt.darker(active ? currentStyle.bgActive : currentStyle.bg, 1.5)
            }
        },
        State {
            name: "hovered"
            when: clickArea.containsMouse
            PropertyChanges {
                root.color: Qt.darker(active ? currentStyle.bgActive : currentStyle.bg, 0.5)
            }
        }
    ]

    RowLayout {
        id: layout
        spacing: 8

        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter
    }

    MouseArea {
        id: clickArea

        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        anchors.fill: parent
        onClicked: root.clicked()
    }

    /* Animations */

    Behavior on color {
        ColorAnimation {
            duration: root.animationDuration
        }
    }
}
