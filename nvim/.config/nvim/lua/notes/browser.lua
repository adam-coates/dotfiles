-- Open pages as an app window where possible, otherwise in the browser.
local M = {}

local browsers = {
	"google-chrome-stable",
	"google-chrome",
	"chromium",
	"chromium-browser",
	"brave-browser",
	"microsoft-edge",
}

function M.open(url)
	if vim.env.NOTES_NO_BROWSER then
		return
	end

	-- Omarchy's command, or pond-hyprland's: both take the default browser if
	-- it can open app windows.
	for _, launcher in ipairs({ "omarchy-launch-webapp", "pond-launch-webapp" }) do
		if vim.fn.executable(launcher) == 1 then
			vim.system({ launcher, url }, { detach = true })
			return
		end
	end

	for _, browser in ipairs(browsers) do
		local path = vim.fn.exepath(browser)
		if path ~= "" then
			vim.system({ path, "--app=" .. url }, { detach = true })
			return
		end
	end

	vim.ui.open(url)
end

return M
