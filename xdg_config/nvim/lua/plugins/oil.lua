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

            -- Show file/directory preview on the right
            preview_win = {
                update_on_cursor_moved = true,
            },
            -- Open oil as a floating window rather than taking over the buffer
            float = {
                padding        = 2,
                max_width      = 0,
                max_height     = 0,
                border         = "rounded",
                win_options    = { winblend = 0 },
                preview_split  = "right",
            },

            -- Keymaps inside the oil buffer
            keymaps = {
                ["g?"]    = "actions.show_help",
                ["<CR>"]  = "actions.select",
                ["<C-v>"] = { "actions.select", opts = { vertical = true } },
                ["<C-\\>"] = { "actions.select", opts = { vertical = true } },
                ["<C-x>"] = { "actions.select", opts = { horizontal = true } },
                ["<C-->"] = { "actions.select", opts = { horizontal = true } },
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
        config = function(_, opts)
            require("oil").setup(opts)
            -- Auto-open preview whenever an oil buffer is entered
            vim.api.nvim_create_autocmd("User", {
                pattern = "OilEnter",
                callback = vim.schedule_wrap(function(args)
                    local oil = require("oil")
                    if vim.api.nvim_get_current_buf() == args.data.buf and oil.get_current_dir() then
                        oil.open_preview()
                    end
                end),
            })
        end,
    },
}
