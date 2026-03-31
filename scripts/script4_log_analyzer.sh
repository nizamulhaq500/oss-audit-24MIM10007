#!/bin/bash
# Script 4: Log File Analyzer
# Author: Nizam | Course: Open Source Software
# Purpose: Reads a log file line by line, counts keyword matches,
#          and prints the last 5 matching lines

# --- Accept log file and keyword as command-line arguments ---
LOGFILE=$1
KEYWORD=${2:-"error"}   # Default keyword is 'error' if none provided
COUNT=0                  # Counter variable to track matches

# --- Check if a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  Usage: ./script4_log_analyzer.sh <logfile> [keyword]"
    echo "  Example: ./script4_log_analyzer.sh /var/log/dpkg.log warning"
    exit 1
fi

# --- Check if the file actually exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  Error: File '$LOGFILE' not found."
    exit 1
fi

# --- Check if file is empty, retry logic ---
ATTEMPTS=0
while [ ! -s "$LOGFILE" ] && [ $ATTEMPTS -lt 3 ]; do
    echo "  Warning: File is empty. Retrying... (attempt $((ATTEMPTS+1)))"
    sleep 1
    ATTEMPTS=$((ATTEMPTS + 1))
done

if [ ! -s "$LOGFILE" ]; then
    echo "  Error: File is still empty after retries. Exiting."
    exit 1
fi

echo "========================================"
echo "   Log File Analyzer"
echo "========================================"
echo "  File    : $LOGFILE"
echo "  Keyword : $KEYWORD"
echo "========================================"
echo ""

# --- While loop: read file line by line and count keyword matches ---
while IFS= read -r LINE; do
    # If the line contains the keyword (case-insensitive), increment counter
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "  Total lines matching '$KEYWORD' : $COUNT"
echo ""

# --- Print last 5 matching lines using grep and tail ---
echo "========================================"
echo "   Last 5 Matching Lines"
echo "========================================"
echo ""
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -z "$MATCHES" ]; then
    echo "  No lines found containing '$KEYWORD'."
else
    echo "$MATCHES"
fi

echo ""
echo "========================================"
