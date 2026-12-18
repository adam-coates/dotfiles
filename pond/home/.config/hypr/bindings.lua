-- Keybinds. Settings → System → Keybinds edits this file; you can also edit
-- it by hand (then run `hyprctl reload`). One bind per line:
--     bind(keys, label, action)   e.g. bind("Mod+Return", "Open Terminal", exec("kitty"))
-- A nil label keeps a bind out of the Settings list. A line commented out
-- with "-- " is a disabled shortcut. Keys use Mod, Ctrl, Shift and Alt.
local pond = require("pond.lib")
local bind, exec, shell, dsp = pond.bind, pond.exec, pond.shell, hl.dsp

-- ─── Applications ───
bind("Mod+Return", "Open Terminal: Kitty", exec("kitty"))
bind("Mod+E", "File Manager: Nautilus", exec("nautilus"))

-- ─── Shell ───
bind("Mod+Space", "Open Launcher", exec("vicinae toggle"))
bind("Mod+V", "Open Clipboard History", exec("vicinae 'vicinae://launch/clipboard/history?toggle=true'"))
bind("Mod+K", "Switch Keyboard Language", exec("hyprctl switchxkblayout current next"))
bind("Mod+L", "Lock Screen", pond.lock())
bind("Mod+Comma", "Toggle Settings", shell("settings", "toggle"))

-- ─── Window Movement and Focus ───
bind("Mod+Left", nil, dsp.focus({ direction = "left" }))
bind("Mod+Right", nil, dsp.focus({ direction = "right" }))
bind("Mod+Up", nil, dsp.focus({ direction = "up" }))
bind("Mod+Down", nil, dsp.focus({ direction = "down" }))
bind("Mod+Ctrl+Left", nil, dsp.window.move({ direction = "left" }))
bind("Mod+Ctrl+Right", nil, dsp.window.move({ direction = "right" }))
bind("Mod+Ctrl+Up", nil, dsp.window.move({ direction = "up" }))
bind("Mod+Ctrl+Down", nil, dsp.window.move({ direction = "down" }))
bind("Mod+Shift+Left", nil, dsp.focus({ monitor = "l" }))
bind("Mod+Shift+Right", nil, dsp.focus({ monitor = "r" }))
bind("Mod+Shift+Up", nil, dsp.focus({ monitor = "u" }))
bind("Mod+Shift+Down", nil, dsp.focus({ monitor = "d" }))
bind("Mod+Shift+Ctrl+Left", nil, dsp.window.move({ monitor = "l" }))
bind("Mod+Shift+Ctrl+Right", nil, dsp.window.move({ monitor = "r" }))
bind("Mod+Shift+Ctrl+Up", nil, dsp.window.move({ monitor = "u" }))
bind("Mod+Shift+Ctrl+Down", nil, dsp.window.move({ monitor = "d" }))

-- ─── Workspace Switching ───
bind("Mod+mouse_down", nil, dsp.focus({ workspace = "m+1" }))
bind("Mod+mouse_up", nil, dsp.focus({ workspace = "m-1" }))
bind("Mod+Ctrl+mouse_down", nil, dsp.window.move({ workspace = "m+1" }))
bind("Mod+Ctrl+mouse_up", nil, dsp.window.move({ workspace = "m-1" }))
bind("Mod+Tab", "Previous Workspace", dsp.focus({ workspace = "previous" }))
bind("Mod+1", nil, dsp.focus({ workspace = 1 }))
bind("Mod+2", nil, dsp.focus({ workspace = 2 }))
bind("Mod+3", nil, dsp.focus({ workspace = 3 }))
bind("Mod+4", nil, dsp.focus({ workspace = 4 }))
bind("Mod+5", nil, dsp.focus({ workspace = 5 }))
bind("Mod+6", nil, dsp.focus({ workspace = 6 }))
bind("Mod+7", nil, dsp.focus({ workspace = 7 }))
bind("Mod+8", nil, dsp.focus({ workspace = 8 }))
bind("Mod+9", nil, dsp.focus({ workspace = 9 }))
bind("Mod+Shift+1", "Move Window to Workspace 1", dsp.window.move({ workspace = 1 }))
bind("Mod+Shift+2", "Move Window to Workspace 2", dsp.window.move({ workspace = 2 }))
bind("Mod+Shift+3", "Move Window to Workspace 3", dsp.window.move({ workspace = 3 }))
bind("Mod+Shift+4", "Move Window to Workspace 4", dsp.window.move({ workspace = 4 }))
bind("Mod+Shift+5", "Move Window to Workspace 5", dsp.window.move({ workspace = 5 }))
bind("Mod+Shift+6", "Move Window to Workspace 6", dsp.window.move({ workspace = 6 }))
bind("Mod+Shift+7", "Move Window to Workspace 7", dsp.window.move({ workspace = 7 }))
bind("Mod+Shift+8", "Move Window to Workspace 8", dsp.window.move({ workspace = 8 }))
bind("Mod+Shift+9", "Move Window to Workspace 9", dsp.window.move({ workspace = 9 }))

-- ─── Layout Controls ───
bind("Mod+Q", "Close Window", dsp.window.close())
bind("Mod+J", "Toggle Split Direction", dsp.layout("togglesplit"))
bind("Mod+Ctrl+F", "Maximize Window", dsp.window.fullscreen({ mode = "maximized" }))
bind("Mod+C", "Center Floating Window", dsp.window.center())
bind("Mod+Minus", "Shrink Window Width", dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })
bind("Mod+Equal", "Grow Window Width", dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
bind("Mod+Shift+Minus", "Shrink Window Height", dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
bind("Mod+Shift+Equal", "Grow Window Height", dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })

-- ─── Modes ───
bind("Mod+T", "Toggle Floating", dsp.window.float({ action = "toggle" }))
bind("Mod+F", "Toggle Fullscreen", dsp.window.fullscreen())
bind("Mod+W", "Toggle Tabbed Group", dsp.group.toggle())
bind("Mod+Shift+Tab", "Next Tab in Group", dsp.group.next())

-- ─── Scratchpad ───
bind("Mod+S", "Toggle Scratchpad", dsp.workspace.toggle_special("scratchpad"))
bind("Mod+Alt+S", "Move Window to Scratchpad", dsp.window.move({ workspace = "special:scratchpad" }))

-- ─── Screenshots ───
bind("Mod+Shift+S", "Screenshot", pond.screenshot())
bind("Mod+Shift+R", "Screen Recording: Start/Stop", pond.screenrecord())

-- ─── Exit / Power ───
bind("Ctrl+Alt+Delete", "Quit Hyprland", dsp.exit())
bind("Mod+Shift+P", "Turn Off Screens", pond.monitors_off)

-- ─── My Shortcuts ───
bind("Mod+B", "Open Browser", exec("google-chrome-stable"))

