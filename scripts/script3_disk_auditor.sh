#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Nizam | Course: Open Source Software
# Purpose: Loops through key system directories and reports
#          their size, owner, and permissions

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "========================================"
echo "   Disk and Permission Auditor"
echo "========================================"
echo ""

# --- For loop: iterate through each directory ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Get permissions, owner, and group using ls
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        # Get directory size using du
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        echo "  Directory : $DIR"
        echo "  Size      : $SIZE"
        echo "  Permissions: $PERMS"
        echo "  Owner     : $OWNER / $GROUP"
        echo "  ----------------------------------------"
    else
        echo "  $DIR does not exist on this system."
        echo "  ----------------------------------------"
    fi
done

echo ""
echo "========================================"
echo "   Git Config Directory Check"
echo "========================================"
echo ""

# --- Check if Git's config directory exists ---
GIT_CONFIG_DIR="/etc/git-core"

if [ -d "$GIT_CONFIG_DIR" ]; then
    echo "  [+] Git config directory found: $GIT_CONFIG_DIR"
    PERMS=$(ls -ld "$GIT_CONFIG_DIR" | awk '{print $1}')
    OWNER=$(ls -ld "$GIT_CONFIG_DIR" | awk '{print $3}')
    echo "  Permissions : $PERMS"
    echo "  Owner       : $OWNER"
else
    # Git stores its core files in /usr/lib/git-core on Ubuntu
    GIT_CORE="/usr/lib/git-core"
    if [ -d "$GIT_CORE" ]; then
        echo "  [+] Git core directory found: $GIT_CORE"
        PERMS=$(ls -ld "$GIT_CORE" | awk '{print $1}')
        OWNER=$(ls -ld "$GIT_CORE" | awk '{print $3}')
        SIZE=$(du -sh "$GIT_CORE" 2>/dev/null | cut -f1)
        echo "  Permissions : $PERMS"
        echo "  Owner       : $OWNER"
        echo "  Size        : $SIZE"
    else
        echo "  [-] Git config directory not found."
    fi
fi

echo ""
echo "========================================"
