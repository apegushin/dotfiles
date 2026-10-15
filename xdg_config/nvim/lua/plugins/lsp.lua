return {
    -- LSP server / tool installer
    {
        "williamboman/mason.nvim",
        cmd   = "Mason",
        build = ":MasonUpdate",
        opts  = {},
    },

    -- Auto-install LSP servers and debug adapters via Mason
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "williamboman/mason.nvim" },
        opts = {
            ensure_installed = {
                -- Java
                "jdtls",
                "java-debug-adapter",
                "java-test",
                -- Python
                "debugpy",   -- DAP adapter
                "ruff",      -- linter / formatter (also runs as LSP)
                -- Kotlin / Gradle KTS
                "kotlin-language-server",
                -- Groovy / Gradle
                "groovy-language-server",
                -- Bash / Shell
                "bash-language-server",
                "shellcheck",
            },
            run_on_start = true,
            auto_update  = false,
        },
    },

    -- Bridge mason <-> nvim-lspconfig for non-custom servers
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = {
            "williamboman/mason.nvim",
            "neovim/nvim-lspconfig",
        },
        opts = {
            -- jdtls is absent here; nvim-jdtls manages it directly
            ensure_installed = {
                "pyright",            -- Python static type checker + LSP
                "ruff",               -- Python linter / formatter as LSP
                "kotlin_language_server",  -- Kotlin + .gradle.kts
                "groovyls",           -- Groovy + .gradle
                "bashls",             -- Bash / Shell
            },
            -- automatically calls vim.lsp.enable() for every installed server
            automatic_enable = true,
        },
    },

    -- LSP client + shared on-attach keymaps
    {
        "neovim/nvim-lspconfig",
        event        = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "williamboman/mason.nvim",
            "hrsh7th/cmp-nvim-lsp",   -- gives enhanced capabilities to all servers
        },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- Apply enhanced completion capabilities to every server
            vim.lsp.config("*", { capabilities = capabilities })

            -- Python: pyright for type-checking / go-to-definition / hover
            vim.lsp.config("pyright", {
                settings = {
                    python = {
                        analysis = {
                            autoSearchPaths        = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode         = "openFilesOnly",
                        },
                    },
                },
            })

            -- Python: ruff as LSP for linting + formatting
            vim.lsp.config("ruff", {
                on_attach = function(client, _)
                    client.server_capabilities.documentFormattingProvider = true
                end,
            })

            -- Kotlin: .kt and .gradle.kts files
            vim.lsp.config("kotlin_language_server", {
                filetypes = { "kotlin" },
                root_markers = { "settings.gradle", "settings.gradle.kts", "build.gradle", "build.gradle.kts" },
            })

            -- Groovy: .groovy and .gradle files
            vim.lsp.config("groovyls", {
                filetypes = { "groovy" },
                root_markers = { "settings.gradle", "build.gradle" },
            })

            -- Shared keymaps applied whenever any LSP attaches to a buffer
            vim.api.nvim_create_autocmd("LspAttach", {
                group    = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
                callback = function(ev)
                    local buf = ev.buf
                    local function map(lhs, rhs, desc)
                        vim.keymap.set("n", lhs, rhs, { buffer = buf, silent = true, desc = desc })
                    end

                    -- Neovim 0.11+: on_list callback routes results without calling the
                    -- deprecated vim.lsp.util.jump_to_location.
                    -- Single result  → jump directly via nvim_win_set_cursor.
                    -- Multiple results → open Telescope picker for fuzzy navigation.
                    local lsp_telescope_opts = {
                        path_display = function(_, path)
                            local tail = require("telescope.utils").path_tail(path)
                            local rel = vim.fn.fnamemodify(path, ":.")
                            return string.format("%s (%s)", tail, rel)
                        end,
                        fname_width = 60,
                        show_line = false,
                    }

                    local function lsp_goto(method, telescope_picker)
                        return function()
                            local on_list = function(result)
                                if not result.items or #result.items == 0 then return end
                                if #result.items == 1 then
                                    local item = result.items[1]
                                    if item.filename then
                                        vim.cmd("edit " .. vim.fn.fnameescape(item.filename))
                                    end
                                    vim.api.nvim_win_set_cursor(0, { item.lnum, (item.col or 1) - 1 })
                                else
                                    require("telescope.builtin")[telescope_picker](lsp_telescope_opts)
                                end
                            end
                            -- references(context, opts) has a different signature from the
                            -- navigation methods (definition, implementation, ...) which take
                            -- a single opts table. Passing on_list as the first arg to
                            -- references serialises the function into the LSP request payload.
                            if method == "references" then
                                vim.lsp.buf.references(nil, { on_list = on_list })
                            else
                                vim.lsp.buf[method]({ on_list = on_list })
                            end
                        end
                    end

                    map("gd", lsp_goto("definition",      "lsp_definitions"),      "LSP: Go to definition")
                    map("gr", lsp_goto("references",       "lsp_references"),       "LSP: References")
                    map("gi", lsp_goto("implementation",   "lsp_implementations"),  "LSP: Go to implementation")
                    map("gt", lsp_goto("type_definition",  "lsp_type_definitions"), "LSP: Go to type definition")
                    map("gD",          vim.lsp.buf.declaration,                     "LSP: Go to declaration")
                    map("K",           vim.lsp.buf.hover,                         "LSP: Hover docs")
                    map("<leader>k",   vim.lsp.buf.signature_help,                "LSP: Signature help")
                    map("<leader>ca",  vim.lsp.buf.code_action,                   "LSP: Code action")
                    map("<leader>cr",  vim.lsp.buf.rename,                        "LSP: Rename symbol")
                    map("grx",         vim.lsp.codelens.run,                      "LSP: Run code lens")
                    map("<leader>cf",  function()
                        vim.lsp.buf.format({
                            async  = true,
                            -- Python: always use ruff; other languages use whatever is attached
                            filter = function(c)
                                if vim.bo.filetype == "python" then
                                    return c.name == "ruff"
                                end
                                return true
                            end,
                        })
                    end,                                                          "LSP: Format file")
                    map("<leader>ci",  function() require("telescope.builtin").lsp_incoming_calls(lsp_telescope_opts) end, "LSP: Incoming calls")
                    map("<leader>co",  function() require("telescope.builtin").lsp_outgoing_calls(lsp_telescope_opts) end, "LSP: Outgoing calls")
                    map("<leader>cs",  function()
                        require("telescope.builtin").lsp_document_symbols(lsp_telescope_opts)
                    end,                                                          "LSP: Document symbols")
                    map("<leader>cS",  function()
                        require("telescope.builtin").lsp_workspace_symbols(lsp_telescope_opts)
                    end,                                                          "LSP: Workspace symbols")
                    map("[d",          vim.diagnostic.goto_prev,                  "LSP: Prev diagnostic")
                    map("]d",          vim.diagnostic.goto_next,                  "LSP: Next diagnostic")
                    map("<leader>cd",  vim.diagnostic.open_float,                 "LSP: Line diagnostics")
                    map("<leader>cq",  vim.diagnostic.setloclist,                 "LSP: Diagnostics list")
                    map("<leader>cw",  vim.lsp.buf.workspace_diagnostics,         "LSP: Workspace diagnostics")
                    map("<leader>ct",  function()
                        local bufnr = vim.api.nvim_get_current_buf()
                        vim.diagnostic.enable(not vim.diagnostic.is_enabled({ bufnr = bufnr }), { bufnr = bufnr })
                    end,                                                          "LSP: Toggle diagnostics (buffer)")
                end,
            })

            vim.diagnostic.config({
                virtual_text    = true,
                signs           = true,
                underline       = true,
                update_in_insert = false,
                severity_sort   = true,
            })
        end,
    },
}
