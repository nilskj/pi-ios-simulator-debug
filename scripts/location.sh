#!/bin/bash
# Set GPS location using idb
# Usage: location.sh LAT LNG

set -e

LAT=${1:?Usage: location.sh LAT LNG}
LNG=${2:?Usage: location.sh LAT LNG}

idb set-location "$LAT" "$LNG"

echo "Location set to: $LAT, $LNG"
