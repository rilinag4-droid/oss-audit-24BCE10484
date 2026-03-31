#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author    : Rili Nag
# Reg No    : 24BCE10484
# ============================================================

echo "======================================================="
echo "       Open Source Manifesto Generator                 "
echo "======================================================="
echo ""
echo "Answer three questions to generate your personal"
echo "open-source philosophy statement."
echo ""

read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)
OUTPUT="manifesto_${AUTHOR}.txt"

echo "=======================================================" > "$OUTPUT"
echo "         MY OPEN SOURCE MANIFESTO                      " >> "$OUTPUT"
echo "=======================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "Author : $AUTHOR" >> "$OUTPUT"
echo "Date   : $DATE" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "-------------------------------------------------------" >> "$OUTPUT"

echo "" >> "$OUTPUT"
echo "Every day, I rely on $TOOL — a piece of software built" >> "$OUTPUT"
echo "not for profit, but for the shared good of anyone who" >> "$OUTPUT"
echo "needs it. To me, freedom means $FREEDOM. That single word" >> "$OUTPUT"
echo "captures what the open-source movement is really about:" >> "$OUTPUT"
echo "the freedom to learn, modify, and share knowledge freely." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Git — the software at the heart of this audit — was" >> "$OUTPUT"
echo "created by Linus Torvalds to enable open collaboration." >> "$OUTPUT"
echo "It shows how powerful community-driven development can be." >> "$OUTPUT"
echo "I carry that belief forward. Given the chance, I would" >> "$OUTPUT"
echo "build $BUILD and share it openly so others can learn," >> "$OUTPUT"
echo "improve it, and build something greater." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "Open source is not just a licensing model." >> "$OUTPUT"
echo "It is about freedom, collaboration, and progress." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "-------------------------------------------------------" >> "$OUTPUT"
echo "Signed: $AUTHOR | $DATE" >> "$OUTPUT"
echo "=======================================================" >> "$OUTPUT"

echo ""
echo "-------------------------------------------------------"
echo "Manifesto saved to: $OUTPUT"
echo "-------------------------------------------------------"
echo ""

cat "$OUTPUT"