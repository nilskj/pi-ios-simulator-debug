#!/bin/bash
# Tap at screen coordinates using idb
# Usage: tap.sh X Y [duration]

set -e

X=${1:?Usage: tap.sh X Y [duration]}
Y=${2:?Usage: tap.sh X Y [duration]}
DURATION=${3:-0.1}

idb ui tap "$X" "$Y" --duration "$DURATION"
