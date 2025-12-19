#!/bin/bash

echo "What are you converting?"
echo "1) CD images"
echo "2) DVD images"
read -rp "Enter 1 or 2: " choice

case "$choice" in
1)
  echo "Converting CD images (CUE → CHD)..."
  find . -type f -iname '*.cue' | while read -r cue; do
    base="$(basename "${cue%.*}")"
    chd="./${base}.chd"
    if [ -f "$chd" ]; then
      echo "Skipping (already exists): $chd"
      continue
    fi
    echo "Converting: $cue -> $chd"
    chdman createcd -i "$cue" -o "$chd"
  done
  ;;

2)
  echo "Converting DVD images (ISO → CHD)..."
  find . -type f -iname '*.iso' | while read -r iso; do
    base="$(basename "${iso%.*}")"
    chd="./${base}.chd"
    if [ -f "$chd" ]; then
      echo "Skipping (already exists): $chd"
      continue
    fi
    echo "Converting: $iso -> $chd"
    chdman createdvd -hs 2048 -i "$iso" -o "$chd"
  done
  ;;

*)
  echo "Invalid choice. Please run the script again and enter 1 or 2."
  ;;
esac
