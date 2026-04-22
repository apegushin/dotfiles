return {
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            current_line_blame = false,   -- toggled on/off with <leader>gB
            current_line_blame_opts = {
                delay        = 300,
                virt_text_pos = "eol",
            },
            signs = {
                add          = { text = "▎" },
                change       = { text = "▎" },
                delete       = { text = "▁" },
                topdelete    = { text = "▔" },
                changedelete = { text = "▎" },
                untracked    = { text = "▎" },
            },
            on_attach = function(buf)
                local gs = require("gitsigns")
                local function map(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, { buffer = buf, silent = true, desc = desc })
                end

                -- Hunk navigation (works in diff mode too)
                map("n", "]h", function()
                    if vim.wo.diff then vim.cmd.normal({ "]c", bang = true })
                    else gs.nav_hunk("next") end
                end, "Git: Next hunk")
                map("n", "[h", function()
                    if vim.wo.diff then vim.cmd.normal({ "[c", bang = true })
                    else gs.nav_hunk("prev") end
                end, "Git: Prev hunk")

                -- Staging
                map({ "n", "v" }, "<leader>gs", gs.stage_hunk,         "Git: Stage hunk")
                map("n",          "<leader>gS", gs.stage_buffer,        "Git: Stage buffer")
                map("n",          "<leader>gu", gs.undo_stage_hunk,     "Git: Undo stage hunk")

                -- Resetting
                map({ "n", "v" }, "<leader>gr", gs.reset_hunk,          "Git: Reset hunk")
                map("n",          "<leader>gR", gs.reset_buffer,        "Git: Reset buffer")

                -- Inspection
                map("n", "<leader>gp", gs.preview_hunk,                 "Git: Preview hunk")
                map("n", "<leader>gb", gs.blame_line,                   "Git: Blame line")
                map("n", "<leader>gB", gs.toggle_current_line_blame,    "Git: Toggle line blame")
                map("n", "<leader>gd", gs.diffthis,                     "Git: Diff this")
                map("n", "<leader>gD", function() gs.diffthis("~") end, "Git: Diff vs last commit")
                map("n", "<leader>gq", function()
                    -- Close all diff-mode windows in the current tab, then return to the
                    -- original buffer.  Works whether diff was opened via gitsigns or manually.
                    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                        if vim.wo[win].diff then
                            local buf = vim.api.nvim_win_get_buf(win)
                            -- Only wipe scratch diff buffers (unnamed / nofile); leave real files alone
                            local bt = vim.bo[buf].buftype
                            vim.api.nvim_win_close(win, true)
                            if bt == "nofile" then
                                pcall(vim.api.nvim_buf_delete, buf, { force = true })
                            end
                        end
                    end
                end, "Git: Close diff")

                -- Text object: select hunk with ih in operator/visual
                map({ "o", "x" }, "ih", gs.select_hunk, "Git: Select hunk")
            end,
        },
    },
}
