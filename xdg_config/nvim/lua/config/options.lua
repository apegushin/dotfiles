-- all neovim/vim options go here

-- Filetype detection for Gradle/Groovy files
vim.filetype.add({
    extension = {
        gradle = "groovy",
    },
    filename = {
        ["build.gradle"]          = "groovy",
        ["settings.gradle"]       = "groovy",
        ["build.gradle.kts"]      = "kotlin",
        ["settings.gradle.kts"]   = "kotlin",
    },
})

if vim.g.neovide then
    vim.o.guifont = "BitstromWera Nerd Font Mono:h12.5"
end

vim.o.clipboard = "unnamedplus"

-- mapleader is also set in lazy.lua (must be before lazy loads);
-- repeated here for clarity / standalone sourcing.
vim.g.mapleader      = " "
vim.g.maplocalleader = " "

vim.o.errorbells = false
vim.o.swapfile   = false

-- Opt into kitty's keyboard protocol (mode 1: "disambiguate escape codes") so
-- <C-j>/<C-i>/<C-h>/<C-m> are distinguishable from <CR>/<Tab>/<BS>/<CR>.
-- nvim 0.10+ should auto-negotiate this, but it doesn't here, so push the
-- sequence ourselves on UI attach and pop it on detach.
if vim.env.KITTY_WINDOW_ID or vim.env.TERM == "xterm-kitty" then
    local grp = vim.api.nvim_create_augroup("KittyKeyboardProtocol", { clear = true })
    vim.api.nvim_create_autocmd("UIEnter", {
        group = grp,
        callback = function() io.write("\27[>1u") end,
    })
    vim.api.nvim_create_autocmd("UILeave", {
        group = grp,
        callback = function() io.write("\27[<u") end,
    })
end

-- Don't auto-add a trailing newline; preserve the file's existing eol state.
vim.o.fixendofline = false

-- encoding is always UTF-8 in Neovim and cannot be changed; omitted.
-- syntax = "on" is redundant when treesitter highlight is enabled; omitted.

vim.o.mouse    = "a"
vim.o.showcmd  = true
vim.o.autoread = true
vim.o.autowrite = true
vim.o.cursorline = true
vim.o.nu             = true
vim.o.relativenumber = true
vim.o.wrap           = true
vim.o.linebreak      = true

vim.o.showmatch  = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.ignorecase = true
vim.o.smartcase  = true
vim.o.hlsearch   = true
vim.o.incsearch  = true

-- Reduce CursorHold delay (affects LSP hover, gitsigns, etc.)
vim.o.updatetime = 250

-- Persistent undo across sessions
vim.o.undofile = true

-- Keep cursor away from screen edges while scrolling
vim.o.scrolloff     = 8
vim.o.sidescrolloff = 8

-- Show all context in diff mode (don't fold identical lines)
vim.opt.diffopt:append("context:99999")

vim.o.tabstop     = 4
vim.o.softtabstop = 4
vim.o.shiftwidth  = 4
vim.o.shiftround  = true
vim.o.expandtab   = false

-- Use vim.o (global) not vim.bo (buffer-local) so all future buffers inherit these
vim.o.autoindent  = true
vim.o.smartindent = true

vim.opt.listchars = { space = "⋅", tab = "→ ", trail = "•" }
vim.opt.list = true

-- Highlight trailing whitespace in red (off by default, toggle with <leader>tw).
local tw_group = vim.api.nvim_create_augroup("TrailingWhitespace", { clear = true })
vim.g.show_trailing_whitespace = false

local function apply_tw_hl()
    vim.api.nvim_set_hl(0, "ExtraWhitespace", { bg = "#ff5555" })
end

local function clear_tw_matches()
    -- Remove all ExtraWhitespace matches from the current window.
    for _, m in ipairs(vim.fn.getmatches()) do
        if m.group == "ExtraWhitespace" then
            vim.fn.matchdelete(m.id)
        end
    end
end

local function apply_tw_match()
    if vim.bo.buftype == "" then
        vim.fn.matchadd("ExtraWhitespace", [[\s\+$]])
    end
end

local function enable_tw()
    vim.g.show_trailing_whitespace = true
    apply_tw_hl()
    -- Add match to every visible window.
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        vim.api.nvim_win_call(win, apply_tw_match)
    end
    -- Ensure new buffers also get the match.
    vim.api.nvim_create_autocmd("BufWinEnter", {
        group    = tw_group,
        pattern  = "*",
        callback = apply_tw_match,
    })
end

local function disable_tw()
    vim.g.show_trailing_whitespace = false
    -- Clear the BufWinEnter autocmd so new buffers stay clean.
    vim.api.nvim_clear_autocmds({ group = tw_group, event = "BufWinEnter" })
    -- Remove matches from every visible window.
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        vim.api.nvim_win_call(win, clear_tw_matches)
    end
end

local function toggle_tw()
    if vim.g.show_trailing_whitespace then
        disable_tw()
        vim.notify("Trailing whitespace highlight OFF")
    else
        enable_tw()
        vim.notify("Trailing whitespace highlight ON")
    end
end

-- Keep highlight definition in sync after colorscheme changes.
vim.api.nvim_create_autocmd("ColorScheme", {
    group    = tw_group,
    pattern  = "*",
    callback = apply_tw_hl,
})

-- Expose toggle for keymaps.
vim.g.toggle_trailing_whitespace = toggle_tw

-- Always show sign column so text doesn't shift when diagnostics/gitsigns appear
vim.o.signcolumn = "yes"

vim.o.background = "light"
vim.cmd("colorscheme modus_operandi")
vim.o.termguicolors = true

-- Mark the 160-character line with a faint stripe slightly darker than the bg.
vim.o.colorcolumn = "140"
local function apply_colorcolumn_hl()
    vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#ececec" })
end
apply_colorcolumn_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern  = "*",
    callback = apply_colorcolumn_hl,
})

