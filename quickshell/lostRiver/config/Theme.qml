pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    property string variant: "moon"

    readonly property var palettes: ({
            main: {
                base: "#191724",
                surface: "#1f1d2e",
                overlay: "#26233a",
                muted: "#6e6a86",
                subtle: "#908caa",
                text: "#e0def4",
                love: "#eb6f92",
                gold: "#f6c177",
                rose: "#ebbcba",
                pine: "#31748f",
                foam: "#9ccfd8",
                iris: "#c4a7e7",
                highlightLow: "#21202e",
                highlightMed: "#403d52",
                highlightHigh: "#524f67"
            },
            moon: {
                base: "#232136",
                surface: "#2a273f",
                overlay: "#393552",
                muted: "#6e6a86",
                subtle: "#908caa",
                text: "#e0def4",
                love: "#eb6f92",
                gold: "#f6c177",
                rose: "#ea9a97",
                pine: "#3e8fb0",
                foam: "#9ccfd8",
                iris: "#c4a7e7",
                highlightLow: "#2a283e",
                highlightMed: "#44415a",
                highlightHigh: "#56526e"
            },
            dawn: {
                base: "#faf4ed",
                surface: "#fffaf3",
                overlay: "#f2e9e1",
                muted: "#9893a5",
                subtle: "#797593",
                text: "#464261",
                love: "#b4637a",
                gold: "#ea9d34",
                rose: "#d7827e",
                pine: "#286983",
                foam: "#286983",
                iris: "#907aa9",
                highlightLow: "#f4ede8",
                highlightMed: "#dfdad9",
                highlightHigh: "#cecacd"
            }
        })

    readonly property var rp: palettes[variant]

    readonly property color bg: rp.base
    readonly property color bgAlt: rp.surface
    readonly property color fg: rp.text
    readonly property color fgMuted: Qt.lighter(Theme.bgMuted, 2.5)
    readonly property color bgMuted: rp.overlay
    readonly property color border: rp.highlightMed
    readonly property color accent: rp.iris
    readonly property color error: rp.love
    readonly property color warning: rp.gold
    readonly property color success: rp.pine

    /* Global Vars */

    readonly property int barHeight: 52

    readonly property int radius: 7
    readonly property int spacing: 7
    readonly property string fontFamily: "monospace"
    readonly property int fontSize: 16

    /* Bar Configuration */

    readonly property color barDot: rp.foam

    /* Dock Configuration */

    readonly property int dockIconSize: 66
    readonly property int dockPadding: 12
    readonly property int dockSpacing: 16
    readonly property int dockRadius: 20
    readonly property int dockGap: 8

    /* Fonts */

    readonly property font barFont: Qt.font({
        family: "MonaspiceKr Nerd Font Mono",
        pixelSize: 16,
        bold: true
    })

    readonly property font iconFont: Qt.font({
        family: "MonaspiceKr Nerd Font",
        bold: true,
        pixelSize: 16
    })

    readonly property font calendarFont: Qt.font({
        family: "MonaspiceKr Nerd Font Mono",
        pixelSize: 25,
        bold: true
    })
}
