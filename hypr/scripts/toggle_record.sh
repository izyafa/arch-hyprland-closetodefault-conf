#!/bin/bash

if pgrep -x "wl-screenrec" > /dev/null
then
    pkill -SIGINT wl-screenrec
else
    wl-screenrec --low-power=on -f ~/Videos/full_screen_$(date +%Y-%m-%d_%H-%M-%S).mp4
fi
