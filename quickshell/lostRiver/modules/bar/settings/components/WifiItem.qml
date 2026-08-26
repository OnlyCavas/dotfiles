import QtQuick
import QtQuick.Layouts

import qs.config
import qs.components

Rectangle {
    id: tile

    /* Properties */

    enum WifiState {
        Connected,
        Known,
        Secured
    }

    property int wifiState: WifiItem.Known

    property string displayText: {
        switch (wifiState) {
        case WifiItem.Connected:
            return "Connected";
        case WifiItem.Known:
            return "Saved";
        case WifiItem.Secured:
        default:
            return "Secured";
        }
    }

    property string networkName

    property color primaryColor: Qt.lighter(Theme.bgAlt, 1.2)
    property color secondaryColor: Qt.darker(Theme.fgMuted, 1.4)
    property color hintColor: "#41397b"

    property int animationDuration: 120
    property bool isConnected: true

    signal clicked

    radius: 24
    width: ListView.view.width
    height: 84
    color: tile.primaryColor

    border {
        width: 2
        color: tile.primaryColor
    }

    states: [
        State {
            name: "pressed"
            when: clickArea.pressed
            PropertyChanges {
                tile.border.color: tile.secondaryColor
            }
        },
        State {
            name: "hovered"
            when: clickArea.containsMouse
            PropertyChanges {
                tile.border.color: Theme.accent
                hint.color: Theme.accent
                hintIcon.iconColor: tile.hintColor
            }
        },
        State {
            name: "connected"
            when: tile.wifiState === WifiItem.Connected
            PropertyChanges {
                tile.border.color: tile.secondaryColor
                hint.color: tile.hintColor
            }
        }
    ]

    /* Card Body */

    RowLayout {
        spacing: 12

        anchors {
            fill: parent
            margins: 20
        }

        /* wifi strength icon [1,2,3 levels] */

        Rectangle {
            id: hint

            Layout.fillHeight: true
            Layout.preferredWidth: height

            radius: 12
            color: tile.secondaryColor

            Icon {
                id: hintIcon
                anchors.centerIn: parent

                iconGlyph: "\u{f1eb}"
                iconSize: 16
                iconColor: Qt.lighter(Theme.accent, 1.3)
            }

            Behavior on color {
                ColorAnimation {
                    duration: tile.animationDuration
                }
            }
        }

        /* column with title and signal strength */

        Item {
            Layout.preferredWidth: 200
            Layout.fillHeight: true

            ColumnLayout {
                anchors.fill: parent
                anchors.verticalCenter: parent.verticalCenter
                spacing: 2

                Text {
                    Layout.fillWidth: true
                    font: Theme.barFont
                    color: Theme.fg
                    elide: Text.ElideRight

                    text: tile.networkName
                }

                Text {
                    id: tileDisplayTxt

                    Layout.fillWidth: true
                    font: Theme.barFont
                    color: tile.secondaryColor
                    elide: Text.ElideRight
                    text: tile.displayText
                }
            }
        }

        /* flex */

        Item {
            Layout.fillWidth: true
        }

        Icon {
            id: tileIcon

            iconGlyph: "\u{f456}"
            iconColor: Theme.fg
            iconSize: 20

            states: [
                State {
                    name: "connected"
                    when: tile.wifiState === WifiItem.Connected
                    PropertyChanges {
                        tileIcon.iconGlyph: "\u{f00c}"
                    }
                },
                State {
                    name: "kwown"
                    when: tile.wifiState === WifiItem.Known
                    PropertyChanges {
                        tileIcon.iconGlyph: "\u{f510}"
                    }
                }
            ]
        }
    }

    MouseArea {
        id: clickArea
        anchors.fill: parent

        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor

        onClicked: () => tile.clicked()
    }

    /* animations */

    Behavior on border.color {
        ColorAnimation {
            duration: tile.animationDuration
        }
    }
}
