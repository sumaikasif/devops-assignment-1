#!/bin/bash

# Store hostname and date in variables
HOSTNAME=$(hostname)
TODAY=$(date +%Y-%m-%d)
USER_NAME=$(whoami)

# Print the information
echo "System Report"
echo "-------------"
echo "Hostname: $HOSTNAME"
echo "Date: $TODAY"
echo "Current User: $USER_NAME"
echo "Disk Usage of /:"
df -h /
