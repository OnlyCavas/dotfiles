pragma Singleton

import Quickshell
import QtQuick

Singleton {
    readonly property string clock: Qt.formatDateTime(sysClock.date, "hh:mm")
    readonly property string date: Qt.formatDateTime(sysClock.date, "ddd, MMM d")

    readonly property string calendarWeek: Qt.formatDateTime(sysClock.date, "ddd")
    readonly property string calendarDate: Qt.formatDateTime(sysClock.date, "d")

    SystemClock {
        id: sysClock
        precision: SystemClock.Minutes
    }
}
