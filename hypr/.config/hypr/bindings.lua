-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- close window
hl.unbind("SUPER + W")
o.bind("SUPER + Q", "Close window", hl.dsp.window.close())

-- browser
hl.unbind("SUPER + SHIFT + B")
o.bind("SUPER + B", "Browser", { omarchy = "browser" })

-- file browser
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + E", "File manager", { omarchy = "nautilus" })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager (cwd)", { omarchy = "nautilus-cwd" })

--stylinator
o.bind("SUPER + I", "Stylinator", "omarchy-shell shell toggle adam.stylinator '{}'")
-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Dictation keys from before Alt + Space and Right Alt became the defaults.
-- Remove these lines to give the keys back to applications.
if o.dictation_installed and o.dictation_installed() then
  o.rebind("SUPER + CTRL + X", "Toggle dictation", "omarchy-dictation toggle")
  o.bind_hold("F9", "Start dictation (push-to-talk)", "omarchy-dictation start", "Stop dictation (push-to-talk)", "omarchy-dictation stop")
end

-- Keyboard backlight on/off (the MacBook Air has no backlight keys).
-- Off saves the current level; on restores it, falling back to 50%.
-- On this keyboard F6 sends XF86KbdBrightnessUp unless Fn is held, so bind both.
local kbd_backlight_toggle =
  "if [ \"$(brightnessctl -d kbd_backlight get)\" -gt 0 ]; then brightnessctl -q -d kbd_backlight -s set 0; " ..
  "else brightnessctl -q -d kbd_backlight -r; [ \"$(brightnessctl -d kbd_backlight get)\" -gt 0 ] || brightnessctl -q -d kbd_backlight set 50%; fi"
o.bind("SUPER + F6", "Toggle keyboard backlight", kbd_backlight_toggle, { locked = true })
o.bind("SUPER + XF86KbdBrightnessUp", "Toggle keyboard backlight", kbd_backlight_toggle, { locked = true })
