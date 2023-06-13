require("options")
require("keymaps")

if vim.g.vscode then
	-- VSCode settings and extensions
else
	-- ordinary neovim

	require("plugins")
	require("plugin_config")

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

end
