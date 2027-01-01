#!/bin/bash
# Builds index.html listing every file in the repo with a link to it.
cd "$(dirname "$0")" || exit 1

out="index.html"

{
  echo '<!DOCTYPE html>'
  echo '<html lang="en"><head><meta charset="utf-8"><title>Files</title>'
  echo '<style>body{font-family:-apple-system,sans-serif;max-width:800px;margin:2em auto;padding:0 1em}</style>'
  echo '</head><body><h1>Files</h1><ul>'
  find . -type f \
    ! -path './.git/*' \
    ! -name "$out" \
    ! -name 'generate-index.sh' \
    ! -name '.DS_Store' \
    -print | sort | while IFS= read -r f; do
      p="${f#./}"
      url=$(printf '%s' "$p" | sed 's/ /%20/g')
      label=$(printf '%s' "$p" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')
      echo "<li><a href=\"$url\">$label</a></li>"
    done
  echo '</ul></body></html>'
} > "$out"

echo "Wrote $out"