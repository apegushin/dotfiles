return {
    {"romgrk/barbar.nvim",
        dependencies = {
            "lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
            "nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
        },
        init = function() vim.g.barbar_auto_setup = false end,
        opts = {
            -- lazy.nvim will automatically call setup for you. put your options here, anything missing will use the default:
            -- Enable/disable current/total tabpages indicator (top right corner)
            tabpages = true,
            animation = false,
            -- Hide inactive buffers and file extensions. Other options are `alternate`, `current`, and `visible`.
            hide = {extensions = false, inactive = false},
            icons = {
                buffer_index = true,
                buffer_number = false,
                button = "",
                diagnostics = {
                    [vim.diagnostic.severity.ERROR] = {enabled = true, icon = " "},
                },

                gitsigns = {
                    added = {enabled = true, icon = " "},
                    changed = {enabled = true, icon = " "},
                    deleted = {enabled = true, icon = " "},
                },
                separator = {left = "▎", right = ""},

                -- If true, add an additional separator at the end of the buffer list
                separator_at_end = true,

                -- Configure the icons on the bufferline when modified or pinned.
                -- Supports all the base icon options.
                modified = {button = "●"},
                pinned = {button = "", filename = true},

                -- Configure the icons on the bufferline based on the visibility of a buffer.
                -- Supports all the base icon options, plus `modified` and `pinned`.
                alternate = {filetype = {enabled = false}},
                current = {buffer_index = true},
                inactive = {button = "×"},
                visible = {modified = {buffer_number = false}},
            },

            sidebar_filetypes = {
                undotree = { text = "undotree", align = "left" },
                ["neo-tree"] = { event = "BufWipeout" },
                aerial = { event = "BufWinLeave", text = "symbols", align = "right" },
            },
            maximum_length = 25, -- Sets the maximum buffer name length.
            name_formatter = function(buffer)
                local full = vim.api.nvim_buf_get_name(buffer.bufnr)
                local stage, file = full:match(":([123]):(.+)$")
                if stage == "2" then return "OURS: "   .. vim.fn.fnamemodify(file, ":t") end
                if stage == "3" then return "THEIRS: " .. vim.fn.fnamemodify(file, ":t") end
                if stage == "1" then return "BASE: "   .. vim.fn.fnamemodify(file, ":t") end
            end,
            -- A buffer to this direction will be focused (if it exists) when closing the current buffer.
            -- Valid options are "left" (the default), "previous", and "right"
            focus_on_close = "left",
            -- insert_at_start = true,
            -- …etc.
        },
        version = "^1.0.0", -- optional: only update when a new 1.x version is released
    },
}
