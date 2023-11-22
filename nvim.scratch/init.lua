require("options")
require("keymaps")

if vim.g.vscode then
	-- VSCode settings and extensions
else
	-- ordinary neovim

	require("plugins")
	require("plugin_config")

end
