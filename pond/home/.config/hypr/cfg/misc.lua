-- Personal settings. Pond's default environment is in pond/defaults.lua;
-- anything set here wins, e.g.:
-- hl.env("QT_QPA_PLATFORM", "wayland")

-- Other layouts: "master", "scrolling" (niri-like columns) or "monocle".
-- hl.config({ general = { layout = "scrolling" } })

-- DeckCraft picks X11 (blurry at a fractional scale) unless told otherwise.
-- WordCraft has its own setting (displayServer = "wayland" in its
-- config.toml); GridCraft is native Wayland already.
hl.env("DECKCRAFT_WAYLAND", "1")
