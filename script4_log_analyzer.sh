#!/bin/bash
# Script 4: Log File Analyzer | Author: Saranya Kit | Roll: 24BCY10070
# Open Source Audit – VIT Bhopal | Subject: MySQL
# Usage: ./script4_log_analyzer.sh /var/log/mysqld.log [keyword]

LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0
LINE_NUM=0

[ -z "$LOGFILE" ] && { echo "Usage: $0 <logfile> [keyword]"; exit 1; }

if [ ! -f "$LOGFILE" ]; then
    echo "File not found, trying MySQL log fallbacks..."
    for F in /var/log/mysqld.log /var/log/mysql/error.log /var/log/syslog; do
        [ -f "$F" ] && { LOGFILE=$F; break; }
    done
fi

if [ ! -f "$LOGFILE" ]; then
    echo "[✗] No log file found. Please specify a valid path."
    exit 1
fi

echo "Scanning: $LOGFILE"
echo "Keyword : '$KEYWORD'"
echo "-------------------------------------------"

TMPFILE=$(mktemp /tmp/log_matches.XXXXXX)

while IFS= read -r LINE; do
    LINE_NUM=$((LINE_NUM + 1))
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
        echo "$LINE" >> "$TMPFILE"
    fi
done < "$LOGFILE"

PERCENT=$(awk "BEGIN {if ($LINE_NUM>0) printf \"%.2f\", ($COUNT/$LINE_NUM)*100; else print 0}")

echo "Scanned   : $LINE_NUM lines"
echo "Matches   : $COUNT occurrences of '$KEYWORD'"
echo "Percentage: $PERCENT%"
echo ""
echo "--- Last 5 matches ---"
tail -5 "$TMPFILE"

rm -f "$TMPFILE"
