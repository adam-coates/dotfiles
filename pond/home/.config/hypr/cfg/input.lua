-- Keyboard, mouse and touchpad. Settings → System writes these values; you
-- can also edit them by hand (then run `hyprctl reload`).
-- Sensitivity runs from -1 (slowest) to 1 (fastest).
require("pond.lib").input({
    kb_layout = "us",
    kb_variant = "",
    kb_options = "",
    numlock = true,
    workspace_back_and_forth = true,
    mouse_accel_profile = "flat",
    mouse_sensitivity = 0.61,
    mouse_scroll_factor = 1,
    mouse_natural_scroll = false,
    touchpad_accel_profile = "adaptive",
    touchpad_sensitivity = 0.0,
    touchpad_scroll_factor = 1,
    touchpad_natural_scroll = true,
    touchpad_tap_to_click = true,
    mouse_workspace_scroll = true,
})
