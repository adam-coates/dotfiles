# Dotfiles

Managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Usage

From `~/dotfiles`:

```bash
# Stow a package (creates symlinks in ~)
stow <package>

# Stow all packages
stow */

# Remove a package's symlinks
stow -D <package>
```

## On pond-hyprland

`./install.sh` notices Pond (`/usr/share/pond-interface`) and stows only
nvim, vicinae, superwhisper, scripts, herdr and zathura: Pond brings its own
bash, kitty, starship and Hyprland config. It then runs `pond/apply.sh`, which
copies this PC's Pond settings into place (the paths in `pond/files`, kept in
`pond/home`): shortcuts, monitor, mouse, bar, plugins, theme, font, Solaar,
default apps and so on. They're copied, not linked, because Pond's Settings and
Superwhisper rewrite them.

- After changing something in Pond's Settings: `pond/save.sh`, then commit.
- On a new install, Pond installs Superwhisper at the first login: run
  `pond/apply.sh` again once it has, for its shortcuts and vocabulary.
- Not in here: the TX02 Nerd Font (licensed; copy it to
  `~/.local/share/fonts/Berkeley_Mono_TX-02`), herdr (`curl -fsSL
  https://herdr.dev/install.sh | sh`), the AppImages in `~/Applications`
  (DeckCraft and the rest), the university VPN (`system/univpn/setup.sh`), and
  accounts (Superwhisper, Nextcloud, Chrome, `gh auth login`).

## Packages

| Package | Target |
|---------|--------|
| bash | `~/.bashrc` |
| ghostty | `~/.config/ghostty` |
| hypr | `~/.config/hypr` |
| kitty | `~/.config/kitty` |
| lazygit | `~/.config/lazygit` |
| nvim | `~/.config/nvim` |
| omarchy | `~/.config/omarchy` |
| solaar | `~/.config/solaar` |
| starship | `~/.config/starship.toml` |
| superwhisper | `~/.config/superwhisper/vocabulary.csv` (load with `superwhisper vocab import ~/.config/superwhisper/vocabulary.csv`) |
| vicinae | `~/.config/vicinae/user.json`: launcher settings (scripts folder, browse apps). vicinae and Pond rewrite `settings.json` (the theme), so it isn't stowed: add `"imports": ["user.json"]` to it once |
| tmux | `~/.config/tmux` |
| vale | `~/.config/vale` |
| wordcraft | `~/.config/wordcraft/Templates` |
| yazi | `~/.config/yazi` |
| zathura | `~/.config/zathura` |
| zsh | `~/.zshrc` |
| scripts | `~/scripts` |

## Adding a new package

```bash
mkdir -p <name>/.config/<name>
# copy/move config files into it
stow <name>
```

## System setup (not stowed)

`system/` holds setup that needs root, so `install.sh` skips it. Run these by hand.

- **Uni Graz VPN** (`~/scripts/univpn2.sh`, Linux only):
  ```bash
  system/univpn/setup.sh first.last@uni-graz.at
  ~/scripts/openconnect-sso-compat --authenticate shell   # once, saves password/TOTP to the keyring
  ```
  Installs openconnect and openconnect-sso, the root helpers `vpn-connect-oc` and
  `vpn-disconnect-oc` in `/usr/local/bin`, a sudoers rule allowing only those two
  without a password, and `~/.config/openconnect-sso/config.toml` from the template.

## Notes

- Scripts live in `~/scripts` (managed via stow, not under `.config`)
- Nvim writing setup uses native spell checking, Vale, and Ltex-ls for grammar
