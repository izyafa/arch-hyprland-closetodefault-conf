#!/bin/bash

DIR="$HOME/Pictures/Wallpapers"

# Build list
LIST=""
for file in "$DIR"/*.{jpg,jpeg,png,webp}; do
    [ -f "$file" ] && LIST+="${file}\0icon\x1f${file}\n"
done

# The Refined Gallery
CHOICE=$(echo -en "$LIST" | rofi -dmenu -i -p "Wallpapers" -show-icons -theme-str '
    window {
        width:            1000px;
        height:           650px;
        border-radius:    15px;
        background-color: #11111b; /* Even darker blue-black */
    }

    mainbox { children: [ listview ]; }

    listview {
        columns:      3;
        lines:        3; /* Shows 9 images before scrolling */
        spacing:      15px;
        padding:      20px;
        cycle:        true;
        scrollbar:    false;
        background-color: transparent;
    }

    element {
        orientation:      vertical;
        padding:          0px; /* Removed padding to fix white borders */
        border-radius:    10px;
        background-color: transparent;
    }

    element selected {
        background-color: #313244;
    }

    element-icon {
        size:             280px; /* Bigger thumbnails */
        cursor:           pointer;
        horizontal-align: 0.5;
        /* "Fill" effect: this prevents the white/empty letterboxing */
        expand:           true; 
    }

    element-text { enabled: false; }
')

# Only change wallpaper if a choice was made (doesn't run if Esc is pressed)
if [ -n "$CHOICE" ]; then
    pgrep -x awww-daemon > /dev/null || awww-daemon &
    awww img "$CHOICE" --transition-type grow --transition-duration 5.0 --transition-fps 60
fi

