#!/bin/bash

niri msg --json event-stream | jq --unbuffered -r '.WorkspaceActivated | select(. != null) | if .id == 1 then "true" else "false" end ' | while read -r active; do
    qs ipc call frame setWorkspace "$active"
done
