pragma Singleton

import Quickshell
import Quickshell.Io

import QtQuick

Singleton {
    id: root

    property real value: 0.0
    property bool ready: false

    Component.onCompleted: getBrightProc.running = true

    function setValue(v) {
        value = Math.max(0, Math.min(1, v));
        setBrightProc.command = ["brightnessctl", "set", Math.round(value * 100) + "%"];
        setBrightProc.running = true;
    }

    Process {
        id: getBrightProc
        command: ["brightnessctl", "-m", "info"]
        stdout: StdioCollector {
            onStreamFinished: {
                const infoParts = text.trim().split(',');

                if (infoParts.length >= 4) {
                    root.value = parseInt(infoParts[3]) / 100;
                    root.ready = true;
                }
            }
        }
    }

    Process {
        id: setBrightProc
    }
}
