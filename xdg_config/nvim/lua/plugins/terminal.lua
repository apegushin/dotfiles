return {
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        keys = {
            { "<leader>tt", "<cmd>ToggleTerm direction=float<cr>",      desc = "Terminal: Float" },
            { "<leader>th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Terminal: Horizontal" },
            { "<leader>tv", "<cmd>ToggleTerm direction=vertical<cr>",   desc = "Terminal: Vertical" },
        },
        opts = {
            size = function(term)
                if term.direction == "horizontal" then return 15
                elseif term.direction == "vertical" then return math.floor(vim.o.columns * 0.4)
                end
            end,
            open_mapping    = nil,   -- we use explicit keys above
            shade_terminals = false,
            persist_size    = true,
            direction       = "float",
            float_opts      = { border = "curved" },
        },
    },
}
