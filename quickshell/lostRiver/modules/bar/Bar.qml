pragma ComponentBehavior: Bound

import "settings" as SettingsPopup

import Quickshell

import QtQuick
import QtQuick.Layouts

import qs.config
import qs.services
import qs.components

PanelWindow {
    id: bar

    required property var modelData
    readonly property int contentHeight: workspace.implicitHeight
    readonly property int rowSpacing: 16
    readonly property int horizontalPadding: 5

    screen: modelData

    anchors {
        top: true
        left: true
        right: true
    }

    implicitHeight: Theme.barHeight
    exclusionMode: ExclusionMode.Auto
    color: "transparent"

    RowLayout {
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        anchors.leftMargin: bar.horizontalPadding
        spacing: bar.rowSpacing
        height: bar.contentHeight

        WorkspaceSwitcher {
            id: workspace
        }

        Notch {
            Text {
                text: Niri.currentAppName
                font: Theme.barFont
                color: Theme.fg
                anchors.verticalCenter: parent.verticalCenter
            }
        }
    }

    Clock {
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.bottom: parent.bottom
    }

    RowLayout {
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.rightMargin: bar.horizontalPadding

        height: bar.contentHeight
        spacing: bar.rowSpacing

        // SysTray {}

        Media {}

        /* Ethernet + Sound + Shutdown Options [only icons] */

        PowerOptions {}

        /* Experiment */

        StyledButton {
            id: btn

            property bool isActive: popupLoader.item.open

            cornerRadius: 7

            Layout.fillHeight: true
            Layout.preferredWidth: btn.height

            overrides: ({
                    bg: Qt.darker(Theme.success, 3),
                    bgActive: Qt.darker(Theme.error, 4)
                })

            Icon {
                iconGlyph: btn.isActive ? "\u{f00d}" : "\u{23FB}"
                iconColor: btn.isActive ? Theme.error : Theme.barDot
                iconSize: 16
            }

            active: btn.isActive
            onClicked: popupLoader.item.open = !btn.isActive
        }

        LazyLoader {
            id: popupLoader
            loading: true

            SettingsPopup.Settings {
                item: btn
            }
        }
    }
}
