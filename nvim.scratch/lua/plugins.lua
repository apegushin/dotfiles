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
  use "apegushin/mellifluous.nvim"
  use "apegushin/edge"
  use "apegushin/vim-hybrid-material"
  use "loliee/vim-patatetoy"
  use "luckydev/150colors"
  use "flazz/vim-colorschemes"

  use "nvim-tree/nvim-tree.lua"
  use "nvim-tree/nvim-web-devicons"
  use "nvim-lualine/lualine.nvim"

  use "nvim-lua/popup.nvim"
  use "nvim-treesitter/nvim-treesitter"
  use {
    "nvim-lua/telescope.nvim",
    tag = "0.1.0",
    requires = { { "nvim-lua/plenary.nvim" }}
  }

  use "BurntSushi/ripgrep" -- required by telescope for live_grep

  use "tpope/vim-fugitive"
  use "lewis6991/gitsigns.nvim"

  use "christoomey/vim-tmux-navigator"
  use "tpope/vim-commentary"

  -- Rust tooling
  use "mfussenegger/nvim-dap"
  use "rcarriga/nvim-dap-ui"
  use "simrat39/rust-tools.nvim"

  use {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
    "neovim/nvim-lspconfig",
  }

  use "hrsh7th/nvim-cmp"
  use "hrsh7th/cmp-nvim-lsp"
  use "L3MON4D3/LuaSnip"
  use "saadparwaiz1/cmp_luasnip"
  use "rafamadriz/friendly-snippets"

  -- Automatically set up your configuration after cloning packer.nvim
  -- Put this at the end after all plugins
  if PACKER_BOOTSTRAP then
    require("packer").sync()
  end
end)
