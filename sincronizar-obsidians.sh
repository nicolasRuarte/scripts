#!/usr/bin/env bash

SESSION_NAME="syncthing"


if tmux has-session -t $SESSION_NAME 2>/dev/null; then
    echo "Sesión ya iniciada. Abortando"
    exit 0
fi

echo "Iniciando sesión con syncthing"
tmux new -d -s $SESSION_NAME
tmux send-keys -t $SESSION_NAME:1 "syncthing" Enter
