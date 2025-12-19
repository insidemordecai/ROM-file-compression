#!/bin/bash
# Run this from the root directory where your game folders are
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
