return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            delay = 400,  -- ms before popup appears
            icons = { mappings = vim.g.have_nerd_font },
        },
        config = function(_, opts)
            local wk = require("which-key")
            wk.setup(opts)

            -- Register group labels for every leader prefix in use
            wk.add({
                -- Top-level groups
                { "<leader>g",  group = "Git" },
                { "<leader>gq", desc = "Git: Close diff" },
                { "<leader>f",  group = "Find" },
                { "<leader>c",  group = "Code / LSP" },
                { "grx",        desc = "LSP: Run code lens" },
                { "<leader>d",  group = "Debug" },
                { "<leader>dp", group = "Debug Python" },
                { "<leader>j",  group = "Java" },
                { "<leader>t",  group = "Terminal" },
                { "<leader>m",  group = "Bookmarks" },
                { "<leader>s",  group = "Search / Replace" },
                { "<leader>w",  group = "Window" },

                -- Flash jump labels (non-leader)
                { "s", desc = "Flash: Jump" },
                { "S", desc = "Flash: Treesitter jump" },

                -- Misc top-level labels (single-key bindings)
                { "<leader>e",  desc = "Explorer (float)" },
                { "<leader>o",  desc = "Outline toggle" },
                { "<leader>b",  desc = "Buffers" },
                { "<leader>n",  desc = "No highlight" },
                { "<leader>q",  desc = "Quit all" },
                { "<leader>u",  desc = "Lazy update" },
                { "<leader>p",  desc = "Pin buffer" },
                { "<leader>h",  desc = "Prev buffer" },
                { "<leader>l",  desc = "Next buffer" },
                { "<leader>x",  desc = "Close buffer" },
                { "<leader>X",  desc = "Close all but current" },
                { "<leader>sv", desc = "Source config" },
                { "<leader>rw", desc = "Remove trailing whitespace" },
                { "<leader>/",  desc = "Fuzzy search buffer" },
                -- Show a single hint for all buffer-jump bindings; hide the duplicates
                { "<leader>1",  desc = "1-9 → Goto buffer N" },
                { "<leader>2",  hidden = true },
                { "<leader>3",  hidden = true },
                { "<leader>4",  hidden = true },
                { "<leader>5",  hidden = true },
                { "<leader>6",  hidden = true },
                { "<leader>7",  hidden = true },
                { "<leader>8",  hidden = true },
                { "<leader>9",  hidden = true },
            })
        end,
    },
}
