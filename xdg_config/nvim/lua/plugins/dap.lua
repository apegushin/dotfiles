return {
    -- Core DAP client
    {
        "mfussenegger/nvim-dap",
        config = function()
            local dap = require("dap")
            vim.fn.sign_define("DapBreakpoint",          { text = "●", texthl = "DiagnosticError" })
            vim.fn.sign_define("DapBreakpointCondition", { text = "●", texthl = "DiagnosticWarn" })
            vim.fn.sign_define("DapBreakpointRejected",  { text = "●", texthl = "DiagnosticHint" })
            vim.fn.sign_define("DapStopped",             { text = "→", texthl = "DiagnosticInfo", linehl = "CursorLine" })

            dap.configurations.java = dap.configurations.java or {}
            table.insert(dap.configurations.java, {
                type = "java",
                request = "attach",
                name = "Attach to JVM (port 5005)",
                hostName = "localhost",
                port = 5005,
            })
        end,
        keys = {
            { "<leader>db", function() require("dap").toggle_breakpoint() end,
              desc = "DAP: Toggle breakpoint" },
            { "<leader>dB", function()
                  require("dap").set_breakpoint(vim.fn.input("Breakpoint condition: "))
              end,
              desc = "DAP: Conditional breakpoint" },
            { "<leader>dc", function() require("dap").continue() end,   desc = "DAP: Continue" },
            { "<leader>di", function() require("dap").step_into() end,  desc = "DAP: Step into" },
            { "<leader>do", function() require("dap").step_over() end,  desc = "DAP: Step over" },
            { "<leader>dO", function() require("dap").step_out() end,   desc = "DAP: Step out" },
            { "<leader>dr", function() require("dap").repl.open() end,  desc = "DAP: Open REPL" },
            { "<leader>dl", function() require("dap").run_last() end,   desc = "DAP: Run last" },
            { "<leader>dt", function() require("dap").terminate() end,  desc = "DAP: Terminate" },
        },
    },

    -- Debug UI (auto-opens/closes with debug sessions)
    {
        "rcarriga/nvim-dap-ui",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-neotest/nvim-nio",
        },
        keys = {
            { "<leader>du", function() require("dapui").toggle() end,
              desc = "DAP: Toggle UI" },
            { "<leader>de", function() require("dapui").eval() end,
              mode = { "n", "v" }, desc = "DAP: Eval expression" },
        },
        config = function()
            local dapui = require("dapui")
            local dap   = require("dap")

            dapui.setup()

            -- Auto-open UI when a debug session starts; close when it ends
            dap.listeners.after.event_initialized["dapui_config"]  = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui_config"]  = function() dapui.close() end
            dap.listeners.before.event_exited["dapui_config"]      = function() dapui.close() end
        end,
    },

    -- Inline variable values during debugging
    {
        "theHamsta/nvim-dap-virtual-text",
        dependencies = {
            "mfussenegger/nvim-dap",
            "nvim-treesitter/nvim-treesitter",
        },
        opts = {},
    },
}
