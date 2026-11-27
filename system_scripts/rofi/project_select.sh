#!/bin/bash

selected=$(echo -e "vicina\nInCompletes" | rofi -dmenu)

case "$selected" in
  "vicina")
    hyprctl dispatch workspace 3
    sh /home/cj/Documents/projects/scripts/theme-switch-arch/rofi_selector.sh devops
    sleep 4
    code /home/cj/Documents/projects/flutter/startup/radius_flutter
    sleep 25
    hyprctl dispatch workspace 7
    hyprctl dispatch exec "firefox --new-tab https://www.figma.com/design/Tk2ZRq8CILXqMN5tuvZWjL/ui-ecommerce?t=JQtymAvPDcNZKBzH-0"
    ;;
  "InCompletes")
    subcommands="habitTracker\nCheckmate -startup\nback"
    inner_categories=$(echo -e "$subcommands" | rofi -dmenu)
    case "$inner_categories" in
      "habitTracker") 
        notify-send "selected $inner_categories"
        sh /home/cj/Documents/projects/scripts/theme-switch-arch/rofi_selector.sh devops
        sleep 4
        hyprctl dispatch workspace 3
        code /home/cj/Documents/projects/flutter/DigitalRewardSys/drewardsystem/
        ;;
      "Checkmate -startup")
        notify-send "selected $inner_categories"
        sh /home/cj/Documents/projects/scripts/theme-switch-arch/rofi_selector.sh devops
        sleep 4
        hyprctl dispatch workspace 3
        code /home/cj/Documents/projects/flutter/startup/checkmate/
        ;;
      "back") sh /home/cj/configfiles/system_scripts/rofi/project_select.sh
        ;;
      *) 
        notify-send "exited"
        ;;
    esac
    ;;
  "")
    echo "Selection cancelled"
    ;;
esac
