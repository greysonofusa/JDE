#!/bin/bash
networks=$(nmcli -t -f SSID,SIGNAL dev wifi list | grep -v "^:" | sort -t: -k2 -nr | awk -F: '!seen[$1]++')
yuck="(box :orientation \"v\" :space-evenly false "
while IFS=: read -r ssid signal; do
    yuck+="(button :class \"dropdown-item\" :onclick \"~/.config/eww/scripts/wifi_connect.sh '$ssid' & eww update wifi_reveal=false\" \"$ssid ($signal%)\") "
done <<< "$networks"
yuck+=")"
echo "$yuck"