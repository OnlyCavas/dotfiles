pragma ComponentBehavior: Bound

import QtQuick

Item {
    id: root

    property string text: ""
    property font font
    property color color: "white"
    property int speed: 30
    property int gap: 40
    property int pauseMs: 1500

    clip: true
    implicitHeight: metrics.height
    implicitWidth: 160

    readonly property bool overflowing: metrics.width > width

    TextMetrics {
        id: metrics
        text: root.text
        font: root.font
    }

    Row {
        id: track
        spacing: root.gap
        y: 0

        Text {
            text: root.text
            font: root.font
            color: root.color
        }

        Text {
            text: root.text
            font: root.font
            color: root.color
            visible: root.overflowing
        }
    }

    states: State {
        when: !root.overflowing
        PropertyChanges {
            track.x: 0
        }
    }

    SequentialAnimation {
        running: root.overflowing
        loops: Animation.Infinite

        PauseAnimation {
            duration: root.pauseMs
        }

        NumberAnimation {
            target: track
            property: "x"
            from: 0
            to: -(metrics.width + root.gap)
            duration: (metrics.width + root.gap) / root.speed * 1000
            easing.type: Easing.Linear
        }

        PropertyAction {
            target: target
            property: "x"
            value: 0
        }
    }
}
