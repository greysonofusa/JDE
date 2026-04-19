#!/bin/bash
windows=$(wlrctl window list | awk '{print $2}')
output="(box :orientation \"h\" :space-evenly false "
for app in $windows; do
    icon=""
    if [[ "${app,,}" == *"firefox"* ]] || [[ "${app,,}" == *"phantom"* ]]; then icon=""; fi
    if [[ "${app,,}" == *"foot"* ]]; then icon=""; fi
    if [[ "${app,,}" == *"pcmanfm"* ]]; then icon=""; fi
    output+="(button :class \"task-icon\" :onclick \"wlrctl window focus $app\" \"$icon\") "
done
output+=")"
echo "$output"