vim.o.clipboard = 'unnamedplus'

if vim.g.vscode then
	-- VSCode settings and extensions
else
	-- ordinary neovim
	-- Set <space> as the leader key
	-- See `:help mapleader`
	--  NOTE: Must happen before plugins are required (otherwise wrong leader will be used)
	vim.g.mapleader = " "
	vim.g.maplocalleader = " "

	vim.o.relativenumber = true
	vim.o.mouse = "a"
	vim.o.swapfile = false

	vim.o.showmatch = true
	vim.o.splitright = true
	vim.o.splitbelow = true
	vim.o.ignorecase = true
	vim.o.smartcase = true

	vim.api.nvim_set_keymap("i", "jj", "<ESC>", { noremap = true })

	require("plugins")

	require("newpaper").setup({
		style = "light",
		lualine_style = "light",
		editor_better_view = true,
		contrast_telescope = true
	})
	require("lualine").setup({
		options = {
			theme = "onelight"
		},
		-- example config of sections
		sections = {
		lualine_b = {
		    {
			"diff",
			diff_color = {
			-- specific colors from theme with bg color of section
			    added    = "GitSignsAdd",
			    modified = "GitSignsChange",
			    removed  = "GitSignsDelete",
			},
			symbols = {
			    added    = " ",
			    modified = " ",
			    removed  = " ",
			},
		    },
		},
		lualine_x = {
		    {
			"diagnostics",
			sources = { "nvim_diagnostic" },
			sections = { "error", "warn", "info", "hint" },
			diagnostics_color = {
			-- specific colors from theme with bg color of section
			    error = "LualineDiagnosticError",
			    warn  = "LualineDiagnosticWarn",
			    info  = "LualineDiagnosticInfo",
			    hint  = "LualineDiagnosticHint",
			},
			symbols = {
			    error = " ",
			    warn  = " ",
			    info  = " ",
			    hint  = " ",
			},
		    },
		},
	    }
	})
end
