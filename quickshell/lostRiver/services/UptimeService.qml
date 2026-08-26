pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property real uptimeSeconds: 0
    property string formatted: "—"

    FileView {
        id: uptimeFile
        path: "/proc/uptime"

        onLoaded: {
            var raw = parseFloat(text().trim().split(" ")[0]);

            if (!isNaN(raw)) {
                root.uptimeSeconds = raw;
                root.formatted = root.format(raw);
            }
        }
    }

    Timer {
        interval: 60000
        running: true
        repeat: true
        triggeredOnStart: true
        onTriggered: uptimeFile.reload()
    }

    function format(seconds) {
        var totalMinutes = Math.floor(seconds / 60);
        var days = Math.floor(totalMinutes / 1440);
        var hours = Math.floor((totalMinutes % 1440) / 60);
        var minutes = totalMinutes % 60;

        if (days > 0)
            return days + "d " + hours + "h " + minutes + "m";
        if (hours > 0)
            return hours + "h " + minutes + "m";
        return minutes + "m";
    }
}
