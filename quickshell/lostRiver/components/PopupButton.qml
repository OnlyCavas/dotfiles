import QtQuick
import QtQuick.Layouts

import qs.config

Rectangle {
    id: root

    enum Variant {
        Button,
        Toogle
    }

    /* Properties */
    property alias hintColor: hint.color
    property color hintFg: hint.color
    property alias hintIcon: hintIcon.iconGlyph

    property color hoverColor: Theme.accent
    property alias title: tileTitle.text
    property alias subtitle: tileSubtitle.text
    property int animationDuration: 120
    property int variant: PopupButton.Button

    signal clicked

    Layout.fillWidth: true
    Layout.preferredHeight: 84
    Layout.preferredWidth: 270
    radius: 24
    color: Qt.lighter(Theme.bgAlt, 1.2)
    border.width: 2
    border.color: "transparent"

    /* states */

    states: [
        State {
            name: "pressed"
            when: clickArea.pressed
            PropertyChanges {
                arrowTranslate.x: -2
                root.border.color: root.hintFg
            }
        },
        State {
            name: "hovered"
            when: clickArea.containsMouse
            PropertyChanges {
                root.border.color: root.hoverColor
                root.border.width: 2

                arrowIcon.iconColor: root.hoverColor
            }
        }
    ]

    /* Sparse Button Body */

    RowLayout {
        anchors.fill: parent
        spacing: 12
        anchors.margins: 20

        /* Icon */

        Rectangle {
            id: hint

            Layout.fillHeight: true
            Layout.preferredWidth: height

            radius: 12

            Icon {
                id: hintIcon
                anchors.centerIn: parent
                iconSize: 16
                iconColor: Qt.lighter(Theme.accent, 1.3)
            }
        }

        /* Text */

        Item {
            Layout.preferredWidth: 120
            Layout.fillHeight: true

            ColumnLayout {
                anchors.fill: parent
                anchors.verticalCenter: parent.verticalCenter
                spacing: 2

                Text {
                    id: tileTitle

                    Layout.fillWidth: true
                    font: Theme.barFont
                    color: Theme.fg
                    elide: Text.ElideRight
                }

                Text {
                    id: tileSubtitle

                    Layout.fillWidth: true
                    font: Theme.barFont
                    color: root.hintFg
                    elide: Text.ElideRight
                }
            }
        }

        /* flex */

        Item {
            Layout.fillWidth: true
        }

        /* arrow icon */

        Icon {
            id: arrowIcon
            iconGlyph: "\u{f105}"
            iconColor: root.hintFg
            iconSize: 20

            transform: Translate {
                id: arrowTranslate
                x: 0

                Behavior on x {
                    NumberAnimation {
                        duration: root.animationDuration
                        easing.type: Easing.OutQuad
                    }
                }
            }

            Behavior on iconColor {
                ColorAnimation {
                    duration: root.animationDuration
                }
            }
        }
    }

    MouseArea {
        id: clickArea

        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        anchors.fill: parent
        onClicked: root.clicked()
    }

    /* Animations */

    Behavior on border.color {
        ColorAnimation {
            duration: root.animationDuration
        }
    }
}
