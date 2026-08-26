pragma ComponentBehavior: Bound

import "views" as SettingsViews

import QtQuick
import QtQuick.Controls

import qs.components

// NOTE 1. height needs to do dynamic, and tied to the MainView [height, because whenever the music is not playing breaks the window size]

PopupMenu {
    id: modal

    /* Properties */

    property int maxWidth: 552
    property int maxHeight: 470
    property int offset: 100

    clip: true

    onVisibleChanged: {
        if (!visible) {
            navStack.pop(null);
        }
    }

    Behavior on implicitWidth {
        NumberAnimation {
            duration: 180
            easing.type: Easing.OutCubic
        }
    }

    Behavior on implicitHeight {
        NumberAnimation {
            duration: 180
            easing.type: Easing.OutCubic
        }
    }

    StackView {
        id: navStack

        implicitWidth: Math.max(modal.maxWidth, currentItem ? currentItem.implicitWidth : 0)
        implicitHeight: Math.max(modal.maxHeight, currentItem ? currentItem.implicitHeight : 0)

        initialItem: mainViewComponent

        pushEnter: Transition {
            ParallelAnimation {
                NumberAnimation {
                    property: "x"
                    from: navStack.width + modal.offset
                    to: 0
                    duration: 260
                    easing.type: Easing.OutCubic
                }

                NumberAnimation {
                    property: "opacity"
                    from: 0
                    to: 1
                    duration: 260
                    easing.type: Easing.OutCubic
                }
            }
        }

        pushExit: Transition {
            ParallelAnimation {
                NumberAnimation {
                    property: "x"
                    from: 0
                    to: -navStack.width - modal.offset
                    duration: 260
                    easing.type: Easing.OutCubic
                }

                NumberAnimation {
                    property: "opacity"
                    from: 1
                    to: 0
                    duration: 260
                    easing.type: Easing.OutCubic
                }
            }
        }

        popEnter: Transition {
            ParallelAnimation {
                NumberAnimation {
                    property: "x"
                    from: -navStack.width - modal.offset
                    to: 0
                    duration: 260
                    easing.type: Easing.OutCubic
                }

                NumberAnimation {
                    property: "opacity"
                    from: 0
                    to: 1
                    duration: 260
                    easing.type: Easing.OutCubic
                }
            }
        }

        popExit: Transition {
            ParallelAnimation {
                NumberAnimation {
                    property: "x"
                    from: 0
                    to: navStack.width + modal.offset
                    duration: 260
                    easing.type: Easing.OutCubic
                }

                NumberAnimation {
                    property: "opacity"
                    from: 1
                    to: 0
                    duration: 260
                    easing.type: Easing.OutCubic
                }
            }
        }
    }

    Component {
        id: mainViewComponent

        SettingsViews.MainView {
            onWifiRequested: () => navStack.push(wifiViewComponent)
        }
    }

    Component {
        id: wifiViewComponent

        SettingsViews.WifiView {
            onGoBack: () => navStack.pop()
            onEnterWifi: network => navStack.push(enterWifiViewComponent, {
                    viewData: network
                })
        }
    }

    Component {
        id: enterWifiViewComponent

        SettingsViews.EnterWifiView {
            onGoBack: () => navStack.pop()
        }
    }
}
