#!/bin/sh
set -eu

cd /app

typst compile \
  --font-path fonts \
  cv/main.typ \
  cv.pdf

if gh release view latest >/dev/null 2>&1; then
  gh release upload latest cv.pdf --clobber
else
  gh release create latest cv.pdf \
    --title "Latest CV" \
    --notes "Automatically generated CV" \
    --latest
fi
