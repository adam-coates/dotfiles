-- Clips from the browser. Obsidian Web Clipper hands each clip to an obsidian://
-- link, which ~/scripts/notes-tools/notes-clip handles: it writes the note into
-- the vault, then asks each running Neovim to show it, here.

local M = {}

-- Is this Neovim working in the vault: started there, or with a note open?
local function in_vault(vault)
	if vault.rel(vim.fn.getcwd() .. "/x") then
		return true
	end
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.bo[buf].buflisted and vault.is_note(vim.api.nvim_buf_get_name(buf)) then
			return true
		end
	end
	return false
end

--- Show a note that just arrived. Returns what happened, for notes-clip:
--- "opened", "busy" (you're typing, in a picker or at a prompt; it's only
--- indexed) or "elsewhere" (this Neovim isn't working in that vault).
function M.show(path)
	local vault = require("notes.vault")
	path = vim.fs.normalize(path)
	if not vault.is_note(path) or not in_vault(vault) then
		return "elsewhere"
	end
	require("notes.index").update(path)
	vim.api.nvim_exec_autocmds("User", { pattern = "NotesChanged", data = {} })
	if vim.api.nvim_get_mode().mode ~= "n" or vim.api.nvim_win_get_config(0).relative ~= "" then
		return "busy"
	end
	vault.open(path)
	return "opened"
end

return M
