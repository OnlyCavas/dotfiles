pragma ComponentBehavior: Bound

import Quickshell

import Quickshell.Services.SystemTray
import Quickshell.Widgets

import QtQuick

import qs.config
import qs.components

Notch {
    notchSpacing: 10
    visible: SystemTray.items.values.length > 0

    readonly property color seperatorColor: Theme.accent

    /* System Tray */

    Repeater {
        model: SystemTray.items

        MouseArea {
            id: trayItem
            required property SystemTrayItem modelData

            implicitWidth: 18
            implicitHeight: 18

            acceptedButtons: Qt.LeftButton | Qt.RightButton
            onClicked: e => {
                if (e.button === Qt.LeftButton) {
                    if (modelData.hasMenu) {
                        menuAnchor.open();
                    } else {
                        modelData.activate();
                    }
                } else if (e.button === Qt.RightButton) {
                    if (modelData.hasMenu) {
                        menuAnchor.open();
                    }
                }
            }
            onWheel: w => modelData.scroll(w.angleDelta.y, false)

            HoverHandler {
                cursorShape: Qt.PointingHandCursor
            }

            IconImage {
                anchors.fill: parent
                source: trayItem.modelData.icon
            }

            QsMenuAnchor {
                id: menuAnchor
                menu: trayItem.modelData.menu
                anchor.item: trayItem
                anchor.edges: Edges.Bottom
            }
        }
    }
}
