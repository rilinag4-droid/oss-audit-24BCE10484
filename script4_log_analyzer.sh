#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author    : Rili Nag
# Reg No    : 24BCE10484
# ============================================================

LOGFILE=$1
KEYWORD=${2:-"error"}

# Check input
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/system.log error"
    exit 1
fi

# Retry mechanism
ATTEMPTS=0
MAX_ATTEMPTS=3

while [ ! -f "$LOGFILE" ]; do
    ATTEMPTS=$((ATTEMPTS + 1))

    if [ $ATTEMPTS -ge $MAX_ATTEMPTS ]; then
        echo "Error: File not found after $MAX_ATTEMPTS attempts."
        exit 1
    fi

    echo "File not found. Attempt $ATTEMPTS/$MAX_ATTEMPTS"
    read -p "Enter valid file path: " LOGFILE
done

# Empty file check
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: File is empty."
    exit 0
fi

# Report
echo "======================================================="
echo "             Log File Analyzer Report                  "
echo "======================================================="
echo "File    : $LOGFILE"
echo "Keyword : $KEYWORD"
echo "-------------------------------------------------------"

# Count matches (optimized)
COUNT=$(grep -i "$KEYWORD" "$LOGFILE" | wc -l)

echo ""
echo "Keyword '$KEYWORD' found : $COUNT times"
echo ""

# Show matches
if [ "$COUNT" -gt 0 ]; then
    echo "Last 5 matching lines:"
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
else
    echo "No matching lines found."
fi

echo ""
echo "======================================================="
echo "Analysis complete."
echo "======================================================="