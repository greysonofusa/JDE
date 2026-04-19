#!/bin/bash
bluetoothctl power on > /dev/null
devices=$(bluetoothctl devices | awk '{out=$3; for(i=4;i<=NF;i++){out=out" "$i}; print $2 " | " out}')
selected=$(echo "$devices" | wofi --dmenu --prompt "Bluetooth Devices:" --location top_right --xoffset -100 --yoffset 60 --lines 5)
if [ -n "$selected" ]; then
    mac=$(echo "$selected" | awk '{print $1}')
    if bluetoothctl info "$mac" | grep -q "Connected: yes"; then
        bluetoothctl disconnect "$mac"
    else
        bluetoothctl connect "$mac"
    fi
fi