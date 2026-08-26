import QtQuick

import qs.config

Item {
    id: icon

    property int iconSize: 20
    property string iconGlyph: ""

    property color iconColor: Theme.fg

    implicitWidth: icon.iconSize * 2
    implicitHeight: icon.iconSize * 2

    Text {
        text: icon.iconGlyph
        color: icon.iconColor
        anchors.centerIn: parent
        font.family: Theme.iconFont.family
        font.pixelSize: icon.iconSize
    }
}
