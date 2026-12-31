vim.pack.add({
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/folke/tokyonight.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/neovim/nvim-lspconfig"
})

-- Oil
require("oil").setup({
	delete_to_trash = true,
	skip_confirm_for_simple_edits = true,
	keymaps = { ["<C-s>"] = false },
})
vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })

require("nvim-treesitter").install({
	"rust",
	"python",
	"typescript",
	"javascript",
	"tsx",
	"c",
	"bash",
	"html",
	"lua",
	"toml",
	"yaml",
})
vim.api.nvim_create_autocmd("FileType", {
	callback = function()
		pcall(vim.treesitter.start)
	end,
})

-- Tokyonight
require("tokyonight").setup({
	style = "night",
	transparent = true,
	styles = { floats = "transparent" },
})
vim.cmd.colorscheme("tokyonight")
-- Telescope
local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader><leader>", builtin.find_files, { desc = "Search buffers" })
vim.keymap.set("n", "<leader>,", builtin.buffers, { desc = "[S]earch [F]iles" })
vim.keymap.set("n", "<leader>/", builtin.live_grep, { desc = "[S]earch with [G]rep" })
vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "[S]earch [H]elp" })
