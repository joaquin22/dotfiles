#!/bin/bash

if [ "$1" = "--toggle" ]; then
    if bluetoothctl show 2>/dev/null | grep -q "Powered: yes"; then
        rfkill block bluetooth 2>/dev/null || bluetoothctl power off
    else
        rfkill unblock bluetooth 2>/dev/null || bluetoothctl power on
    fi
    exit 0
fi

# Check if bluetooth controller is powered on
if ! bluetoothctl show 2>/dev/null | grep -q "Powered: yes"; then
    echo '{"status": "off", "text": "Disconnected", "class": "off"}'
    exit 0
fi

# Bluetooth is powered on - check for connected devices
device=$(bluetoothctl devices Connected 2>/dev/null | awk '{$1=""; $2=""; print $0}' | sed 's/^[ \t]*//' | head -n 1)

if [ -n "$device" ]; then
    # Escape any double quotes in device name for valid JSON
    device_clean=$(echo "$device" | sed 's/"/\\"/g')
    echo "{\"status\": \"connected\", \"text\": \"$device_clean\", \"class\": \"on\"}"
else
    echo '{"status": "on", "text": "Disconnected", "class": "on"}'
fi

