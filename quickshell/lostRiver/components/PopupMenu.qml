import Quickshell
import Quickshell.Wayland

import QtQuick
import QtQuick.Layouts

import qs.config

PanelWindow {
    id: popup

    implicitWidth: content.implicitWidth
    implicitHeight: content.implicitHeight

    property int paddingTop: 5
    property Item item: null
    property bool open: false
    property int animationDuration: 120
    property alias clip: content.clip

    default property alias popupContent: layout.data
    property alias spacing: layout.spacing

    visible: open || closeAnim.running

    WlrLayershell.layer: WlrLayer.Top
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    WlrLayershell.exclusionMode: ExclusionMode.Ignore

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    color: "transparent"

    mask: Region {
        x: 0
        y: Theme.barHeight
        width: popup.width
        height: popup.height - Theme.barHeight
    }

    MouseArea {
        anchors.fill: parent
        onClicked: popup.open = false
    }

    onOpenChanged: {
        if (open)
            openAnim.start();
        else
            closeAnim.start();
    }

    Rectangle {
        id: content

        radius: 12

        color: Theme.bgAlt
        border.color: Theme.border
        border.width: 2

        opacity: 0
        scale: 0.92

        implicitWidth: layout.implicitWidth + layout.anchors.margins * 2
        implicitHeight: layout.implicitHeight + layout.anchors.margins * 2

        x: {
            if (!popup.item)
                return 0;

            var pos = popup.item.mapToItem(null, 0, popup.item.height);
            return pos.x + popup.item.width - content.width;
        }

        y: popup.item ? popup.item.mapToItem(null, 0, popup.item.height).y + popup.paddingTop : 0

        MouseArea {
            anchors.fill: parent
            onClicked: {}
        }

        ColumnLayout {
            id: layout

            spacing: popup.spacing
            anchors.fill: parent

            anchors.margins: {
                top: 16;
                bottom: 16;
                right: 24;
                left: 24;
            }
        }

        ParallelAnimation {
            id: openAnim

            NumberAnimation {
                target: content
                property: "opacity"
                to: 1
                duration: popup.animationDuration
                easing.type: Easing.OutQuad
            }

            NumberAnimation {
                target: content
                property: "scale"
                to: 1
                duration: popup.animationDuration
                easing.type: Easing.OutQuad
            }
        }

        SequentialAnimation {
            id: closeAnim

            ParallelAnimation {
                NumberAnimation {
                    target: content
                    property: "opacity"
                    to: 0
                    duration: popup.animationDuration
                    easing.type: Easing.OutQuad
                }

                NumberAnimation {
                    target: content
                    property: "scale"
                    to: 0.92
                    duration: popup.animationDuration
                    easing.type: Easing.OutQuad
                }
            }
        }
    }
}
