#!/usr/bin/env bash

# Step 1: Main Menu
# Present the initial broad categories to the user
options="System\nNetwork\nApplications"
chosen_category=$(echo -e "$options" | rofi -dmenu -p "Select Category:")

# Exit early if the user hits ESC or closes the window
if [ -z "$chosen_category" ]; then
    exit 0
fi

# Step 2: Nested Submenus
# Evaluate the selection and launch a secondary Rofi instance
case "$chosen_category" in
    "System")
        sub_options="Lock\nLogout\nReboot\nShutdown"
        action=$(echo -e "$sub_options" | rofi -dmenu -p "System Action:")
        
        # Process the final decision
        case "$action" in
            "Lock") i3lock ;;
            "Logout") i3-msg exit ;;
            "Reboot") reboot ;;
            "Shutdown") poweroff ;;
        esac
        ;;

    "Network")
        # You could also link to an external helper tool here
        sub_options="Restart Wi-Fi\nShow IP Address"
        action=$(echo -e "$sub_options" | rofi -dmenu -p "Network Action:")
        
        if [ "$action" == "Restart Wi-Fi" ]; then
            nmcli radio wifi off && nmcli radio wifi on
        elif [ "$action" == "Show IP Address" ]; then
            ip_addr=$(hostname -I | awk '{print $1}')
            rofi -e "Your IP is: $ip_addr"
        fi
        ;;

    "Applications")
        sub_options="Terminal\nBrowser\nText Editor"
        action=$(echo -e "$sub_options" | rofi -dmenu -p "Launch:")
        
        case "$action" in
            "Terminal") alacritty & ;;
            "Browser") firefox & ;;
            "Text Editor") nvim & ;;
        esac
        ;;
esac
