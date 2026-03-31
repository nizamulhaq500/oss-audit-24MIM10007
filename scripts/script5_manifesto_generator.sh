#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Nizam | Course: Open Source Software
# Purpose: Asks the user 3 questions interactively and generates
#          a personalised open source philosophy statement saved to a file

# --- Alias concept demonstrated via comment ---
# In a real shell session you could run: alias gen='bash script5_manifesto_generator.sh'
# This would let you type 'gen' instead of the full command — that is what aliases do.

echo "========================================"
echo "   Open Source Manifesto Generator"
echo "========================================"
echo ""
echo "  Answer three questions to generate your personal manifesto."
echo ""

# --- Read user input interactively ---
read -p "  1. Name one open-source tool you use every day: " TOOL
read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "  3. Name one thing you would build and share freely: " BUILD

# --- Get current date and generate output filename ---
DATE=$(date '+%d %B %Y')
OUTPUT="manifesto_$(whoami).txt"

echo ""
echo "  Generating your manifesto..."
echo ""

# --- Compose the manifesto paragraph and write to file ---
# Using >> to append each line to the output file
echo "========================================" > $OUTPUT
echo "   MY OPEN SOURCE MANIFESTO" >> $OUTPUT
echo "   Generated on: $DATE" >> $OUTPUT
echo "========================================" >> $OUTPUT
echo "" >> $OUTPUT
echo "Every day, I rely on $TOOL — a tool built not for profit," >> $OUTPUT
echo "but for people. It was created openly, shared freely, and" >> $OUTPUT
echo "improved by strangers who never met but shared a common belief:" >> $OUTPUT
echo "that knowledge belongs to everyone." >> $OUTPUT
echo "" >> $OUTPUT
echo "To me, freedom means $FREEDOM. And in the world of software," >> $OUTPUT
echo "that freedom is not given — it is built, line by line, by" >> $OUTPUT
echo "communities who choose to work in the open rather than behind" >> $OUTPUT
echo "locked doors and proprietary walls." >> $OUTPUT
echo "" >> $OUTPUT
echo "I believe in that spirit. One day, I will build $BUILD" >> $OUTPUT
echo "and I will share it freely — because the tools I stand on" >> $OUTPUT
echo "were shared freely with me. That is not just a license." >> $OUTPUT
echo "That is a responsibility." >> $OUTPUT
echo "" >> $OUTPUT
echo "-- $USER, Open Source Software Course, VIT" >> $OUTPUT
echo "   $DATE" >> $OUTPUT
echo "========================================" >> $OUTPUT

# --- Confirm save and display the manifesto ---
echo "  Manifesto saved to: $OUTPUT"
echo ""
cat $OUTPUT
echo ""
echo "========================================"
