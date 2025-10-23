return {
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                icons_enabled = true,
                theme = "Tomorrow",
            },
            -- example config of sections
            sections = {
                lualine_a = {
                    {
                        "filename",
                        path = 1,
                    }
                },
                lualine_b = {
                    {
                        "diff",
                        diff_color = {
                            -- specific colors from theme with bg color of section
                            added    = "GitSignsAdd",
                            modified = "GitSignsChange",
                            removed  = "GitSignsDelete",
                        },
                        symbols = {
                            added    = " ",
                            modified = " ",
                            removed  = " ",
                        },
                    },
                },
                lualine_x = {
                    {
                        "encoding",
                        "fileformat",
                        "diagnostics",
                        sources = { "nvim_diagnostic" },
                        sections = { "error", "warn", "info", "hint" },
                        diagnostics_color = {
                            -- specific colors from theme with bg color of section
                            error = "LualineDiagnosticError",
                            warn  = "LualineDiagnosticWarn",
                            info  = "LualineDiagnosticInfo",
                            hint  = "LualineDiagnosticHint",
                        },
                        symbols = {
                            error = " ",
                            warn  = " ",
                            info  = " ",
                            hint  = " ",
                        },
                    },
                },
            },
        }
    }
}
