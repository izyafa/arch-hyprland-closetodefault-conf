#!/bin/bash

DIR="$HOME/Pictures/Wallpapers"

# Build list with full path as the "hidden" text
LIST=""
for file in "$DIR"/*.{jpg,jpeg,png,webp}; do
    [ -f "$file" ] && LIST+="${file}\0icon\x1f${file}\n"
done

CHOICE=$(echo -en "$LIST" | rofi -dmenu -i -p "Gallery" -show-icons -theme-str '
    window { width: 900px; }
    listview { columns: 3; lines: 2; spacing: 15px; }
    element { orientation: vertical; border-radius: 12px; }
    element-icon { size: 250px; horizontal-align: 0.5; }
    element-text { enabled: false; }
')

if [ -n "$CHOICE" ]; then
    swww img "$CHOICE" --transition-type grow --transition-fps 60
fi
