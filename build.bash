#!/bin/bash
set -e
set -o pipefail
set -u
set -x

DEVICE="fr165"
KEY="~/.Garmin/developer_key"

# Stop the simulator if running
killall simulator  # or killall connectiq

echo "Cleaning build artifacts..."
rm -rf bin/
rm -rf build/
find . -name "*.prg" -delete
find . -name "*.iq" -delete

echo "Cleaning simulator storage..."
rm -rf ~/.Garmin/ConnectIQ/Devices/${DEVICE}/APPS/*

# Example build commands
# Clean the build
monkeyc --clean

# Or if using Visual Studio Code with the Monkey C extension
# Use Command Palette (Ctrl+Shift+P) → "Monkey C: Clean Project"

# Then rebuild
monkeyc -o build/Watch01.prg -f monkey.jungle -y /home/bvpelt/Develop/garmin/developer_key