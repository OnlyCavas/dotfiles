import QtQuick

import qs.components
import qs.services

Notch {
    id: root
    notchSpacing: 16

    property var volumeState: (["\u{f026}", "\u{f027}", "\u{f028}"])
    property int volumeIndex: Math.min(volumeState.length - 1, Math.floor(AudioService.volume * volumeState.length))

    property bool muted: AudioService.muted

    NetworkCtr {}

    IconToogle {
        active: !root.muted
        activeGlyph: root.volumeState[root.volumeIndex]
        inactiveGlyph: "\u{eee8}"
        onToggled: () => AudioService.ready && (AudioService.toggleMute())
    }
}
