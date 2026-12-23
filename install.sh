#!/bin/bash

link () {
  # $1 - folder
  # $2 - dest
  src=$(realpath -- $1) || exit 1

  if [ -e "$2"] && [! -L "$2"]; then
    echo "skipping $2: already exists and isn't a symlink" >&2
    return 1
  fi

  mkdir -p -- $(dirname -- "$2")
  ln -sfn "$src" "$2"
}

link niri ~/.config/niri
link kitty ~/.config/kitty
