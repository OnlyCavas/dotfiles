import QtQuick
import qs.config

Text {
    id: root

    property bool showWhen: true

    text: "|"
    font: Theme.barFont
    color: Theme.barDot

    visible: showWhen
}
