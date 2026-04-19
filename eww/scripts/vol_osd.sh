#!/bin/bash
wpctl set-volume @DEFAULT_AUDIO_SINK@ "$1"
VOL=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2 * 100)}')
eww update osd_vol="$VOL"
eww open volume_osd
pkill -f "sleep 2 && eww close volume_osd" 
(sleep 2 && eww close volume_osd) &