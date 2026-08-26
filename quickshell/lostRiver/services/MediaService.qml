pragma Singleton

import Quickshell
import Quickshell.Services.Mpris

import QtQuick

Singleton {
    id: root

    readonly property var players: Mpris.players.values

    readonly property var player: {
        if (players.length === 0)
            return null;

        const preferredNames = ["spotify", "vlc", "mpv", "rhythmbox", "cider"];

        for (const name of preferredNames) {
            const found = players.find(p => p.identity?.toLowerCase().includes(name) || p.busName?.toLowerCase().includes(name));

            if (found)
                return found;
        }

        return players.find(p => p.isPlaying) ?? players[0];
    }

    readonly property var nameOverrides: ({
            "org.mozilla.firefox": "Firefox",
            "firefox": "Firefox",
            "spotify": "Spotify",
            "chromium": "Chromium",
            "brave-browser": "Brave"
        })

    function playerName(p) {
        if (!p)
            return "Undefined";

        const key = (p.desktopEntry || p.identity).toLowerCase();

        if (nameOverrides[key])
            return nameOverrides[key];

        return p.identity;
    }
}
