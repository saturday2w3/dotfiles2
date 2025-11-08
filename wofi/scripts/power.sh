#!/bin/bash

# Power menu options
options="Shutdown\nReboot\nSuspend\nLogout\nLock"

# Launch Wofi menu
choice=$(echo -e "$options" | wofi --dmenu --prompt "Power Menu:")

# Debug: see what choice was selected
echo "Selected: $choice"

# Take action based on selection
case "$choice" in
    Shutdown)
        systemctl poweroff
        ;;
    Reboot)
        systemctl reboot
        ;;
    Suspend)
        systemctl suspend
        ;;
    Logout)
        if [ "$XDG_SESSION_TYPE" = "wayland" ]; then
            swaymsg exit
        else
            i3-msg exit
        fi
        ;;
    Lock)
        if command -v swaylock &> /dev/null; then
            swaylock
        elif command -v i3lock &> /dev/null; then
            i3lock
        else
            notify-send "No lock command found!"
        fi
        ;;
    *)
        echo "Cancelled or unknown option"
        ;;
esac
