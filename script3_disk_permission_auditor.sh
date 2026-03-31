#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author    : Rili Nag
# Reg No    : 24BCE10484
# ============================================================

DIRS=("/etc" "/var/log" "/Users" "/usr/bin" "/tmp")

echo "======================================================="
echo "         Disk and Permission Auditor Report           "
echo "======================================================="
echo ""

printf "%-20s %-25s %-10s\n" "Directory" "Permissions (Owner Group)" "Size"
echo "-------------------------------------------------------"

for DIR in "${DIRS[@]}"; do

    if [ -d "$DIR" ]; then
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        printf "%-20s %-30s\n" "$DIR" "[Not Found]"
    fi

done

echo ""
echo "======================================================="
echo "           System Information Summary                  "
echo "======================================================="

echo "Kernel Version : $(uname -r)"
echo "OS Version     : $(sw_vers -productName) $(sw_vers -productVersion)"
echo "Architecture   : $(uname -m)"

echo ""
echo "======================================================="
echo "Audit Notes:"
echo "• /tmp usually has open permissions (normal behavior)"
echo "• /usr/bin contains essential system binaries"
echo "• /etc stores configuration files"
echo "======================================================="