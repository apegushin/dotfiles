return {
    {
        -- Full Java LSP support via Eclipse JDT Language Server.
        -- The actual server config + keymaps live in ftplugin/java.lua
        -- so that each Java buffer gets its own isolated server instance.
        "mfussenegger/nvim-jdtls",
        ft = "java",
    },
}
