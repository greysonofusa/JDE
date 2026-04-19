#!/bin/bash
sinks=$(pactl list sinks | grep -E '(Sink #|Description:)' | sed -e 'N;s/\n/ /' | sed -E 's/.*Sink #([0-9]+).*Description: (.*)/\1 | \2/')
selected=$(echo "$sinks" | wofi --dmenu --prompt "Select Audio Output:" --location top_right --xoffset -150 --yoffset 60 --lines 5)
if [ -n "$selected" ]; then
    sink_id=$(echo "$selected" | awk '{print $1}')
    pactl set-default-sink "$sink_id"
fi