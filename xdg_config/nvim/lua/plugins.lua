local fn = vim.fn

-- Automatically install packer
local install_path = fn.stdpath("data").."/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
  PACKER_BOOTSTRAP = fn.system({"git", "clone", "--depth", "1", "https://github.com/wbthomason/packer.nvim", install_path})
  print("Installing packer close and reopen Neovim...")
end

-- Autocommand that reloads neovim whenever you save the plugins.lua file
vim.cmd([[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins.lua source <afile> | PackerSync
  augroup end
]])

-- Use a protected call so we don't error out on first use
local status_ok, packer = pcall(require, "packer")
if not status_ok then
  return
end

-- Have packer use a popup window
packer.init({
    display = {
      open_fn = function()
        return require("packer.util").float({ border = "single" })
      end
    }
  }
)

-- Install your plugins here
return packer.startup(function(use)
  -- My plugins here
  use "wbthomason/packer.nvim" -- Have packer manage itself

  -- modus-operandi is my theme of choice
  use "apegushin/modus-themes.nvim"

  -- file explorer
  use "nvim-tree/nvim-tree.lua"

  -- set of text icons
  use "nvim-tree/nvim-web-devicons"

  -- status line and tab-bar
  use "nvim-lualine/lualine.nvim"
  use "romgrk/barbar.nvim"

  -- the claim is that fzf-lua is faster than telescope. test, confirm and choose one
  use "ibhagwan/fzf-lua"

  use "nvim-lua/popup.nvim"
  use "nvim-treesitter/nvim-treesitter"
  use {
    'nvim-telescope/telescope.nvim', tag = '0.1.8',
    requires = { {'nvim-lua/plenary.nvim'} }
  }

  -- required by telescope for live_grep
  use "BurntSushi/ripgrep"

  -- I used to use these in vim, see if they're still useful now. tmux - unlikely
  use "tpope/vim-fugitive"
  use "tpope/vim-commentary"
  use "lewis6991/gitsigns.nvim"
  use "christoomey/vim-tmux-navigator"

  -- which-key hit space and follow hints
  use "folke/which-key.nvim"

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if PACKER_BOOTSTRAP then
    require("packer").sync()
  end
end)
