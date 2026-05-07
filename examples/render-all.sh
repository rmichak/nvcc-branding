#!/usr/bin/env bash
# Render every example HTML in this directory to a sibling PDF using
# headless Chrome. Works on macOS out of the box. On Linux, swap CHROME
# for the matching binary (google-chrome, chromium, etc.).

set -euo pipefail

cd "$(dirname "$0")"

CHROME=""
if [[ "$OSTYPE" == "darwin"* ]]; then
    CHROME="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
elif command -v google-chrome >/dev/null 2>&1; then
    CHROME="$(command -v google-chrome)"
elif command -v chromium >/dev/null 2>&1; then
    CHROME="$(command -v chromium)"
else
    echo "Could not find a Chrome/Chromium binary on this system." >&2
    echo "Install Chrome, or edit this script to point CHROME at your binary." >&2
    exit 1
fi

for html in *.html; do
    pdf="${html%.html}.pdf"
    echo "Rendering ${html} -> ${pdf}"
    "$CHROME" \
        --headless=new \
        --disable-gpu \
        --no-pdf-header-footer \
        --print-to-pdf="${pdf}" \
        "file://$(pwd)/${html}" 2>/dev/null
done

echo
echo "Done. Open the .pdf files in this folder to see the rendered samples."
