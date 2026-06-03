return {
    "nvim-telescope/telescope.nvim",
    event = "VimEnter",
    -- branch = "0.1.x",
    branch = "0.1.x",
    dependencies = {
        "nvim-lua/plenary.nvim",
        { -- If encountering errors, see telescope-fzf-native README for installation instructions
            "nvim-telescope/telescope-fzf-native.nvim",

            -- `build` is used to run some command when the plugin is installed/updated.
            -- This is only run then, not every time Neovim starts up.
            build = "make",

            -- `cond` is a condition used to determine whether this plugin should be
            -- installed and loaded.
            cond = function()
                return vim.fn.executable "make" == 1
            end,
        },
        { "nvim-telescope/telescope-ui-select.nvim" },
        { "nvim-telescope/telescope-live-grep-args.nvim" },

        -- Useful for getting pretty icons, but requires a Nerd Font.
        { "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
    },
    config = function()
        -- Telescope is a fuzzy finder that comes with a lot of different things that
        -- it can fuzzy find! It"s more than just a "file finder", it can search
        -- many different aspects of Neovim, your workspace, LSP, and more!
        --
        -- The easiest way to use Telescope, is to start by doing something like:
        --  :Telescope help_tags
        --
        -- After running this command, a window will open up and you"re able to
        -- type in the prompt window. You"ll see a list of `help_tags` options and
        -- a corresponding preview of the help.
        --
        -- Two important keymaps to use while in Telescope are:
        --  - Insert mode: <c-/>
        --  - Normal mode: ?
        --
        -- This opens a window that shows you all of the keymaps for the current
        -- Telescope picker. This is really useful to discover what Telescope can
        -- do as well as how to actually do it!

        -- [[ Configure Telescope ]]
        -- See `:help telescope` and `:help telescope.setup()`
        require("telescope").setup {
            -- You can put your default mappings / updates / etc. in here
            --  All the info you"re looking for is in `:help telescope.setup()`
            defaults = {
                path_display = function(_, path)
                    local tail = require("telescope.utils").path_tail(path)
                    local rel = vim.fn.fnamemodify(path, ":.")
                    return string.format("%s (%s)", tail, rel)
                end,
                layout_strategy = "vertical",
                layout_config   = {
                    vertical = {
                        preview_cutoff = 20,    -- show preview even in short terminals
                        preview_height = 0.5,   -- preview takes 50% of the window height
                    },
                },
                mappings = {
                    i = {
                        ["<C-k>"]  = require("telescope.actions").move_selection_previous, -- move to prev result
                        ["<C-j>"]  = require("telescope.actions").move_selection_next, -- move to next result
                        ["<C-l>"]  = require("telescope.actions").select_default, -- open file
                        ["<C-\\>"] = require("telescope.actions").select_vertical,
                        ["<C-->"]  = require("telescope.actions").select_horizontal,
                    },
                },
            },
            pickers = {
                find_files = {
                    file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
                    hidden = true,
                },
                buffers = {
                    mappings = {
                        i = { ["<C-x>"] = require("telescope.actions").delete_buffer },
                        n = { ["x"]     = require("telescope.actions").delete_buffer },
                    },
                },
                live_grep = {
                    file_ignore_patterns = { "node_modules", "%.git", "%.venv" },
                    additional_args = { "--hidden" },   -- search dotfiles; --no-ignore removed (too slow on large repos)
                },
            },
            extensions = {
                ["ui-select"] = {
                    require("telescope.themes").get_dropdown(),
                },
                live_grep_args = {
                    default_mappings = {},
                },
            },
        }

        -- Enable Telescope extensions if they are installed
        pcall(require("telescope").load_extension, "fzf")
        pcall(require("telescope").load_extension, "ui-select")
        pcall(require("telescope").load_extension, "live_grep_args")

        -- See `:help telescope.builtin`
        local builtin = require "telescope.builtin"
        -- Route LSP list results through Telescope instead of quickfix
        local builtin = require("telescope.builtin")

        vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "[F]ind [H]elp" })
        vim.keymap.set("n", "<leader>fk", builtin.keymaps, { desc = "[F]ind [K]eymaps" })
        vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "[F]ind [F]iles" })
        vim.keymap.set("n", "<leader>ft", builtin.builtin, { desc = "[F]ind [T]elescope pickers" })
        vim.keymap.set("n", "<leader>fw", builtin.grep_string, { desc = "[F]ind current [W]ord" })
        vim.keymap.set("n", "<leader>fs", require("telescope").extensions.live_grep_args.live_grep_args, { desc = "[F]ind by [S]tring (with args)" })
        vim.keymap.set("n", "<leader>fd", builtin.diagnostics, { desc = "[F]ind [D]iagnostics" })
        vim.keymap.set("n", "<leader>fn", builtin.resume, { desc = "[F]ind [N]ext" })
        vim.keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "[F]ind [R]ecent Files" })
        vim.keymap.set("n", "<leader>b", builtin.buffers, { desc = "[B]uffers" })

        -- Slightly advanced example of overriding default behavior and theme
        vim.keymap.set("n", "<leader>/", function()
            -- You can pass additional configuration to Telescope to change the theme, layout, etc.
            builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown {
                winblend = 10,
                previewer = false,
            })
        end, { desc = "[/] Fuzzily search in current buffer" })

        -- It"s also possible to pass additional configuration options.
        --  See `:help telescope.builtin.live_grep()` for information about particular keys
        vim.keymap.set("n", "<leader>f/", function()
            builtin.live_grep {
                grep_open_files = true,
                prompt_title = "Live Grep in Open Files",
            }
        end, { desc = "[F]ind [/] in Open Files" })

        -- Git pickers
        vim.keymap.set("n", "<leader>fg", builtin.git_files,    { desc = "[F]ind [G]it files (tracked)" })
        vim.keymap.set("n", "<leader>gc", builtin.git_commits,  { desc = "Git: Commits (repo)" })
        vim.keymap.set("n", "<leader>gC", builtin.git_bcommits, { desc = "Git: Commits (buffer)" })
        vim.keymap.set("n", "<leader>gt", builtin.git_status,   { desc = "Git: Status" })
        vim.keymap.set("n", "<leader>gn", builtin.git_branches, { desc = "Git: Branches" })
    end,
}
