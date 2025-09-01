#!/bin/bash

#------------------------------------------------------------------------------------------------------------------------------------------------
# ralink-bt-init.sh
#
# Ralink RT3290 Bluetooth Init Script
#------------------------------------------------------------------------------------------------------------------------------------------------

echo "Starting Ralink RT3290 Bluetooth..."

# Verify and load module.
if ! lsmod | grep -q rtbth; then
    echo "Loading module rtbth..."
    modprobe rtbth
else
    echo "Module rtbth already loaded."
fi

# Create device if not exists.
if [[ ! -e /dev/rtbth ]]; then
    echo "Creating device /dev/rtbth..."
    mknod /dev/rtbth c 192 0
    chmod 666 /dev/rtbth
else
    echo "Device /dev/rtbth already exists."
fi

# Run rtbt
if [[ $(pgrep -xc rtbt) -eq 0 ]]; then
    if [[ -x /usr/bin/rtbt ]]; then
        echo "Running rtbt..."
        /usr/bin/rtbt >> /var/log/ralink-bt.log 2>&1 &
    else
        echo "Faile to run rtbt."
        exit 1
    fi
else
    echo "Process rtbt already running."
fi
