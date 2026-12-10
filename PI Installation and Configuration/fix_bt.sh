#!/bin/bash
if ! bluetoothctl list | grep -q "Controller"; then
    echo "Bluetooth controller missing. Resetting USB port 1-1.3..."
    echo "1-1.3" > /sys/bus/usb/drivers/usb/unbind
    sleep 2
    echo "1-1.3" > /sys/bus/usb/drivers/usb/bind
fi
# this does not hurt to do it even if it is powered on
bluetoothctl power on
MAC=$(cat /home/pro/.config/headset_mac)
bluetoothctl connect $MAC
