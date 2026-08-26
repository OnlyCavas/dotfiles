pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Io
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs.components
import qs.config

PopupWindow {
    id: popupWindow

    implicitWidth: root.implicitWidth
    implicitHeight: root.implicitHeight
    color: "transparent"

    anchor {
        edges: Edges.Bottom | Edges.Right
        gravity: Edges.Bottom | Edges.Left
        adjustment: PopupAdjustment.Slide
    }

    function openPopup() {
        popupWindow.visible = true;
        openAnim.start();
    }

    function closePopup() {
        closeAnim.start();
    }

    readonly property int animationDuration: 150

    ParallelAnimation {
        id: openAnim

        NumberAnimation {
            target: root
            property: "opacity"
            to: 1
            duration: popupWindow.animationDuration
            easing.type: Easing.OutQuad
        }

        NumberAnimation {
            target: root
            property: "scale"
            to: 1
            duration: popupWindow.animationDuration
            easing.type: Easing.OutQuad
        }
    }

    SequentialAnimation {
        id: closeAnim

        ParallelAnimation {
            NumberAnimation {
                target: root
                property: "opacity"
                to: 0
                duration: popupWindow.animationDuration
                easing.type: Easing.OutQuad
            }

            NumberAnimation {
                target: root
                property: "scale"
                to: 0.92
                duration: popupWindow.animationDuration
                easing.type: Easing.OutQuad
            }
        }

        PropertyAction {
            target: popupWindow
            property: "visible"
            value: false
        }
    }

    property var powerButtons: [
        {
            icon: "\u{f021}",
            hintText: "Restart",
            color: Theme.warning,
            action: () => systemProcess.exec(["systemctl", "reboot"])
        },
        {
            icon: "\u{f08b}",
            hintText: "Logout",
            color: Theme.warning,
            action: () => systemProcess.exec(["niri", "msg", "action", "quit"])
        },
        {
            icon: "\u{23FB}",
            hintText: "Shutdown",
            color: Theme.error,
            action: () => systemProcess.exec(["systemctl", "poweroff"])
        },
    ]

    Pane {
        id: root
        opacity: 0
        scale: 0.92
        transformOrigin: Item.TopRight
        padding: 20
        background: Rectangle {
            anchors.fill: parent
            anchors.topMargin: 5
            color: Theme.bgAlt
            radius: 7
        }
        ColumnLayout {
            spacing: 20

            RowLayout {
                spacing: 16

                Repeater {
                    model: popupWindow.powerButtons
                    delegate: ColumnLayout {
                        id: pBtn
                        spacing: 4

                        required property var modelData

                        CircleButton {
                            Layout.alignment: Qt.AlignHCenter
                            colorSource: pBtn.modelData.color

                            onClicked: () => {
                                popupWindow.closePopup();
                                pBtn.modelData.action();
                            }

                            Text {
                                text: pBtn.modelData.icon
                                font.family: Theme.iconFont.family
                                font.pixelSize: 20
                                color: pBtn.modelData.color
                            }
                        }

                        Text {
                            text: pBtn.modelData.hintText
                            font.family: Theme.barFont.family
                            font.pixelSize: 12
                            font.bold: true
                            color: Qt.tint(Theme.fg, Qt.alpha(pBtn.modelData.color, 0.35))
                        }
                    }
                }
            }
        }

        Process {
            id: systemProcess
        }
    }
}
