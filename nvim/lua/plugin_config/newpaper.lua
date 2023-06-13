vim.o.termguicolors = true

require("newpaper").setup({
  style = "light",
  lualine_style = "light",
  editor_better_view = true,
  contrast_telescope = true,
})

vim.cmd [[colorscheme newpaper]]

