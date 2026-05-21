return {
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        opts = {
            ensure_installed = { "bash", "c", "cpp", "go", "html", "java", "javascript", "json", "lua", "markdown", "markdown_inline", "python", "rust", "tsx", "typescript" },
            sync_install = false,
            auto_install = true,
            highlight = {
                enable = true,
            },
            indent = {
                enable = true,   -- use treesitter for = indentation (replaces smartindent)
            },
        },
        config = function(_, opts)
            require("nvim-treesitter.configs").setup(opts)

            -- nvim-treesitter master registers `set-lang-from-info-string!` with the
            -- legacy `all = false` option, which nvim 0.12 dropped. Without it, the
            -- directive receives `match[id]` as a list of nodes instead of a single
            -- node, and crashes the markdown highlighter on fenced code blocks.
            local aliases = { ex = "elixir", pl = "perl", sh = "bash", uxn = "uxntal", ts = "typescript" }
            vim.treesitter.query.add_directive("set-lang-from-info-string!", function(match, _, bufnr, pred, metadata)
                local nodes = match[pred[2]]
                local node = type(nodes) == "table" and nodes[1] or nodes
                if not node then return end
                local alias = vim.treesitter.get_node_text(node, bufnr):lower()
                local ft = vim.filetype.match({ filename = "a." .. alias })
                metadata["injection.language"] = ft or aliases[alias] or alias
            end, { force = true })
        end,
    }
}
