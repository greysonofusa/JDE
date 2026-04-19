#!/bin/bash
brightnessctl set "$1"
# Get current brightness percentage
BRIGHT=$(brightnessctl i | grep -oP '\(\K[0-9]+(?=%\))')
eww update osd_bright="$BRIGHT"
eww open bright_osd
pkill -f "sleep 2 && eww close bright_osd"
(sleep 2 && eww close bright_osd) &