-- Darker gray for split dividers so they're more visible (theme default is #9f9f9f).
local function apply_winseparator_hl()
    vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#5a5a5a", bg = "NONE", bold = true })
    vim.api.nvim_set_hl(0, "VertSplit",    { fg = "#5a5a5a", bg = "NONE", bold = true })
end
apply_winseparator_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern  = "*",
    callback = apply_winseparator_hl,
})

-- Inactive-window statuslines act as horizontal split dividers; modus's default
-- (#e6e6e6) is nearly invisible. Darken StatusLineNC + every lualine_*_inactive
-- group lualine generates so all inactive bars get a uniform readable gray.
local function apply_inactive_statusline_hl()
    local bg, fg = "#b0b0b0", "#1a1a1a"
    vim.api.nvim_set_hl(0, "StatusLineNC", { bg = bg, fg = fg })
    for name, _ in pairs(vim.api.nvim_get_hl(0, {})) do
        if name:match("^lualine_.*inactive") then
            vim.api.nvim_set_hl(0, name, { bg = bg, fg = fg })
        end
    end
end
-- VimEnter runs after lualine's setup creates its groups; ColorScheme is
-- scheduled so lualine's own ColorScheme autocmd (which rebuilds groups) runs
-- first and we re-stamp our override on top.
vim.api.nvim_create_autocmd("VimEnter", {
    pattern  = "*",
    callback = apply_inactive_statusline_hl,
})
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern  = "*",
    callback = function() vim.schedule(apply_inactive_statusline_hl) end,
})

local function apply_visual_hl()
    vim.api.nvim_set_hl(0, "Visual", { bg = "#fbd7a3", fg = "NONE" })
    -- Search match colors:
    --   CurSearch/IncSearch: intense orange (kin to Visual's #fbd7a3, more saturated).
    --   Search: light blue derived from the dark navy used elsewhere (#0e2a44).
    vim.api.nvim_set_hl(0, "CurSearch", { bg = "#f5a04a", fg = "#000000", bold = true })
    vim.api.nvim_set_hl(0, "IncSearch", { bg = "#f5a04a", fg = "#000000", bold = true })
    vim.api.nvim_set_hl(0, "Search",    { bg = "#bcd4e6", fg = "NONE" })
end
apply_visual_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern  = "*",
    callback = apply_visual_hl,
})

-- Drop strikethrough styling on deprecated symbols (LSP semantic tokens
-- and diagnostic tag).
local function clear_deprecated_strikethrough()
    vim.api.nvim_set_hl(0, "@lsp.mod.deprecated", { strikethrough = false })
    vim.api.nvim_set_hl(0, "DiagnosticDeprecated", { strikethrough = false })
end
clear_deprecated_strikethrough()
vim.api.nvim_create_autocmd("ColorScheme", {
    pattern  = "*",
    callback = clear_deprecated_strikethrough,
})

-- Nvim 0.12: global border for all floating windows (LSP hover, signature
-- help, diagnostic float, etc.) — no more per-plugin border config needed.
vim.o.winborder = "rounded"
