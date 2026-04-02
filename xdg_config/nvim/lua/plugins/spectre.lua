return {
    {
        "nvim-pack/nvim-spectre",
        dependencies = { "nvim-lua/plenary.nvim" },
        keys = {
            { "<leader>sr", function() require("spectre").open() end,
              desc = "Search: Replace in project" },
            { "<leader>sw", function() require("spectre").open_visual({ select_word = true }) end,
              desc = "Search: Replace current word" },
            { "<leader>sw", function() require("spectre").open_visual() end,
              mode = "v", desc = "Search: Replace selection" },
            { "<leader>sf", function() require("spectre").open_file_search() end,
              desc = "Search: Replace in file" },
        },
        opts = { open_cmd = "noswapfile vnew" },
    },
}
