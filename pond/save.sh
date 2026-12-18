#!/usr/bin/env bash
# Copies this PC's Pond settings (the paths in ./files) into ./home, for
# apply.sh to put in place on a new install. Run it after changing something
# in Pond's Settings, then commit.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)

while IFS= read -r rel; do
  [[ -z $rel || $rel == \#* ]] && continue
  src=$HOME/$rel dst=$here/home/$rel
  [[ -f $src ]] || { echo "  missing ~/$rel (left as it was)"; continue; }
  mkdir -p "$(dirname "$dst")"
  if [[ $rel == .config/hypr/bindings.lua ]]; then
    # Without the block Superwhisper adds (it adds it again on its own), and
    # without runs of blank lines.
    sed '/^-- Superwhisper managed shortcuts BEGIN/,/^-- Superwhisper managed shortcuts END/d' "$src" |
      cat -s > "$dst.new"
    mv "$dst.new" "$dst"
  else
    cp "$src" "$dst"
  fi
done < "$here/files"
git -C "$here" status --short -- home
