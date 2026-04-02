return {
    {
        "stevearc/dressing.nvim",
        lazy = true,
        -- Load as soon as vim.ui.input or vim.ui.select is called
        init = function()
            ---@diagnostic disable-next-line: duplicate-set-field
            vim.ui.select = function(...)
                require("lazy").load({ plugins = { "dressing.nvim" } })
                return vim.ui.select(...)
            end
            ---@diagnostic disable-next-line: duplicate-set-field
            vim.ui.input = function(...)
                require("lazy").load({ plugins = { "dressing.nvim" } })
                return vim.ui.input(...)
            end
        end,
        opts = {
            input = {
                default_prompt = "➤ ",
                win_options    = { winblend = 0 },
            },
            select = {
                -- Use Telescope for multi-item selects (code actions, etc.)
                backend = { "telescope", "builtin" },
            },
        },
    },
}
