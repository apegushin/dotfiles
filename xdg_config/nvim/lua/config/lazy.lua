-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit..." },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

-- Must be set before lazy loads so all plugin keymaps use the right leader
vim.g.mapleader      = " "
vim.g.maplocalleader = " "

require("lazy").setup({
    spec = {
        -- All plugin files under lua/plugins/ are imported automatically
        { import = "plugins" },

        -- Colorscheme (priority = 1000 ensures it loads before everything else)
        {
            "apegushin/modus-themes.nvim",
            priority = 1000,
            opts = {
                variants = { modus_operandi = "tinted" },
                on_highlights = function(highlights, colors)
                    highlights.CursorLine    = { bg = "#D9DADC" }
                    highlights.NormalFloat   = { fg = colors.fg_main, bg = colors.bg_main }
                    highlights.Pmenu         = { fg = colors.fg_main, bg = colors.bg_main }
                    highlights.WhichKeyFloat = { bg = colors.bg_main }
                end,
            },
        },

        -- Seamless <C-h/j/k/l> navigation between nvim splits and tmux panes
        { "christoomey/vim-tmux-navigator" },

        -- Shared icon set (required by many plugins)
        { "nvim-tree/nvim-web-devicons" },

        -- Treesitter-aware commenting: gcc / gc{motion} / gbc
        { "folke/ts-comments.nvim", event = "VeryLazy", opts = {} },

        -- Auto-detect indentation (tabstop, expandtab) from file content
        { "tpope/vim-sleuth" },
    },
    install  = { colorscheme = { "habamax" } },
    checker  = { enabled = true },
})

-- Removed from this file (were duplicates or wrong):
--   lewis6991/gitsigns.nvim    → configured in lua/plugins/gitsigns.lua
--   nvim-treesitter            → configured in lua/plugins/treesitter.lua
--   folke/which-key.nvim       → configured in lua/plugins/which-key.lua
--   BurntSushi/ripgrep         → not a Neovim plugin; install via: brew install ripgrep
--   nvim-lua/popup.nvim        → obsolete; modern Telescope does not need it
--   ibhagwan/fzf-lua           → unused alongside Telescope
--   tpope/vim-commentary       → replaced by folke/ts-comments.nvim
