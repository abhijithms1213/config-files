#!/bin/bash

selected=$(echo -e "apps\ncapsLockSwap" | rofi -dmenu)

case "$selected" in
  "apps")
    sh ~/.config/rofi/themesMine/launcher_apps.sh
    echo "apps"
    ;;
  "capsLockSwap")
    cat ~/configfiles/keyd/default.conf | sudo tee /etc/keyd/default.conf
    sudo keyd reload
    echo "caps"
    ;;
  *)
    echo "Selection cancelled"
    ;;
esac

