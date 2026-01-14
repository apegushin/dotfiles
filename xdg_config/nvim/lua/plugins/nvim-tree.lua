return {
    {
        "nvim-tree/nvim-tree.lua",
        opts = {
            renderer = {
                icons = {
                    show = {
                        file = false,
                        folder = false,
                        folder_arrow = true,
                        git = true,
                    },
                },
            },
            git = {
                ignore = false
            },
            view = {
                width = 50,
                side = 'right',
            },
            sync_root_with_cwd = true, --fix to open cwd with tree
            respect_buf_cwd = true,
            update_cwd = true,
            update_focused_file = {
                enable = true,
                update_cwd = true,
                update_root = true,
            },
        }
    }
}

