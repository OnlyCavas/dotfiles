pragma Singleton

import Quickshell
import Quickshell.Io

import QtQuick

Singleton {
    id: root

    property Process poweroffProcess: Process {
        command: ["systemctl", "poweroff"]
    }

    property Process rebootProcess: Process {
        command: ["systemctl", "reboot"]
    }

    property Process logoutProcess: Process {
        command: ["loginctl", "terminate-user", Quickshell.env("USER")]
    }

    function poweroff() {
        poweroffProcess.running = true;
    }

    function reboot() {
        rebootProcess.running = true;
    }

    function logout() {
        logoutProcess.running = true;
    }
}
