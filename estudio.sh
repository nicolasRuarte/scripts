#!/usr/bin/env bash

MATERIA=$1

if [ "$MATERIA" = "" ]; then
    echo "Por favor, especifica una materia"
    exit 0
fi

SESSION_NAME="estudio"
BROWSER_PATH="/home/nico/binaries/zen/zen-bin"

if tmux has-session -t $SESSION_NAME 2>/dev/null; then
    tmux attach -t $SESSION_NAME
    exit 0
fi

tmux new -d -s $SESSION_NAME
tmux rename-window -t $SESSION_NAME:1 "estudio"

# Las operaciones de abrir pestañas en el navegador requieren de ya estar en el workspace de estudio con antelación
if [ "$MATERIA" = "analisis" ]; then
    tmux send-keys -t $SESSION_NAME:1 "z analisis; nvim ." Enter
fi

if [ "$MATERIA" = "analisis-2" ]; then
    tmux send-keys -t $SESSION_NAME:1 "z analisis-2; nvim ." Enter
    i3-msg "workspace 1; exec $BROWSER_PATH ~/colegio/facu-1ro/analisis-2/james-stewart-una-variable.pdf"
    sleep 1
    i3-msg "workspace 1; exec $BROWSER_PATH ~/colegio/facu-1ro/analisis-2/james-stewart-varias-variables.pdf"
    i3-msg "workspace 1; exec $BROWSER_PATH https://www.geogebra.org/graphing"
fi

if [ "$MATERIA" = "discreta" ]; then
    tmux send-keys -t $SESSION_NAME:1 "z discr; nvim ." Enter
fi

if [ $MATERIA = "algebra" ]; then
    tmux send-keys -t $SESSION_NAME:1 "z algebra; nvim ." Enter
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab 'file:///home/nico/colegio/facu-1ro/algebra/tiraboschi.pdf'"
    sleep 1
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab 'file:///home/nico/colegio/facu-1ro/algebra/tesauri.pdf'"
    sleep 1
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab 'file:///home/nico/colegio/facu-1ro/algebra/kenneth-hoffman.pdf'"
    sleep 1
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab 'file:///home/nico/colegio/facu-1ro/algebra/elon-lages-lima.pdf'"
    sleep 1
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab 'file:///home/nico/colegio/facu-1ro/algebra/howard-anton.pdf'"
    sleep 5
fi

if [ $MATERIA = "algos-1" ]; then
    tmux send-keys -t $SESSION_NAME:1 "z algos-1; nvim ." Enter
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab file:///home/nico/colegio/facu-1ro/algos-1/apuntovich.html"
    i3-msg "workspace 1; exec --no-startup-id $BROWSER_PATH --new-tab file:///home/nico/colegio/facu-1ro/algos-1/calculo-programas.pdf"
    sleep 5
fi

# Conservar el orden acá porque sino se inicia el tmux y nunca llega a la parte del script que inicia el Obsidian
i3-msg "workspace 2; exec --no-startup-id /usr/bin/obsidian"
sleep 5

sleep 1
tmux new-window -t $SESSION_NAME -n "syncthing"
tmux send-keys -t $SESSION_NAME:2 "syncthing" Enter
tmux attach-session -t $SESSION_NAME

exit
