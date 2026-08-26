import QtQuick
import QtQuick.Layouts

import qs.config
import qs.components

ColumnLayout {
    id: root

    /* Properties */

    default property alias content: layout.data

    property Header header: Header {}

    signal goBack

    /* Profile and Power Actions */

    Item {
        Layout.preferredHeight: 54
        Layout.minimumHeight: 0
        Layout.fillWidth: true

        RowLayout {
            anchors.fill: parent
            spacing: 16

            StyledButton {
                variant: StyledButton.Default
                overrides: ({})

                onClicked: () => root.goBack()

                Icon {
                    iconGlyph: "\u{f104}"
                    iconColor: Theme.fg
                    iconSize: 20
                }
            }

            Item {
                Layout.preferredWidth: 200
                Layout.fillHeight: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 2

                    Text {
                        // id: tileTitle

                        Layout.fillWidth: true

                        text: root.header.title

                        elide: Text.ElideRight
                        font {
                            family: Theme.barFont.family
                            bold: true

                            pixelSize: 18
                        }

                        color: Theme.fg
                    }

                    Text {
                        // id: tileSubtitle

                        Layout.fillWidth: true

                        text: root.header.subtitle

                        font: Theme.barFont
                        elide: Text.ElideRight

                        color: Qt.darker(Theme.fgMuted, 1.4)
                    }
                }
            }

            Item {
                Layout.fillWidth: true
            }

            StyledButton {
                visible: root.header.toogle
                variant: StyledButton.Default
                overrides: ({})

                onClicked: () => root.goBack()

                Icon {
                    iconGlyph: "\u{f104}"
                    iconColor: Theme.fg
                    iconSize: 20
                }
            }
        }
    }

    /* Body */

    Item {
        id: layout

        Layout.fillHeight: true
        Layout.fillWidth: true
    }
}
