return {
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        opts = {},
        keys = {
            { "s",     function() require("flash").jump()              end, mode = { "n", "x", "o" }, desc = "Flash: Jump" },
            { "S",     function() require("flash").treesitter()        end, mode = { "n", "x", "o" }, desc = "Flash: Treesitter jump" },
            { "r",     function() require("flash").remote()            end, mode = "o",               desc = "Flash: Remote op" },
            { "R",     function() require("flash").treesitter_search() end, mode = { "o", "x" },      desc = "Flash: Treesitter search" },
            { "<C-s>", function() require("flash").toggle()            end, mode = "c",               desc = "Flash: Toggle in search" },
        },
    },
}
