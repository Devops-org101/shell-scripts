#!/bin/bash
#Script: system_info.sh
#Purpose: Display system information
#Author: Vishal

#Exit on error
set -e

#Variables
HOSTNAME=$(hostname)
DATE=$(date)

#Main logic
echo "===== System Information ====="
echo "Hostname: $HOSTNAME"
echo "Date: $DATE"
echo "Uptime: $(uptime -p)"
echo "Disk Usage: $(df -h / | awk 'NR==2 {print $5}')"

