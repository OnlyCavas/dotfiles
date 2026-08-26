pragma Singleton

import Quickshell
import Quickshell.Services.Pipewire

import QtQuick

Singleton {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property real volume: sink?.audio?.volume ?? 0
    readonly property bool muted: sink?.audio?.muted ?? false
    readonly property bool ready: sink?.ready && sink?.audio !== undefined

    // readonly property string formFactor: sink?.properties?.["device.form-factor"] ?? "unknown"
    // readonly property string busType: sink?.properties?.["device.bus"] ?? "unknown"
    //
    // function iconForSink() {
    //     switch (formFactor) {
    //     case "headset":
    //     case "headphone":
    //         return "\u{f025}";   // headphone glyph
    //     case "speaker":
    //         return "\u{f028}";   // speaker glyph
    //     default:
    //         return "\u{f028}";
    //     }
    // }

    function setVolume(v) {
        if (ready)
            sink.audio.volume = Math.max(0, Math.min(1, v));
    }

    function toggleMute() {
        if (ready)
            sink.audio.muted = !sink.audio.muted;
    }

    PwObjectTracker {
        objects: [root.sink]
    }
}
