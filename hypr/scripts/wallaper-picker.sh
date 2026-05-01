#!/bin/bash

DIR="$HOME/Pictures/Wallpapers"

# Build list
LIST=""
for file in "$DIR"/*.{jpg,jpeg,png,webp}; do
    [ -f "$file" ] && LIST+="${file}\0icon\x1f${file}\n"
done

# The "Prettier" Rofi Gallery
CHOICE=$(echo -en "$LIST" | rofi -dmenu -i -p "Wallpapers" -show-icons -theme-str '
    /* General window settings */
    window {
        width:            850px;
        height:           550px;
        border:           2px;
        border-radius:    15px;
        border-color:     #313244; /* Dark grey-blue */
        background-color: #1e1e2e; /* Deep dark blue-grey */
    }

    /* Remove the search bar */
    mainbox { children: [ listview ]; background-color: transparent; }

    /* The Grid */
    listview {
        columns:      3;
        lines:        2;
        spacing:      20px;
        padding:      30px;
        cycle:        true;
        dynamic:      true;
        layout:       vertical;
        background-color: transparent;
    }

    /* Individual items */
    element {
        orientation:      vertical;
        padding:          15px;
        border-radius:    10px;
        background-color: transparent;
        text-color:       #cdd6f4;
    }

    /* When hovering or selecting with arrows */
    element selected {
        background-color: #313244;
        border:           1px;
        border-color:     #89b4fa; /* Light blue accent */
    }

    element-icon {
        size:             200px;
        horizontal-align: 0.5;
        background-color: transparent;
    }

    element-text { enabled: false; }
')

if [ -n "$CHOICE" ]; then
    pgrep -x awww-daemon > /dev/null || awww-daemon &
    awww img "$CHOICE" --transition-type grow --transition-duration 1.5
fi