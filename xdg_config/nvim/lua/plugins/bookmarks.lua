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
