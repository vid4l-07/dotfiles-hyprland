#!/bin/bash

COMMAND=""
HEIGHT=220
WIDTH=200

while getopts "c:h:w:" opt; do
    case "$opt" in
        c)
            COMMAND="$OPTARG"
            ;;
        h)
            HEIGHT="$OPTARG"
            ;;
        w)
            WIDTH="$OPTARG"
            ;;
        *)
            echo "Uso: $0 -c <comando> -h <height> -w <width>"
            exit 1
            ;;
    esac
done

if [[ -z "$COMMAND" ]]; then
    echo "Error: debes especificar un comando con -c"
    echo "Uso: $0 -c <comando> -h <height> -w <width>"
    exit 1
fi

hyprctl dispatch exec "[float; size $WIDTH $HEIGHT; center] kitty sh -c '$COMMAND'"
