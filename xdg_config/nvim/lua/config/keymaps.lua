-- essential
vim.keymap.set("i", "jj",         "<ESC>",                    { silent = true })
vim.keymap.set("n", "<leader>n",  ":nohlsearch<CR>",          { silent = true, desc = "No highlight" })
vim.keymap.set("n", "<C-s>",      ":update<CR>",              { silent = true, desc = "Save" })
vim.keymap.set("i", "<C-s>",      "<C-O>:update<CR>",         { silent = true, desc = "Save" })
vim.keymap.set("v", "<C-s>",      "<C-C>:update<CR>",         { silent = true, desc = "Save" })
-- <leader>e and - are defined in lua/plugins/oil.lua (oil.nvim)
vim.keymap.set("n", "<leader>\\", ":vsplit<CR>",              { silent = true, desc = "Vertical split" })
vim.keymap.set("n", "<leader>-",  ":split<CR>",               { silent = true, desc = "Horizontal split" })
vim.keymap.set("n", "<leader>q", function()
    -- Force-wipe scratch/unnamed buffers so they don't block quit
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if vim.api.nvim_buf_is_loaded(buf) then
            local bt = vim.bo[buf].buftype
            local name = vim.api.nvim_buf_get_name(buf)
            if bt ~= "" or name == "" then
                vim.bo[buf].modified = false
            end
        end
    end
    vim.cmd("confirm qall")
end, { silent = true, desc = "Quit all" })
vim.keymap.set("n", "<leader>sv", ":source ~/.config/nvim/init.lua<CR>",
                                                               { silent = true, desc = "Source config" })
vim.keymap.set("n", "<leader>u",  ":Lazy update<CR>",         { silent = true, desc = "Lazy update" })

-- Remove trailing whitespace
vim.keymap.set("n", "<leader>rw",
    ":let _s=@/<Bar>:%s/\\s\\+$//e<Bar>:let @/=_s<Bar>:nohl<CR>",
    { silent = true, desc = "Remove trailing whitespace" })

-- Toggle trailing whitespace highlighting
vim.keymap.set("n", "<leader>tw", function() vim.g.toggle_trailing_whitespace() end,
    { silent = true, desc = "Toggle trailing whitespace highlight" })

-- Commenting is handled by folke/ts-comments.nvim via the standard gc / gcc motions.
-- <leader>c is reserved for the "Code / LSP" group (see which-key.lua).

-- window management
vim.keymap.set("n", "<leader>wh", "<C-w>h", { silent = true, desc = "Window: Focus left" })
vim.keymap.set("n", "<leader>wj", "<C-w>j", { silent = true, desc = "Window: Focus down" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { silent = true, desc = "Window: Focus up" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { silent = true, desc = "Window: Focus right" })
vim.keymap.set("n", "<leader>w=", "<C-w>=", { silent = true, desc = "Window: Equalize sizes" })
vim.keymap.set("n", "<leader>wd", "<C-w>c", { silent = true, desc = "Window: Close" })

-- Diff visible buffers
vim.keymap.set("n", "<leader>wD", ":windo diffthis<CR>",  { silent = true, desc = "Window: Diff on" })
vim.keymap.set("n", "<leader>wO", ":windo diffoff<CR>",   { silent = true, desc = "Window: Diff off" })

-- buffer position nav + reorder
vim.keymap.set("n", "<leader>1", "<Cmd>BufferGoto 1<CR>", { silent = true })
vim.keymap.set("n", "<leader>2", "<Cmd>BufferGoto 2<CR>", { silent = true })
vim.keymap.set("n", "<leader>3", "<Cmd>BufferGoto 3<CR>", { silent = true })
vim.keymap.set("n", "<leader>4", "<Cmd>BufferGoto 4<CR>", { silent = true })
vim.keymap.set("n", "<leader>5", "<Cmd>BufferGoto 5<CR>", { silent = true })
vim.keymap.set("n", "<leader>6", "<Cmd>BufferGoto 6<CR>", { silent = true })
vim.keymap.set("n", "<leader>7", "<Cmd>BufferGoto 7<CR>", { silent = true })
vim.keymap.set("n", "<leader>8", "<Cmd>BufferGoto 8<CR>", { silent = true })
vim.keymap.set("n", "<leader>9", "<Cmd>BufferGoto 9<CR>", { silent = true })
vim.keymap.set("n", "<leader>p", "<Cmd>BufferPin<CR>",             { silent = true, desc = "Pin buffer" })
vim.keymap.set("n", "<leader>h", "<Cmd>BufferPrevious<CR>",        { silent = true, desc = "Prev buffer" })
vim.keymap.set("n", "<leader>l", "<Cmd>BufferNext<CR>",            { silent = true, desc = "Next buffer" })
vim.keymap.set("n", "<leader>x", "<Cmd>BufferClose<CR>",           { silent = true, desc = "Close buffer" })
vim.keymap.set("n", "<leader>X", "<Cmd>BufferCloseAllButCurrent<CR>",
                                                                    { silent = true, desc = "Close all but current" })
