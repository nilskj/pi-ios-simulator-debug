#!/bin/bash
# Type text using idb
# Usage: type.sh "text to type"

set -e

TEXT=${1:?Usage: type.sh "text to type"}

idb ui text "$TEXT"
