require("drew.remap")
require("drew.set")

vim.api.nvim_create_user_command("DiagnosticsToggleVirtualText", function()
	local current_value = vim.diagnostic.config().virtual_text
	if current_value then
		vim.diagnostic.config({ virtual_text = false })
	else
		vim.diagnostic.config({ virtual_text = true })
	end
end, {})

vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	group = vim.api.nvim_create_augroup("drew-highlight-yank", { clear = true }),
	callback = function()
        vim.hl.hl_op()
	end,
})

-- Plugins
require("drew.plugins.colorshceme")
require("drew.plugins.dispatch")
require("drew.plugins.mini")
require("drew.plugins.fugitive")
require("drew.plugins.telescope")
require("drew.plugins.treesitter")
require("drew.plugins.lsp")
require("drew.plugins.projectionist")

local default_ctrl_l = vim.fn.maparg("<C-l>", "n")
vim.pack.add({ "https://github.com/christoomey/vim-tmux-navigator" }, { load = true })

local multicursor_ns = vim.api.nvim_create_namespace("nvim.multicursor")
vim.keymap.set("n", "<C-l>", function()
    if #vim.api.nvim_buf_get_extmarks(0, multicursor_ns, 0, -1, { limit = 1 }) > 0 then
        return default_ctrl_l
    end
    return "<Cmd>TmuxNavigateRight<CR>"
end, { expr = true, silent = true, desc = "Clear multicursors or navigate right" })

vim.pack.add({
	"https://github.com/folke/which-key.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
})

vim.cmd("packadd nvim.undotree")
vim.keymap.set("n", "<leader>u", "<CMD>Undotree<CR>", {})
