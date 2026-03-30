#!/bin/bash
# Script 3: Disk and Permission Auditor | Author: Saranya Kit | Roll: 24BCY10070
# Open Source Audit – VIT Bhopal | Subject: MySQL

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/var/lib/mysql")

printf "%-28s %-12s %-10s %-8s\n" "DIRECTORY" "PERMISSIONS" "OWNER" "SIZE"
echo "-----------------------------------------------------------"

for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-28s %-12s %-10s %-8s\n" \
            "$DIR" "$PERMS" "$OWNER" "${SIZE:-N/A}"
    else
        printf "%-28s %s\n" "$DIR" "[ NOT FOUND ]"
    fi
done

echo ""
echo "--- MySQL-specific paths ---"
MYSQL_PATHS=("/etc/my.cnf" "/etc/my.cnf.d" "/var/log/mysqld.log" "/var/run/mysqld")
for PATH_CHECK in "${MYSQL_PATHS[@]}"; do
    if [ -e "$PATH_CHECK" ]; then
        PERMS=$(ls -ld "$PATH_CHECK" | awk '{print $1}')
        OWNER=$(ls -ld "$PATH_CHECK" | awk '{print $3}')
        echo "[✓] $PATH_CHECK | $PERMS | owner: $OWNER"
    else
        echo "[✗] $PATH_CHECK not found"
    fi
done
