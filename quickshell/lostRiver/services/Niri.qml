pragma Singleton

import Quickshell
import Quickshell.Io
import QtQuick

Singleton {
    id: root

    property var workspaces: []
    property int selectedWorkspaceId: -1

    property var windows: ({})
    property int selectedWindow: -1

    readonly property string currentAppName: {
        const w = windows[selectedWindow] ?? null;

        if (!w || !w.app_id)
            return "desktop";

        const entry = DesktopEntries.heuristicLookup(w.app_id);
        const title = entry ? entry.name : w.app_id;

        return title.toLowerCase();
    }

    Socket {
        id: socketEvents
        path: Quickshell.env("NIRI_SOCKET")
        connected: true
        parser: SplitParser {
            onRead: line => root.handleEvent(line)
        }
        onConnectedChanged: {
            if (connected) {
                socketEvents.write('"EventStream"\n');
                socketEvents.flush();
            } else {
                reconnect.restart();
            }
        }
        onError: err => console.warn("niri socket error:", err)
    }

    Timer {
        id: reconnect
        interval: 1000
        onTriggered: socketEvents.connected = true
    }

    Socket {
        id: socketActions
        path: Quickshell.env("NIRI_SOCKET")
        connected: true
        onError: err => console.warn("niri action socket error:", err)
    }

    function handleEvent(line) {
        const handlers = {
            /* Workspace Events*/
            WorkspacesChanged: setWorkspace,
            WorkspaceActivated: updateWorkspace,
            WorkspaceActiveWindowChanged: updateActiveWindow,

            /* Workspace Events*/
            WindowOpenedOrChanged: upsertWindow,
            WindowFocusChanged: windowFocusChanged,
            WindowClosed: removeWindow
        };

        let event = JSON.parse(line);

        for (const key in event)
            if (handlers[key])
                handlers[key](event);
    }

    /* Windows */

    function setWindow(args) {
        const event = args.WindowOpenedOrChanged;
        root.windows.push(event.window);

        const focused = root.windows.find(w => w.isFocused);

        if (focused)
            root.selectedWindow = focused.id;
    }

    function upsertWindow(args) {
        const window = args.WindowOpenedOrChanged.window;

        root.windows = Object.assign({}, root.windows, {
            [window.id]: window
        });

        if (window.is_focused)
            root.selectedWindow = window.id;
    }

    function removeWindow(args) {
        const id = args.WindowClosed.id;
        const copy = Object.assign({}, root.windows);

        delete copy[id];
        root.windows = copy;

        if (root.selectedWindow === id)
            root.selectedWindow = -1;
    }

    function windowFocusChanged(args) {
        root.selectedWindow = args.WindowFocusChanged.id ?? -1;
    }

    /* Workspaces */

    function setWorkspace(ev) {
        const list = ev.WorkspacesChanged.workspaces.map(w => ({
                    id: w.id,
                    idx: w.idx,
                    output: w.output,
                    isActive: w.is_active,
                    isFocused: w.is_focused
                })).sort((a, b) => a.idx - b.idx);

        root.workspaces = list;

        const focused = list.find(w => w.isFocused);

        if (focused)
            root.selectedWorkspaceId = focused.id;
    }

    function updateWorkspace(args) {
        const event = args.WorkspaceActivated;

        root.workspaces = root.workspaces.map(w => Object.assign({}, w, {
                isActive: w.id === event.id,
                isFocused: w.id === event.id
            }));
    }

    function updateActiveWindow(args) {
        const event = args.WorkspaceActiveWindowChanged;

        root.workspaces = root.workspaces.map(w => w.id === event.workspace_id ? Object.assign({}, w, {
                activeWindowId: event.active_window_id
            }) : w);
    }

    function focusWorkspace(index) {
        socketActions.write(JSON.stringify({
            Action: {
                FocusWorkspace: {
                    reference: {
                        Index: index
                    }
                }
            }
        }) + "\n");

        socketEvents.flush();
    }
}
