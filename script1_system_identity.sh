#!/bin/bash
# Script 1: System Identity Report | Author: Saranya Kit | Roll: 24BCY10070
# Open Source Audit – VIT Bhopal | Subject: MySQL

STUDENT_NAME="Saranya Kit"
SOFTWARE_CHOICE="MySQL"

KERNEL=$(uname -r)
DISTRO=$(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
USER_NAME=$(whoami)
HOME_DIR=$HOME
UPTIME=$(uptime -p)
CURRENT_DATE=$(date '+%A, %d %B %Y')
CURRENT_TIME=$(date '+%H:%M:%S')
OS_LICENSE="GNU General Public License v2 (GPL-2.0)"

echo "======================================================="
echo "  OPEN SOURCE AUDIT --- SYSTEM IDENTITY REPORT"
echo "  Student: $STUDENT_NAME | Software: $SOFTWARE_CHOICE"
echo "======================================================="
echo "  Distro  : $DISTRO"
echo "  Kernel  : $KERNEL"
echo "  User    : $USER_NAME | Home: $HOME_DIR"
echo "  Uptime  : $UPTIME"
echo "  Date    : $CURRENT_DATE $CURRENT_TIME"
echo "  OS Lic. : $OS_LICENSE"
echo "  MySQL   : Dual-licensed --- GPL v2 + Commercial"
echo "======================================================="
