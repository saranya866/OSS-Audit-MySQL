#!/bin/bash
# Script 2: FOSS Package Inspector | Author: Saranya Kit | Roll: 24BCY10070
# Open Source Audit – VIT Bhopal | Subject: MySQL

PACKAGE="mysql-server"

if rpm -q "$PACKAGE" &>/dev/null; then
    echo "[✓] $PACKAGE installed (RPM)"
    rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary'
elif dpkg -l "$PACKAGE" &>/dev/null 2>&1; then
    echo "[✓] $PACKAGE installed (DPKG)"
    dpkg -l "$PACKAGE" | grep '^ii' | awk '{print "Version:", $3}'
elif command -v mysql &>/dev/null; then
    echo "[✓] mysql client found in PATH"
    mysql --version
else
    echo "[✗] MySQL not installed. Install: sudo dnf install mysql-server"
fi

case "$PACKAGE" in
    mysql-server|mysql)
        echo "MySQL: The database that powered the early web."
        echo "Dual-licensed: GPL v2 + Commercial --- a model for"
        echo "sustainable open source business." ;;
    mariadb-server)
        echo "MariaDB: Community fork of MySQL, born when Oracle"
        echo "acquired Sun. Proves copyleft licenses work." ;;
    git) echo "Git: Built by Linus Torvalds in 10 days." ;;
    *) echo "$PACKAGE: Part of the FOSS ecosystem." ;;
esac
