pragma Singleton

import Quickshell
import Quickshell.Networking

import "."

Singleton {
    id: root

    property WifiDevice wifiDevice: WifiDevice {
        device: Networking.devices.values.find(d => d.type === DeviceType.Wifi && d.connected) ?? null
    }

    property WiredDevice wiredDevice: WiredDevice {
        device: Networking.devices.values.find(d => d.type === DeviceType.Wired && d.connected) ?? null
    }
}
