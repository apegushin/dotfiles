return {
    {
        "MeanderingProgrammer/render-markdown.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
        ft = { "markdown" },
        opts = {
            -- Render in normal mode; show raw markdown in insert/visual so editing is unambiguous.
            render_modes = { "n", "c", "t" },

            -- Per-buffer window options applied while rendering.
            -- list = false hides the global listchars dots inside markdown buffers.
            win_options = {
                conceallevel = { default = 0, rendered = 3 },
                concealcursor = { default = "", rendered = "" },
                list          = { default = vim.o.list, rendered = false },
            },

            heading = {
                enabled  = true,
                sign     = true,
                position = "overlay",
                icons    = { "H1 ", "H2 ", "H3 ", "H4 ", "H5 ", "H6 " },
            },

            checkbox = {
                enabled = true,
                unchecked = { icon = "󰄱 " },
                checked   = { icon = "󰱒 " },
                custom = {
                    todo = { raw = "[-]", rendered = "󰥔 ", highlight = "RenderMarkdownTodo" },
                },
            },

            code = {
                enabled = true,
                style   = "normal",  -- 'full' tints the whole block bg; 'normal' is calmer on a light theme
                width   = "block",
                border  = "thin",
            },

            bullet  = { enabled = true },
            pipe_table = { enabled = true, style = "normal" },
        },
        keys = {
            { "<leader>mr", "<cmd>RenderMarkdown toggle<cr>", desc = "Markdown: toggle rendered view" },
        },
    },
}
