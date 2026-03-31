#!/bin/bash
# Script 1: System Identity Report
# Author: Nizam | Course: Open Source Software
# Purpose: Displays system information like a welcome screen

# --- Variables ---
STUDENT_NAME="Nizam"
SOFTWARE_CHOICE="Git"

# --- Collect system info using command substitution ---
KERNEL=$(uname -r)                          # Get kernel version
USER_NAME=$(whoami)                         # Get current logged-in user
UPTIME=$(uptime -p)                         # Get system uptime in human-readable form
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Get distro name
CURRENT_DATE=$(date '+%d %B %Y, %H:%M:%S') # Get current date and time
HOME_DIR=$HOME                              # Get home directory of current user

# --- Display the report ---
echo "========================================"
echo "     Open Source Audit — $STUDENT_NAME"
echo "========================================"
echo ""
echo "  Software Being Audited : $SOFTWARE_CHOICE"
echo "  Linux Distribution     : $DISTRO"
echo "  Kernel Version         : $KERNEL"
echo "  Logged-in User         : $USER_NAME"
echo "  Home Directory         : $HOME_DIR"
echo "  System Uptime          : $UPTIME"
echo "  Date & Time            : $CURRENT_DATE"
echo ""
echo "========================================"
echo "  License Info"
echo "========================================"
echo "  Git is licensed under the GNU General Public License v2 (GPL v2)."
echo "  This means anyone can use, study, modify, and redistribute it freely,"
echo "  as long as they share changes under the same license."
echo "========================================"
echo ""
echo "  This Linux OS (Ubuntu) is also GPL-licensed — open source all the way down."
echo ""
