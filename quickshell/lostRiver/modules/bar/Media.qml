import QtQuick
import QtQuick.Layouts

import qs.config
import qs.services
import qs.components

Notch {
    id: root
    notchSpacing: 16

    readonly property var player: MediaService.player

    visible: player != null

    Marquee {
        text: root.display()
        font: Theme.barFont
        color: Theme.fg
        implicitWidth: 220
        Layout.preferredWidth: 220
    }

    IconToogle {
        active: root.player?.isPlaying ?? false
        activeGlyph: "\u{f04c}"
        inactiveGlyph: "\u{f04b}"
        onToggled: root.player.isPlaying ? root.player.pause() : root.player.play()
    }

    function display() {
        return root.player ? `${root.player.trackTitle || "Unknown"} — ${root.player.trackArtist || "Unknown"} · ${MediaService.playerName(root.player)}` : "No Player Attached";
    }
}
