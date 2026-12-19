#!/bin/sh
# Bump the asset version so browsers load fresh CSS, JS, photos and CV.
# Run this after editing src/css/tokens.css, src/js/site.js, the portraits or cv.pdf.
set -e
cd "$(dirname "$0")"
current=$(grep -o 'tokens\.css?v=[0-9]*' src/pages/index.html | head -1 | sed 's/.*v=//')
next=$((current + 1))
sed -i "s/\(tokens\.css\|site\.js\|portrait-[0-9]*\.[a-z]*\|cv\.pdf\)?v=[0-9]*/\1?v=$next/g" src/pages/*.html src/js/site.js
echo "assets bumped to v$next"
