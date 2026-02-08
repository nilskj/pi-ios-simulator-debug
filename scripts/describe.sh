#!/bin/bash
# Describe UI elements using idb
# Usage: describe.sh [all|X Y]
#
# describe.sh all        - Get entire accessibility tree
# describe.sh X Y        - Get element at coordinates

set -e

if [[ "$1" == "all" ]]; then
  idb ui describe-all --json | jq .
elif [[ -n "$1" && -n "$2" ]]; then
  idb ui describe-point "$1" "$2" --json | jq .
else
  echo "Usage: describe.sh [all|X Y]"
  echo ""
  echo "  describe.sh all        - Get entire accessibility tree"
  echo "  describe.sh 100 200    - Get element at coordinates"
  exit 1
fi
