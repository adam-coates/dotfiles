#!/usr/bin/env bash
# Puts this PC's Pond settings (./home, the paths in ./files) in place on a
# pond-hyprland install. Copies rather than links: Pond's Settings and
# Superwhisper rewrite these files, which would replace a link. A file it
# replaces is kept in $BACKUP_DIR. Safe to run again.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
# install.sh passes its own BACKUP_DIR, and reports it itself.
own_backup=${BACKUP_DIR:+no}
backup=${BACKUP_DIR:-$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)}
sw=$HOME/.local/bin/superwhisper

while IFS= read -r rel; do
  [[ -z $rel || $rel == \#* ]] && continue
  src=$here/home/$rel dst=$HOME/$rel
  [[ -f $src ]] || continue
  if [[ -e $dst || -L $dst ]]; then
    [[ ! -L $dst ]] && cmp -s "$src" "$dst" && continue
    mkdir -p "$backup/$(dirname "$rel")"
    cp -P "$dst" "$backup/$rel"
    rm -f "$dst"
  fi
  mkdir -p "$(dirname "$dst")"
  cp "$src" "$dst"
  echo "  ~/$rel"
done < "$here/files"

# The theme everywhere it reaches (kitty, GTK, the launcher, Chrome), not
# only in theme.json.
theme=$(sed -n 's/.*"theme": *"\([^"]*\)".*/\1/p' "$HOME/.config/pond-interface/theme.json" 2>/dev/null)
control=/usr/share/pond-interface/shell/settings/appearance/control.py
if [[ -n $theme && -f $control ]]; then
  python3 "$control" theme "$theme" >/dev/null && echo "Applied the $theme theme"
fi

if [[ -x $sw ]]; then
  # Its shortcut block in bindings.lua, which the copy above leaves out.
  "$sw" shortcuts apply >/dev/null && echo "Superwhisper's shortcuts are back in bindings.lua"
  if [[ -f $HOME/.config/superwhisper/vocabulary.csv ]]; then
    "$sw" vocab import "$HOME/.config/superwhisper/vocabulary.csv" >/dev/null &&
      echo "Imported Superwhisper's vocabulary"
  fi
else
  echo "Superwhisper isn't installed yet (Pond installs it at the first login):"
  echo "run $here/apply.sh again once it is, for its shortcuts and vocabulary."
fi

fc-list | grep -q 'TX02 Nerd Font' ||
  echo "TX02 Nerd Font isn't installed: kitty falls back to another monospace font until it is."

if [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
  hyprctl reload >/dev/null && echo "Reloaded Hyprland"
fi
[[ -z $own_backup && -d $backup ]] && echo "Replaced files were backed up to $backup"
echo "Log out and back in for the bar, its plugins and the environment."
