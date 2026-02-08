#!/bin/bash
# Press hardware button using idb
# Usage: button.sh [BUTTON]
#
# Available buttons:
#   APPLE_PAY, HOME, LOCK, SIDE_BUTTON, SIRI

set -e

BUTTON=${1:?Usage: button.sh [HOME|LOCK|SIRI|SIDE_BUTTON|APPLE_PAY]}

idb ui button "$BUTTON"

echo "Pressed button: $BUTTON"
