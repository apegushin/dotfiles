return {
    {
        "stevearc/aerial.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            {
                "<leader>o",
                function()
                    local aerial_win
                    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                        local buf = vim.api.nvim_win_get_buf(win)
                        if vim.bo[buf].filetype == "aerial" then
                            aerial_win = win
                            break
                        end
                    end
                    if aerial_win and aerial_win ~= vim.api.nvim_get_current_win() then
                        vim.api.nvim_set_current_win(aerial_win)
                    else
                        vim.cmd("AerialToggle")
                    end
                end,
                desc = "Outline: Focus or toggle symbols",
            },
        },
        opts = {
            layout = { width = 30, default_direction = "right" },
            attach_mode = "window",
            show_guides  = true,
        },
    },
}
