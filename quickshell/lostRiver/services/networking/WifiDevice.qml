import Quickshell
import Quickshell.Networking

import QtQuick

// NOTE: make this work whenever i am on that view not before
// NOTE: keep record of the added and removed networks

Scope {
    id: root

    readonly property int scanInterval: 3000
    readonly property int waitInterval: 15000

    readonly property bool isScanning: device?.scannerEnabled ?? false
    readonly property var network: device.networks.values.find(network => network.connected)

    property NetworkDevice device: null

    function setScanning(enabled) {
        if (!root.device)
            return;
        root.device.scannerEnabled = enabled;
        console.log(`Scanner set to: ${enabled}`);
    }

    Timer {
        id: scanIntervalTimer
        interval: root.waitInterval
        running: root.device !== null
        repeat: true
        triggeredOnStart: true

        onTriggered: {
            if (!root.device)
                return;

            console.log("Starting scan cycle...");
            root.device.scannerEnabled = true;

            scanDurationTimer.restart();
        }
    }

    Timer {
        id: scanDurationTimer
        interval: root.scanInterval
        repeat: false
        running: false

        onTriggered: {
            if (!root.device)
                return;

            console.log("Stopping scan cycle to rest...");
            root.device.scannerEnabled = false;
        }
    }

    Connections {
        target: root.device

        function onTargetChanged() {
            if (root.device) {
                console.log("Device attached: Running initial scan once.");

                root.device.scannerEnabled = true;
            }
        }

        function onScannerEnabledChanged() {
            console.log("Scanner enabled changed to:", root.device.scannerEnabled);
        }
    }
}
