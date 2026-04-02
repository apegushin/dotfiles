return {
    {
        "okuuva/auto-save.nvim",
        event = "VeryLazy",   -- load early; don't use the same events it handles internally
        opts = {
            enabled            = true,
            trigger_events     = {
                immediate_save = { "BufLeave", "FocusLost" },
                defer_save     = { "InsertLeave", "TextChanged" },
            },
            debounce_delay     = 2000,   -- ms to wait after last change before saving
            noautocmd          = false,
            lockmarks          = false,
            condition          = function(buf)
                -- Skip special / unnamed buffers
                local filetype = vim.bo[buf].filetype
                if filetype == "" then return false end

                local ignored = { "oil", "neo-tree", "lazy", "mason", "TelescopePrompt" }
                for _, ft in ipairs(ignored) do
                    if filetype == ft then return false end
                end

                return vim.bo[buf].modifiable
                    and vim.bo[buf].buftype == ""
            end,
        },
    },
}
