#!/bin/bash
# Prints cv.html to Walid_Khalladi_CV.pdf. Needs Google Chrome and an internet connection for the fonts.
set -e
cd "$(dirname "$0")"
chrome="${CHROME:-/Applications/Google Chrome.app/Contents/MacOS/Google Chrome}"
profile="$(mktemp -d)"; trap 'rm -rf "$profile"' EXIT
"$chrome" --headless=new --user-data-dir="$profile" --no-first-run --no-pdf-header-footer --virtual-time-budget=10000 \
  --print-to-pdf="$PWD/Walid_Khalladi_CV.pdf" "file://$PWD/cv.html" 2>/dev/null
if grep -q '<mark>' cv.html; then echo "Not ready: cv.html still has open places (<mark>)."; fi
