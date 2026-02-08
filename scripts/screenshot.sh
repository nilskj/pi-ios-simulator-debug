#!/bin/bash
# Take screenshot using idb
# Usage: screenshot.sh [output_path]
#
# If no path provided, saves to /tmp/idb_screenshot.png and displays with imgcat

set -e

OUTPUT=${1:-/tmp/idb_screenshot_$(date +%s).png}

idb screenshot "$OUTPUT"

echo "Screenshot saved to: $OUTPUT"

# If imgcat is available and no explicit path was given, display it
if [[ -z "$1" ]] && command -v imgcat &> /dev/null; then
  imgcat "$OUTPUT"
fi
