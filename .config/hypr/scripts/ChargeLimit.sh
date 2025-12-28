#!/bin/bash

iDIR="$HOME/.config/swaync/icons"

options="60%\n80%\n100%"
msg='Set Battery Charge Limit'
choice=$(echo -e "$options" | rofi -dmenu -i -p "Battery limit" -mesg "$msg" -theme ~/.config/rofi/config-chargelimit.rasi)

notify_user() {
  notify-send -u low -i "$1" "$2" "$3"
}

case "$choice" in
    "60%")
        asusctl -c 60 && notify_user "$iDIR/low-battery.png" " Charge Limit Set" " Charge limit set to 60%"
        ;;
    "80%")
        asusctl -c 80 && notify_user "$iDIR/half-battery.png" " Charge Limit Set" " Charge limit set to 80%"
        ;;
    "100%")
        asusctl -c 100 && notify_user "$iDIR/full-battery.png" " Charge Limit Set" " Charge limit set to 100%"
        ;;
esac
