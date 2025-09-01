#!/bin/bash

#------------------------------------------------------------------------------------------------------------------------------------------------
# ralink-bt-sleep.sh
#
# Ralink RT3290 Bluetooth Power Management Support.
#------------------------------------------------------------------------------------------------------------------------------------------------

case "$1" in
    pre)
        rfkill block bluetooth
        logger -t "ralink-bt" "Bluetooth toggled ($1-$2) to trigger firmware sync."
    ;;
    post)
        rfkill unblock bluetooth
        logger -t "ralink-bt" "Bluetooth toggled ($1-$2) to restore original state."
    ;;
esac
