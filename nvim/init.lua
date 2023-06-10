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
	vim.o.syntax = "on"
	vim.o.errorbells = false
	vim.o.mouse = "a"
	vim.o.swapfile = false

	vim.o.showmatch = true
	vim.o.splitright = true
	vim.o.splitbelow = true
	vim.o.ignorecase = true
	vim.o.smartcase = true
	vim.o.incsearch = true

	vim.o.tabstop = 2
	vim.o.softtabstop = 2
	vim.o.shiftwidth = 2
	vim.o.expandtab = true

	vim.bo.autoindent = true
	vim.bo.smartindent = true

	local key_mapper = function(mode, key, result)
	  vim.api.nvim_set_keymap(
	    mode,
	    key,
	    result,
	    {noremap = true, silent = true}
	  )
	end

  key_mapper("i", "jj", "<ESC>")

	require("plugins")

	require("nvim-treesitter.configs").setup({
		highlight = {
			enable = true,
		}
	})

	key_mapper("n", "<C-p>", ":lua require'telescope.builtin'.find_files()<CR>")
	key_mapper("n", "<leader>fs", ":lua require'telescope.builtin'.live_grep()<CR>")
	key_mapper("n", "<leader>fh", ":lua require'telescope.builtin'.help_tags()<CR>")
	key_mapper("n", "<leader>b", ":lua require'telescope.builtin'.buffers()<CR>")

  require("mason").setup()
  require("mason-lspconfig").setup({
    ensure_installed = { "lua_ls", "gopls", "rust_analyzer", "clangd" }
  })

  require("lspconfig")

  local on_attach = function(_, _)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { noremap = true, silent = true } )
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { noremap = true, silent = true })
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { noremap = true, silent = true })
    vim.keymap.set("n", "gr", require("telescope.builtin").lsp_references, { noremap = true, silent = true })
    vim.keymap.set("n", "K", vim.lsp.buf.hover, { noremap = true, silent = true })
  end

  require("lspconfig").lua_ls.setup{
    on_attach = on_attach,
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
      },
    },
  }

  require("lspconfig").gopls.setup{
    on_attach = on_attach
  }


	require("newpaper").setup({
		style = "light",
		lualine_style = "light",
		editor_better_view = true,
		contrast_telescope = true,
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
