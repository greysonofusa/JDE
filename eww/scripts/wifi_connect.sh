#!/bin/bash
SSID="$1"
if nmcli connection show | grep -wq "$SSID"; then
    nmcli connection up "$SSID"
else
    PASS=$(echo "" | wofi --dmenu --prompt "Password for $SSID:" --password --lines 1)
    if [ -n "$PASS" ]; then
        nmcli dev wifi connect "$SSID" password "$PASS"
    fi
fi