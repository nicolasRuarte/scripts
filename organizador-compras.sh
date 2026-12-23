#!/usr/bin/env bash
BROWSER="/home/nico/binaries/zen/zen-bin"

i3-msg "workspace 1; exec --no-startup-id $BROWSER"
sleep 2

i3-msg "workspace 4; exec /usr/bin/obsidian"
sleep 2

SESSION_NAME="organizador-compras"

if [ tmux has-session -t $SESSION_NAME 2>/dev/null ]; then
    tmux attach -t $SESSION_NAME
    exit 0
fi

tmux new -d -s $SESSION_NAME
tmux rename-window -t $SESSION_NAME:1 "coding"
tmux send-keys -t $SESSION_NAME:1 "z organizador-compras; nvim ." Enter

tmux new-window -t $SESSION_NAME -n "testing"
tmux send-keys -t $SESSION_NAME:2 "z organizador-compras" Enter
tmux send-keys -t $SESSION_NAME:2 "go build .; ~/mis-apps/organizador-compras/organizador-compras"

tmux attach -t $SESSION_NAME
