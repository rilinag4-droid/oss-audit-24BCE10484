#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author    : Rili Nag
# Reg No    : 24BCE10484
# ============================================================

PACKAGES=("git" "python3")

echo "======================================================="
echo "         FOSS Package Inspector Report                "
echo "======================================================="
echo ""

for PACKAGE in "${PACKAGES[@]}"; do

    echo "-------------------------------------------------------"
    echo "Package : $PACKAGE"

    # Check installation (macOS compatible)
    if command -v "$PACKAGE" &>/dev/null; then
        echo "Status  : INSTALLED"

        VERSION=$($PACKAGE --version 2>/dev/null | head -n 1)
        echo "Version : $VERSION"

    else
        echo "Status  : NOT INSTALLED"
        echo "Tip     : Install using Homebrew (brew install $PACKAGE)"
    fi

    # Notes
    case $PACKAGE in
        git)
            echo "Note    : Git — created by Linus Torvalds."
            echo "          Enables distributed version control and collaboration."
            ;;
        python3)
            echo "Note    : Python — open-source and community-driven."
            echo "          Widely used for development, AI, and automation."
            ;;
        *)
            echo "Note    : Open-source tool contributing to innovation."
            ;;
    esac

    echo ""
done

echo "======================================================="
echo "System Kernel : $(uname -r)"
echo "License       : GPL v2 — promotes freedom and openness."
echo "======================================================="