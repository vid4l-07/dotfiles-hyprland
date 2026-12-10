#!/bin/bash

FOLDER="/tmp/Screenshots"
FILE="$FOLDER/screenshot_$(date +%Y-%m-%d_%H-%M-%S).png"

mkdir -p $FOLDER

grim -g "$(slurp)" "$FILE" && wl-copy < "$FILE" && notify-send "Screenshot" "Screenshot guardado en $FILE"

