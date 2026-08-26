#!/bin/bash

tmux rename-window "neovim"

tmux new-window -n "ipc a"
tmux new-window -n "ipc b"
tmux new-window -n "ipc c"
tmux new-window -n "client a"
tmux new-window -n "client b"
tmux new-window -n "wingman"
tmux new-window -n "helper"

tmux select-window -t "neovim"
$EDITOR .
