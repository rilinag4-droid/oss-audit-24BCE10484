#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author    : Rili Nag
# Reg No    : 24BCE10484
# University: VIT Bhopal University
# Course    : Open Source Software
# ============================================================

STUDENT_NAME="Rili Nag"
SOFTWARE_CHOICE="Git"

# System Information
KERNEL=$(uname -r)
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime | awk -F'( |,|:)+' '{print $6" hours, "$7" minutes"}')
CURRENT_DATE=$(date '+%A, %d %B %Y %I:%M %p')

# macOS specific OS version
DISTRO=$(sw_vers -productName)" "$(sw_vers -productVersion)

OS_LICENSE="GNU General Public License version 2 (GPL v2)"

# Output
echo "======================================================="
echo "      Open Source Audit — System Identity Report       "
echo "======================================================="
echo ""
echo "  Student        : $STUDENT_NAME"
echo "  Project        : $SOFTWARE_CHOICE Audit"
echo "-------------------------------------------------------"
echo "  Operating Sys  : $DISTRO"
echo "  Kernel Version : $KERNEL"
echo "  User           : $USER_NAME"
echo "  Home Directory : $HOME_DIR"
echo "  Uptime         : $UPTIME"
echo "  Date & Time    : $CURRENT_DATE"
echo "-------------------------------------------------------"
echo "  License        : $OS_LICENSE"
echo ""
echo "  Git is a free and open-source distributed version"
echo "  control system created by Linus Torvalds."
echo "  It enables developers to collaborate, track changes,"
echo "  and build software efficiently."
echo "======================================================="