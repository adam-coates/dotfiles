#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# Stow merges into existing directories: files already in ~ (e.g. Omarchy's
# default hooks, themes and plugins) stay where they are, and our files are
# linked in alongside them. A target is replaced only when one of our files
# lives at the same path, and the original is moved to $BACKUP_DIR first.
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

backup_target() {
  local rel="$1"
  local src="$HOME/$rel"
  [[ -e "$src" || -L "$src" ]] || return 0
  mkdir -p "$BACKUP_DIR/$(dirname "$rel")"
  mv "$src" "$BACKUP_DIR/$rel"
  echo "  backed up conflicting ~/$rel"
}

# Remove non-stow files from directories where a stray file would be loaded
# alongside our config (e.g. Omarchy's default nvim scaffold).
clean_dir() {
  local target="$HOME/$1"
  [[ -d "$target" && ! -L "$target" ]] || return 0
  local rel
  while IFS= read -r -d '' f; do
    rel="${f#"$HOME"/}"
    backup_target "$rel"
  done < <(find "$target" -not -type d -print0)
  find "$target" -type d -empty -delete 2>/dev/null || true
}

clean_dir ".config/nvim"
rm -rf "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/lazy/LazyVim"

# Stow refuses absolute symlinks inside a package, and one bad entry aborts the
# whole package. These are linked by hand below instead.
STOW_OPTS=(
  --ignore='\.aarch64\.json'
  --ignore='superwhisper-panel'
)

# Packages that only make sense on an Omarchy (Arch + Hyprland) machine. They
# are skipped elsewhere, e.g. on macOS.
OMARCHY_PKGS=(omarchy hypr)

is_omarchy() {
  [[ -d /usr/share/omarchy ]] || command -v omarchy >/dev/null 2>&1
}

# On pond-hyprland, Pond owns bash, kitty, starship and the Hyprland config:
# only these packages are stowed there, and pond/apply.sh copies in this PC's
# Pond settings (pond/files).
POND_PKGS=(nvim vicinae superwhisper scripts herdr zathura)

is_pond() {
  [[ -d /usr/share/pond-interface ]]
}

is_pond_pkg() {
  local p
  for p in "${POND_PKGS[@]}"; do
    [[ "$p" == "$1" ]] && return 0
  done
  return 1
}

is_omarchy_pkg() {
  local p
  for p in "${OMARCHY_PKGS[@]}"; do
    [[ "$p" == "$1" ]] && return 0
  done
  return 1
}

failed=()

for pkg in */; do
  pkg="${pkg%/}"
  # system/ holds root-level setup (e.g. system/univpn/setup.sh), not stow packages.
  [[ "$pkg" == system ]] && continue
  # pond/ is copied by pond/apply.sh, not stowed.
  [[ "$pkg" == pond ]] && continue
  if is_pond && ! is_pond_pkg "$pkg"; then
    echo "Skipped $pkg (Pond has its own)"
    continue
  fi
  if is_omarchy_pkg "$pkg" && ! is_omarchy; then
    echo "Skipped $pkg (not running Omarchy)"
    continue
  fi
  # On Pond, apps write into these folders (Superwhisper its preferences,
  # vicinae its settings, herdr its logs): link the files, not the folder,
  # or that would all land in this repo. nvim and scripts stay whole links.
  pkg_opts=()
  if is_pond && [[ "$pkg" != nvim && "$pkg" != scripts ]]; then
    pkg_opts=(--no-folding)
  fi
  dry_run=$(stow -n -t "$HOME" "${STOW_OPTS[@]}" "${pkg_opts[@]}" "$pkg" 2>&1 || true)
  # sed -E rather than grep -P so this also works with macOS's BSD tools.
  conflicts=$(echo "$dry_run" | sed -nE 's/.*(over existing target |not owned by stow: |neither a link nor a directory: )([^ ]+).*/\2/p' | sort -u)

  for target in $conflicts; do
    backup_target "$target"
  done

  if stow -t "$HOME" "${STOW_OPTS[@]}" "${pkg_opts[@]}" "$pkg"; then
    echo "Stowed $pkg"
  else
    echo "FAILED to stow $pkg" >&2
    failed+=("$pkg")
  fi
done

# Absolute symlinks that stow can't manage.
link_absolute() {
  local link="$1" dest="$2"
  [[ -e "$dest" ]] || return 0
  if [[ -e "$link" && ! -L "$link" ]]; then
    backup_target "${link#"$HOME"/}"
  fi
  mkdir -p "$(dirname "$link")"
  ln -sfn "$dest" "$link"
}

if is_omarchy; then
  link_absolute "$HOME/.config/omarchy/plugins/superwhisper-panel" \
    /opt/superwhisper/assets/omarchy-plugin/superwhisper-panel
fi

# On Apple Silicon (aarch64), the MacBook notch covers the center of the top
# bar. Replace the centered-clock layout with one that puts everything in the
# right section.
is_apple_silicon() {
  [[ "$(uname -m)" == "aarch64" ]] && grep -q apple /proc/device-tree/compatible 2>/dev/null
}

if is_omarchy && is_apple_silicon; then
  aarch_shell="omarchy/.config/omarchy/shell.aarch64.json"
  if [[ -f "$aarch_shell" ]]; then
    target="$HOME/.config/omarchy/shell.json"
    rm -f "$target"
    cp "$aarch_shell" "$target"
    echo "Applied aarch64 bar layout"
  fi
fi

# Per-device terminal settings (e.g. font size): kitty.conf includes
# device.conf if it exists. Only the MacBook gets one; the desktop uses the
# defaults in kitty.conf.
if is_apple_silicon; then
  ln -sfn devices/mac.conf "$HOME/.config/kitty/device.conf"
  echo "Linked kitty device config: mac"
else
  rm -f "$HOME/.config/kitty/device.conf"
fi

# Omarchy renders our themed templates (omarchy/.config/omarchy/themed/*.tpl,
# e.g. the markdown preview's theme) only when a theme is applied, so reapply
# the current one now that they're in place.
if command -v omarchy-theme-refresh >/dev/null 2>&1; then
  omarchy-theme-refresh
  echo "Refreshed Omarchy theme"
fi

# obsidian:// links, which Obsidian Web Clipper opens, save the clip into ~/notes.
if command -v xdg-mime >/dev/null 2>&1 && [[ -x "$HOME/scripts/notes-tools/notes-clip" ]]; then
  "$HOME/scripts/notes-tools/notes-clip" --install
fi

if is_pond; then
  echo "Pond settings:"
  BACKUP_DIR="$BACKUP_DIR" ./pond/apply.sh || failed+=(pond)
fi

[[ -d "$BACKUP_DIR" ]] && echo "Replaced files were backed up to $BACKUP_DIR"

if ((${#failed[@]})); then
  echo "Some packages failed to stow: ${failed[*]}" >&2
  exit 1
fi
