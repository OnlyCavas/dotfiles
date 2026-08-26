pragma ComponentBehavior: Bound

import "../components" as SettingsComponents

import QtQuick
import QtQuick.Layouts

import qs.config
import qs.components
import qs.services.networking

SettingsComponents.ModalFrame {
    id: root

    /* Properties */

    readonly property var networks: NetworkingService.wifiDevice.device.networks.values

    signal enterWifi(var viewData)

    /* List of Possible Wifies */

    header {
        title: "Wi-Fi"
        subtitle: `${root.networks.length} networks found`
        toogle: true
    }

    ColumnLayout {

        anchors {
            fill: parent

            topMargin: 12
            bottomMargin: 12
        }

        spacing: 16

        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true

            spacing: 16
            clip: true

            model: root.networks

            delegate: SettingsComponents.WifiItem {
                id: tile

                required property var modelData

                networkName: modelData.name

                wifiState: {
                    if (modelData.connected) {
                        return SettingsComponents.WifiItem.Connected;
                    }

                    if (modelData.known) {
                        return SettingsComponents.WifiItem.Known;
                    }

                    return SettingsComponents.WifiItem.Secured;
                }

                onClicked: root.enterWifi({
                    view: {
                        title: tile.networkName,
                        subtitle: tile.displayText,
                        toogle: false
                    },
                    metadata: {
                        wifiId: ""
                    }
                })
            }
        }

        StyledButton {
            id: btn

            radius: 24

            Layout.preferredHeight: 64
            Layout.fillWidth: true

            variant: StyledButton.Ghost

            Text {
                anchors.centerIn: parent
                text: NetworkingService.wifiDevice.isScanning ? "Scanning ..." : "Scan Networks"

                font {
                    family: Theme.barFont.family
                    pixelSize: 20
                    bold: true
                }

                color: Theme.fg
            }

            onClicked: () => NetworkingService.wifiDevice.setScanning(!NetworkingService.wifiDevice.isScanning)
        }
    }
}
