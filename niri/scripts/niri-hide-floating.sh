#!/usr/bin/bash

MAX_FLOATING_WINDOWS=1
GAP=76
MAX_GAPS=10

MAX_HEIGHT_HIDE=1972
MAX_WIDTH_HIDE=1080

G_OUTPUT=$(niri msg -j workspaces | jq -r '.[] | select(.is_focused) | .output')
read -r G_WIDTH G_HEIGHT < <(
  niri msg -j outputs | jq -r --arg o "$G_OUTPUT" '.[$o].logical | "\(.width) \(.height)"'
)

workspace_id=$(niri msg -j workspaces | jq '.[] | select(.is_active) | .id')

mapfile -t fwds < <(niri msg -j windows \
  | jq -c --argjson wsid "$workspace_id" '[.[]
| select(.is_floating and .workspace_id == $wsid)]
| sort_by(.focus_timestamp.secs, .focus_timestamp.nanos) | reverse | .[]')

height=$(( G_HEIGHT - GAP ))
width=$(( G_WIDTH - GAP ))

for index in "${!fwds[@]}"; do
  id=$(jq '.id' <<< "${fwds[index]}")

  c_width=$(jq '.layout.tile_pos_in_workspace_view[0] | floor' <<< "${fwds[index]}")
  c_height=$(jq '.layout.tile_pos_in_workspace_view[1] | floor' <<< "${fwds[index]}")

  if ((index < MAX_FLOATING_WINDOWS)); then
    if [[ $c_height -ge $height ]]; then
      niri msg action center-window --id "$id"
      niri msg action focus-floating
    else
      niri msg action move-floating-window --id "$id" -y $height
      niri msg action focus-tiling
    fi
  else
    if [[ $c_width -ge $width ]]; then
      niri msg action move-floating-window --id "$id" -x "$(( G_WIDTH - 501 - MAX_GAPS ))"
    else
      niri msg action move-floating-window --id "$id" -x $width
    fi
  fi
done
