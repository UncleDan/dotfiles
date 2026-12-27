#!/bin/sh
dir=$(xdg-user-dir PICTURES 2>/dev/null)
dir=${dir:-$HOME}/Screenshot
mkdir -p "$dir"
file=$dir/$(date +%Y%m%d-%H%M%S).png
grim -l 1 "$file" && notify-send "Schermata salvata" "$file"
