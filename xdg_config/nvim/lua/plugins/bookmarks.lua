return {
    {
        "LintaoAmons/bookmarks.nvim",
        dependencies = {
            "nvim-telescope/telescope.nvim",
            "stevearc/dressing.nvim",
            "kkharji/sqlite.lua",
        },
        event = "VeryLazy",
        opts = {
            signs = {
                mark = { icon = "󰃃", color = "#0031a9", line_bg = "#c4d5e8" },
            },
            picker = {
                picker_backend = "telescope",
                entry_display = function(bookmark, bookmarks)
                    local max_name = 15
                    local max_filename = 20
                    for _, bm in ipairs(bookmarks) do
                        max_name = math.max(max_name, #bm.name)
                        local fn = vim.fn.fnamemodify(bm.location.path, ":t")
                        max_filename = math.max(max_filename, #fn)
                    end
                    max_name = math.min(max_name, 30)
                    max_filename = math.min(max_filename, 50)

                    local name = bookmark.name
                    if #name > max_name then
                        name = name:sub(1, max_name - 2) .. ".."
                    else
                        name = name .. string.rep(" ", max_name - #name)
                    end

                    local filename = vim.fn.fnamemodify(bookmark.location.path, ":t")
                    if #filename > max_filename then
                        filename = filename:sub(1, max_filename - 2) .. ".."
                    else
                        filename = filename .. string.rep(" ", max_filename - #filename)
                    end

                    local rel_path = vim.fn.fnamemodify(bookmark.location.path, ":.")
                    return string.format("%s │ %s │ %s", name, filename, rel_path)
                end,
            },
            treeview = {
                highlights = {
                    active_list = {
                        bg = "#c0daf5",
                        fg = "#0031a9",
                        bold = true,
                    },
                },
            },
        },
        keys = {
            { "<leader>ma", function() require("bookmarks").toggle_mark() end,            desc = "Bookmark: Toggle" },
            { "<leader>ml", function() require("bookmarks").bookmark_lists() end,         desc = "Bookmark: Lists" },
            { "<leader>mg", function() require("bookmarks").goto_bookmark() end,          desc = "Bookmark: Go to" },
            { "<leader>mn", function() require("bookmarks").goto_next_bookmark() end,     desc = "Bookmark: Next" },
            { "<leader>mp", function() require("bookmarks").goto_prev_bookmark() end,     desc = "Bookmark: Prev" },
            { "<leader>mt", function() require("bookmarks").toggle_treeview() end,        desc = "Bookmark: Tree view" },
        },
    },
}
