import QtQuick

import qs.config
import qs.services.networking

Item {
    id: network

    implicitWidth: childrenRect.width
    implicitHeight: childrenRect.height

    anchors.verticalCenter: parent.verticalCenter

    states: [
        State {
            name: "ethernet"
            when: NetworkingService.wiredDevice
            PropertyChanges {
                networkDisplay.text: "\u{f0200}  Plugged In"
            }
        },
        State {
            name: "wifi"
            when: NetworkingService.wifiDevice
            PropertyChanges {
                networkDisplay.text: `\u{f1eb}  ${NetworkService.connectedWifiNetwork?.name}`
            }
        },
        State {
            name: "disconnected"
            when: !NetworkingService.wiredDevice && !NetworkingService.wifiDevice
            PropertyChanges {
                networkDisplay.text: "\u{f484}  Disconnected"
            }
        }
    ]

    Text {
        id: networkDisplay

        font: Theme.iconFont
        color: Theme.fg
    }
}
