import "../components" as SettingsComponents

import QtQuick
import QtQuick.Layouts

import qs.components

SettingsComponents.ModalFrame {
    id: root

    /* Properties */

    required property var viewData

    /* Header Properties */

    header {
        title: viewData.view.title
        subtitle: "Enter the password to connect"
    }

    /* Body */

    ColumnLayout {
        anchors.fill: parent

        /* header */

        Rectangle {
            id: lockIcon

            Layout.alignment: Qt.AlignHCenter
            Layout.topMargin: 10
            Layout.bottomMargin: 10

            Layout.preferredHeight: 70
            Layout.preferredWidth: height

            radius: height / 2
            color: "#241f36"

            Icon {
                anchors.centerIn: parent

                iconGlyph: "\u{f456}"
                iconSize: lockIcon.height / 3
            }
        }

        /* text input */
        ColumnLayout {
            /* input */

            Text {
                text: "Password"
                font.pixelSize: 13
                color: "#a09fb0"
            }

            Rectangle {
                Layout.fillWidth: true
                height: 48
                color: "#1e192b"
                border.color: "#3d325e"
                border.width: 1
                radius: 8

                TextInput {
                    id: passwordInput
                    anchors.fill: parent
                    anchors.leftMargin: 14
                    anchors.rightMargin: 40
                    verticalAlignment: TextInput.AlignVCenter

                    echoMode: TextInput.Password
                    text: "Enter network password"
                    color: "#8c889c"
                    font.pixelSize: 14
                }

                Text {
                    anchors.right: parent.right
                    anchors.rightMargin: 14
                    anchors.verticalCenter: parent.verticalCenter
                    text: "\u{f06e}" // Eye icon glyph
                    font.family: "FontAwesome"
                    color: "#8c889c"
                }
            }

            Text {
                text: "Enter a password first"
                font.pixelSize: 12
                color: "#e17055" // Error reddish color
                Layout.topMargin: 2
            }

            /* Remember this network */
        }

        /* connect btn */
    }
}
