#!/bin/bash

options=" Shutdown\n Reboot\n Suspend"

chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power")

case "$chosen" in
    " Shutdown")
        poweroff
        ;;
    " Reboot")
        reboot
        ;;
    " Suspend")
        systemctl suspend
        ;;
esac
