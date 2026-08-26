#!/usr/bin/bash

MAX_FLOATING_WINDOWS=1
MAX_SIDE_TILED_WINDOWS=2
MAX_GAPS=10

TILED_WINDOW_HEIGHT=380
TILED_WINDOW_WIDTH=501

G_OUTPUT=$(niri msg -j workspaces | jq -r '.[] | select(.is_focused) | .output')
read -r G_WIDTH G_HEIGHT < <(
  niri msg -j outputs | jq -r --arg o "$G_OUTPUT" '.[$o].logical | "\(.width) \(.height)"'
)

tile_aside ()
{
  local re="${1:-}"
  workspace_id=$(niri msg -j workspaces | jq '.[] | select(.is_active) | .id')

  mapfile -t fwds < <(niri msg -j windows \
    | jq -c --arg re "$re" --argjson wsid "$workspace_id" '[.[]
      | select(.is_floating)
      | select(.workspace_id == $wsid)
      | select(.app_id | test($re) | not)
    ]
    | sort_by(.focus_timestamp.secs, .focus_timestamp.nanos) | reverse | .[]')

  tiled_height=$G_HEIGHT
  tiled_width=$G_WIDTH
  rank=0

  for index in "${!fwds[@]}"; do
    id=$(jq '.id' <<< "${fwds[$index]}")

    if ((index < MAX_FLOATING_WINDOWS)); then
      main_w=1200; main_h=800
      niri msg action set-window-width  --id "$id" "$main_w"
      niri msg action set-window-height --id "$id" "$main_h"
      niri msg action move-floating-window --id "$id" \
        -x "$(( (tiled_width  - main_w) / 2 ))" \
        -y "$(( (tiled_height - main_h) / 2 ))"
    else
      niri msg action set-window-height --id "$id" "$TILED_WINDOW_HEIGHT"
      niri msg action set-window-width --id "$id" "$TILED_WINDOW_WIDTH"

      height=$TILED_WINDOW_HEIGHT

      rank=$(( index - MAX_FLOATING_WINDOWS ))
      r=$(( rank < MAX_SIDE_TILED_WINDOWS ? rank : MAX_SIDE_TILED_WINDOWS ))
      dock_height=$((tiled_height - height - MAX_GAPS - r * (height + MAX_GAPS)))

      niri msg action move-floating-window --id "$id" -x "$(( tiled_width - TILED_WINDOW_WIDTH - MAX_GAPS ))" -y "$dock_height"
    fi
  done
}

EXCLUDE='^org\.gnome\.Calculator'

while read -r line; do
  case "$line" in
    *WindowOpenedOrChanged*)
      if jq -e '.WindowOpenedOrChanged.window.is_floating' <<< "$line" >/dev/null; then
        tile_aside "$EXCLUDE"
      fi ;;
    *WindowClosed*) tile_aside "$EXCLUDE" ;;
  esac
done < <(niri msg --json event-stream)
