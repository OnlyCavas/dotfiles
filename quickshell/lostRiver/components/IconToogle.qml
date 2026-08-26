pragma ComponentBehavior: Bound

import QtQuick

import qs.config

Item {
    id: btn

    readonly property int animationDuration: 200

    property color fg: Theme.fg
    property color fgHover: Theme.accent

    property real pixelSize: Theme.iconFont.pixelSize
    property real padding: 0
    property string activeGlyph
    property string inactiveGlyph
    property bool active: false

    signal toggled

    implicitWidth: pixelSize + padding * 2
    implicitHeight: pixelSize + padding * 2

    anchors.verticalCenter: parent.verticalCenter

    component Glyph: Icon {
        required property string glyph
        required property bool shown

        iconGlyph: glyph
        iconSize: btn.pixelSize
        iconColor: hover.hovered ? btn.fgHover : btn.fg
        opacity: shown ? 1 : 0
        scale: shown ? 1 : 0.6
        anchors.centerIn: parent

        Behavior on opacity {
            NumberAnimation {
                duration: btn.animationDuration
            }
        }

        Behavior on iconColor {
            ColorAnimation {
                duration: btn.animationDuration
            }
        }

        Behavior on scale {
            NumberAnimation {
                duration: btn.animationDuration
                easing.type: Easing.OutBack
            }
        }
    }

    Glyph {
        glyph: btn.activeGlyph
        shown: btn.active
    }

    Glyph {
        glyph: btn.inactiveGlyph
        shown: !btn.active
    }

    TapHandler {
        onTapped: btn.toggled()
    }

    HoverHandler {
        id: hover
        cursorShape: Qt.PointingHandCursor
    }
}
