return {
    {
        "stevearc/oil.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        lazy = false,  -- must load early so `nvim .` works from the shell
        opts = {
            -- Use the buffer itself as the file manager UI
            default_file_explorer = true,

            columns = {
                "icon",
                "permissions",
                "size",
                "mtime",
            },

            -- Show hidden files by default (toggle with g.)
            view_options = {
                show_hidden = true,
                -- Don't show . and ..
                is_always_hidden = function(name)
                    return name == ".." or name == "."
                end,
            },

            -- Open oil as a floating window rather than taking over the buffer
            float = {
                padding        = 2,
                max_width      = 0,
                max_height     = 0,
                border         = "rounded",
                win_options    = { winblend = 0 },
            },

            -- Keymaps inside the oil buffer
            keymaps = {
                ["g?"]    = "actions.show_help",
                ["<CR>"]  = "actions.select",
                ["<C-v>"] = "actions.select_vsplit",
                ["<C-x>"] = "actions.select_split",   -- <C-s> reserved for global save
                ["<C-t>"] = "actions.select_tab",
                ["<C-p>"] = "actions.preview",
                ["<C-c>"] = "actions.close",
                ["<C-r>"] = "actions.refresh",
                ["-"]     = "actions.parent",
                ["_"]     = "actions.open_cwd",
                ["`"]     = "actions.cd",
                ["~"]     = "actions.tcd",
                ["g."]    = "actions.toggle_hidden",
            },
            use_default_keymaps = false,
        },
        keys = {
            -- Open parent directory of current file in a float
            { "<leader>e", function() require("oil").toggle_float() end,
              desc = "Explorer: Open (float)" },
            -- Open parent directory in the current buffer (full-screen style)
            { "-", function() require("oil").open() end,
              desc = "Explorer: Open parent dir" },
        },
    },
}
