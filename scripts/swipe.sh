#!/bin/bash
# Swipe gesture using idb
# Usage: swipe.sh X1 Y1 X2 Y2 [duration]

set -e

X1=${1:?Usage: swipe.sh X1 Y1 X2 Y2 [duration]}
Y1=${2:?Usage: swipe.sh X1 Y1 X2 Y2 [duration]}
X2=${3:?Usage: swipe.sh X1 Y1 X2 Y2 [duration]}
Y2=${4:?Usage: swipe.sh X1 Y1 X2 Y2 [duration]}
DURATION=${5:-0.5}

idb ui swipe "$X1" "$Y1" "$X2" "$Y2" --duration "$DURATION"
