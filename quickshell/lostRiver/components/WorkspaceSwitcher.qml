pragma ComponentBehavior: Bound

import QtQuick

import qs.config
import qs.components
import qs.services

Notch {
    id: workspaceNotch

    readonly property int activeWidth: 36
    readonly property int selectedDotSize: 26
    readonly property int dotSize: 16
    readonly property int animDuration: 150

    Repeater {
        model: Niri.workspaces
        Rectangle {
            id: dot
            required property int index
            required property var modelData
            property bool active: modelData.isFocused
            property bool empty: modelData.activeWindowId == null

            implicitWidth: workspaceNotch.dotSize
            implicitHeight: workspaceNotch.dotSize
            radius: workspaceNotch.cornerRadius
            color: Theme.bgMuted
            border.color: Theme.bgMuted

            states: [
                State {
                    name: "hovered"
                    when: hover.hovered && !dot.active
                    PropertyChanges {
                        dot.color: Theme.border
                    }
                },
                State {
                    name: "active"
                    when: dot.active
                    PropertyChanges {
                        // dot.color: "#41397b"
                        dot.color: Theme.accent
                        // dot.color: Theme.barDot

                        dot.implicitHeight: workspaceNotch.selectedDotSize
                        dot.implicitWidth: workspaceNotch.activeWidth
                        content.visible: true
                    }
                },
                State {
                    name: "empty"
                    when: dot.empty && !dot.active
                    PropertyChanges {
                        dot.color: "transparent"
                        dot.border.width: 2
                        dot.border.color: Theme.bgMuted
                    }
                }
            ]

            Row {
                anchors.centerIn: parent

                Text {
                    id: content
                    visible: false
                    text: dot.index + 1
                    font: Theme.iconFont
                    // color: Theme.fg
                    color: Qt.lighter(Theme.bgAlt, 1.2)
                    // color: Theme.bgMuted
                }
            }

            HoverHandler {
                id: hover
                cursorShape: Qt.PointingHandCursor
            }

            TapHandler {
                id: tap
                onTapped: () => {
                    Niri.focusWorkspace(dot.index + 1);
                }
            }

            Behavior on color {
                ColorAnimation {
                    duration: workspaceNotch.animDuration
                }
            }

            Behavior on implicitWidth {
                NumberAnimation {
                    duration: workspaceNotch.animDuration
                }
            }

            Behavior on border.width {
                NumberAnimation {
                    duration: workspaceNotch.animDuration
                }
            }
        }
    }
}
