#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Nizam | Course: Open Source Software
# Purpose: Checks if a package is installed, shows its details,
#          and prints a philosophy note using a case statement

# --- Define the package to inspect ---
PACKAGE="git"

echo "========================================"
echo "   FOSS Package Inspector"
echo "========================================"
echo ""

# --- Check if package is installed using dpkg ---
if dpkg -l $PACKAGE &>/dev/null; then
    echo "  [+] $PACKAGE is INSTALLED on this system."
    echo ""
    echo "  --- Package Details ---"
    # Extract version and description using dpkg and grep
    VERSION=$(dpkg -l $PACKAGE | grep "^ii" | awk '{print $3}')
    DESCRIPTION=$(dpkg -l $PACKAGE | grep "^ii" | awk '{for(i=5;i<=NF;i++) printf $i" "; print ""}')
    echo "  Version     : $VERSION"
    echo "  Description : $DESCRIPTION"
    echo "  License     : GPL v2 (GNU General Public License version 2)"
else
    echo "  [-] $PACKAGE is NOT installed on this system."
    echo "  To install it, run: apt install $PACKAGE"
fi

echo ""
echo "========================================"
echo "   Open Source Philosophy Notes"
echo "========================================"
echo ""

# --- Case statement: print philosophy note based on package name ---
case $PACKAGE in
    git)
        echo "  Git: Built by Linus Torvalds in just 10 days when proprietary"
        echo "  version control failed him. A tool born from frustration with"
        echo "  closed systems — now the backbone of all modern software development."
        ;;
    apache2)
        echo "  Apache: The web server that built the open internet."
        echo "  Powers millions of websites and proved open source could"
        echo "  outperform expensive proprietary alternatives."
        ;;
    python3)
        echo "  Python: A language shaped entirely by community consensus."
        echo "  Free, readable, and powerful — used everywhere from schools"
        echo "  to NASA."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted to stream video."
        echo "  Plays literally anything — because no proprietary format can"
        echo "  lock out an open source player."
        ;;
    firefox)
        echo "  Firefox: A nonprofit browser fighting for an open web."
        echo "  Born as a rebellion against Internet Explorer's monopoly."
        ;;
    *)
        echo "  $PACKAGE: An open source tool contributing to the free software ecosystem."
        ;;
esac

echo ""
echo "========================================"
