return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                icons_enabled = true,
                theme         = "auto",
            },
            sections = {
                -- Section A: relative file path
                lualine_a = {
                    { "filename", path = 1 },
                },
                -- Section B: git branch + diff stats
                lualine_b = {
                    { "branch" },
                    {
                        "diff",
                        symbols = {
                            added    = " ",
                            modified = " ",
                            removed  = " ",
                        },
                        diff_color = {
                            added    = "GitSignsAdd",
                            modified = "GitSignsChange",
                            removed  = "GitSignsDelete",
                        },
                    },
                },
                -- Section C: empty — filename already in A
                lualine_c = {},
                -- Section X: diagnostics / encoding / fileformat (each its own component)
                lualine_x = {
                    {
                        "diagnostics",
                        sources  = { "nvim_diagnostic" },
                        sections = { "error", "warn", "info", "hint" },
                        symbols  = {
                            error = " ",
                            warn  = " ",
                            info  = " ",
                            hint  = " ",
                        },
                    },
                    { "encoding" },
                    { "fileformat" },
                },
                lualine_y = { "filetype" },
                lualine_z = { "progress", "location" },
            },
        },
    },
}
