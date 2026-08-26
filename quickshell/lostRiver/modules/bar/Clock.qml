import QtQuick

import qs.config
import qs.components

Notch {
    notchSpacing: 12

    Text {
        text: "\u{f43a}"
        font: Theme.iconFont
        color: Theme.fg
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        text: Time.clock
        font.family: Theme.barFont.family
        font.pixelSize: 20
        font.bold: true
        color: Theme.fg
        anchors.verticalCenter: parent.verticalCenter
    }

    Text {
        text: `· ${Time.date}`
        font.family: Theme.barFont.family
        font.pixelSize: Theme.barFont.pixelSize
        font.bold: true
        color: Qt.darker(Theme.fgMuted, 1.2)
    }
}
