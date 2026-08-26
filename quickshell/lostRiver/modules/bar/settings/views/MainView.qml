pragma ComponentBehavior: Bound

import Quickshell

import QtQuick
import QtQuick.Layouts

import qs.config
import qs.components
import qs.services
import qs.services.networking

ColumnLayout {
    id: root

    /* Properties */
    signal wifiRequested

    spacing: 16

    /* Profile and Power Actions */

    RowLayout {
        id: header

        Layout.fillWidth: true
        spacing: 12

        /* Avatar */

        Rectangle {
            id: avatar
            readonly property int pixelSize: 60

            Layout.preferredHeight: avatar.pixelSize
            Layout.preferredWidth: avatar.pixelSize
            radius: avatar.height / 2

            color: Theme.accent

            Icon {
                anchors.centerIn: parent
                iconGlyph: "\u{f415}"
                iconColor: Theme.bg
                iconSize: 35
            }
        }

        /* Profile */

        ColumnLayout {
            Layout.fillWidth: false

            Text {
                text: Quickshell.env("USER")
                font: Theme.barFont
                color: Theme.fg
            }

            Text {
                text: "up " + UptimeService.formatted
                font: Theme.barFont
                color: Theme.fgMuted
            }
        }

        Item {
            Layout.fillWidth: true
        }

        /* Power Actions */

        RowLayout {
            id: powerSection
            Layout.alignment: Qt.AlignVCenter
            spacing: 16

            Repeater {
                model: [
                    {
                        icon: "\u{f08b}",
                        hintText: "Logout",
                        color: Theme.fg,
                        action: () => PowerService.logout()
                    },
                    {
                        icon: "\u{f021}",
                        hintText: "Restart",
                        color: Theme.fg,
                        action: () => PowerService.reboot()
                    },
                    {
                        icon: "\u{23FB}",
                        hintText: "Shutdown",
                        color: Theme.error,
                        action: () => PowerService.poweroff()
                    },
                ]
                delegate: StyledButton {
                    id: powerBtn

                    required property var modelData

                    variant: StyledButton.Ghost
                    overrides: ({})

                    Icon {
                        iconGlyph: powerBtn.modelData.icon
                        iconColor: powerBtn.modelData.color
                        iconSize: 20
                    }

                    onClicked: () => powerBtn.modelData.action()
                }
            }
        }
    }

    Rectangle {
        Layout.fillWidth: true
        Layout.preferredHeight: 1
        color: Theme.border
    }

    /* Playing Media ** Spotify */
    /* If no music, no show */

    Rectangle {
        id: mediaPlayer

        readonly property var player: MediaService.player
        property color dark: "#191724"

        visible: player !== null
        color: Qt.lighter(Theme.accent, 1.3)

        Layout.fillWidth: true
        Layout.preferredHeight: 80

        radius: 16

        RowLayout {
            anchors.fill: parent

            spacing: 12
            anchors.margins: 16

            /* Music Icon Play Disco (Left Side) */

            Rectangle {
                Layout.fillHeight: true
                Layout.preferredWidth: height

                color: mediaPlayer.dark
                radius: 8

                Icon {
                    anchors.centerIn: parent
                    iconGlyph: "\u{f0f74}"
                    iconSize: 26
                    iconColor: Qt.lighter(Theme.accent, 1.3)
                }
            }

            Item {
                Layout.preferredWidth: 200
                Layout.fillHeight: true

                ColumnLayout {
                    anchors.fill: parent
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 2

                    Text {
                        Layout.fillWidth: true
                        text: mediaPlayer.player.trackTitle
                        font: Theme.barFont
                        color: mediaPlayer.dark
                        elide: Text.ElideRight
                    }

                    Text {
                        Layout.fillWidth: true
                        text: mediaPlayer.player.trackArtist
                        font: Theme.barFont
                        color: Qt.darker(Theme.accent, 2.3)
                        elide: Text.ElideRight
                    }
                }
            }

            Item {
                Layout.fillWidth: true
            }

            RowLayout {
                spacing: 12

                /* Spotify Logo*/

                Icon {
                    iconGlyph: "\u{f1bc}"
                    iconColor: mediaPlayer.dark
                    iconSize: 20
                }

                /* Music Control along with spotify special () (Right Side) */

                Repeater {
                    model: [
                        {
                            glyph: "\u{f04a}",
                            isToggle: false,
                            action: () => mediaPlayer.player?.previous()
                        },
                        {
                            activeGlyph: "\u{f04c}",
                            inactiveGlyph: "\u{f04b}",
                            isToggle: true,
                            active: mediaPlayer.player?.isPlaying ?? false,
                            action: () => mediaPlayer.player?.isPlaying ? mediaPlayer.player.pause() : mediaPlayer.player.play()
                        },
                        {
                            glyph: "\u{f04e}",
                            isToggle: false,
                            action: () => mediaPlayer.player?.next()
                        }
                    ]

                    delegate: Loader {
                        id: loader
                        required property var modelData

                        sourceComponent: modelData.isToggle ? toggleComponent : singleComponent

                        Component {
                            id: toggleComponent
                            IconToogle {
                                active: loader.modelData.active
                                fg: mediaPlayer.dark
                                fgHover: Qt.darker(Theme.accent, 2.3)
                                pixelSize: 20
                                activeGlyph: loader.modelData.activeGlyph
                                inactiveGlyph: loader.modelData.inactiveGlyph
                                onToggled: loader.modelData.action()
                            }
                        }

                        Component {
                            id: singleComponent
                            StyledButton {
                                variant: StyledButton.Ghost
                                overrides: ({
                                        bg: "transparent",
                                        border: "transparent"
                                    })

                                Icon {
                                    anchors.centerIn: parent
                                    iconGlyph: loader.modelData.glyph
                                    iconColor: mediaPlayer.dark
                                    iconSize: 20
                                }

                                onClicked: loader.modelData.action()
                            }
                        }
                    }
                }
            }
        }
    }

    /* Sliders [sound, bright] */

    ColumnLayout {
        Repeater {
            model: [
                {
                    icon: "\u{f028}",
                    get: () => AudioService.volume,
                    set: v => AudioService.setVolume(v)
                },
                {
                    icon: "\u{e30d}",
                    get: () => BrightService.value,
                    set: v => BrightService.setValue(v)
                },
            ]

            delegate: RowLayout {
                id: slider

                required property var modelData
                property string percentageText: Math.round(sliderCtrl.value * 100) + "%"

                spacing: 12
                Layout.fillWidth: true

                Icon {
                    iconGlyph: slider.modelData.icon
                    iconSize: 20
                }

                StyledSlider {
                    id: sliderCtrl

                    value: slider.modelData.get()
                    onMoved: slider.modelData.set(value)
                }

                Text {
                    text: slider.percentageText
                    font: Theme.barFont
                    color: Theme.fg
                    elide: Text.ElideRight
                }
            }
        }
    }

    /* Settings (needs to be abstracted to a component) */

    GridLayout {
        id: titeGrid

        Layout.fillWidth: true
        columns: 2
        rowSpacing: 12
        columnSpacing: 12

        Repeater {
            model: [
                {
                    icon: "\u{f1eb}",
                    title: NetworkingService.wifiDevice.network.name,
                    subtitle: "80% signal",
                    click: () => root.wifiRequested()
                },
                {
                    icon: "\u{f294}",
                    title: "Enabled",
                    subtitle: "Redmi Buds 5 Pro",
                    click: () => {}
                },
                {
                    icon: "\u{ee58}",
                    title: "Output",
                    subtitle: AudioService.sink?.nickname,
                    click: () => {}
                },
                {
                    icon: "\u{f036c}",
                    title: "Input",
                    subtitle: "100%",
                    click: () => {}
                }
            ]
            delegate: PopupButton {
                id: tile

                /* vars */
                readonly property color primaryColor: "#41397b"
                readonly property color secondaryColor: Qt.darker(Theme.fgMuted, 1.4)

                required property int index
                required property var modelData

                hintIcon: tile.modelData.icon
                hintFg: tile.secondaryColor
                hintColor: (Math.floor(tile.index / 2) % 2 === 0) ? tile.primaryColor : tile.secondaryColor

                title: tile.modelData.title
                subtitle: tile.modelData.subtitle

                onClicked: () => tile.modelData.click()
            }
        }
    }
}
