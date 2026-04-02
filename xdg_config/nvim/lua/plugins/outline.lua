return {
    {
        "stevearc/aerial.nvim",
        dependencies = {
            "nvim-treesitter/nvim-treesitter",
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            { "<leader>o", "<cmd>AerialToggle<cr>", desc = "Outline: Toggle symbols" },
        },
        opts = {
            layout = { width = 30, default_direction = "right" },
            attach_mode = "cursor",
            show_guides  = true,
        },
    },
}
