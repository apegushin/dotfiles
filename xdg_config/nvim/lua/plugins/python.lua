return {
    -- Python-specific DAP adapter (wraps debugpy installed by Mason)
    {
        "mfussenegger/nvim-dap-python",
        ft           = "python",
        dependencies = { "mfussenegger/nvim-dap" },
        config = function()
            -- debugpy is installed by mason-tool-installer into this path
            local debugpy_python = vim.fn.stdpath("data")
                .. "/mason/packages/debugpy/venv/bin/python"
            require("dap-python").setup(debugpy_python)

            -- Override default test runner to pytest
            require("dap-python").test_runner = "pytest"
        end,
        keys = {
            { "<leader>dpm", function() require("dap-python").test_method()  end,
              ft = "python", desc = "DAP Python: Debug test method" },
            { "<leader>dpc", function() require("dap-python").test_class()   end,
              ft = "python", desc = "DAP Python: Debug test class" },
            { "<leader>dps", function() require("dap-python").debug_selection() end,
              mode = "v", ft = "python", desc = "DAP Python: Debug selection" },
        },
    },
}
