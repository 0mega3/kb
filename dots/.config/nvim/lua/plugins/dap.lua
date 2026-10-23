-- --------------------------------------------------------------------------
-- Debugging: DAP and DAP UI
-- Debug Adapter Protocol (DAP) client with UI for variables and breakpoints.
-- Note: specific adapter configs (e.g. codelldb for C++, js-debug for TS)
-- are required.
-- --------------------------------------------------------------------------

return {
    {
        "mfussenegger/nvim-dap",
        keys = {
            {
                "<F5>",
                function()
                    require("dap").continue()
                end,
                desc = "Debug: Continue",
            },
            {
                "<F10>",
                function()
                    require("dap").step_over()
                end,
                desc = "Debug: Step Over",
            },
            {
                "<F11>",
                function()
                    require("dap").step_into()
                end,
                desc = "Debug: Step Into",
            },
            {
                "<F12>",
                function()
                    require("dap").terminate()
                end,
                desc = "Debug: Stop",
            },
            {
                "<leader>db",
                function()
                    require("dap").toggle_breakpoint()
                end,
                desc = "Debug: Toggle Breakpoint",
            },
            {
                "<leader>du",
                function()
                    require("dapui").toggle()
                end,
                desc = "Debug: Toggle UI",
            },
        },
        config = function()
            -- C/C++ via codelldb (installed via mason)
            -- codelldb 1.11.0+ supports stdio.
            local dap = require("dap")
            dap.adapters.codelldb = {
                type = "executable",
                -- if not in $PATH: "/absolute/path/to/codelldb"
                command = vim.fn.stdpath("data") .. "/mason/bin/codelldb",
            }
            dap.configurations.cpp = {
                {
                    name = "Launch file",
                    type = "codelldb",
                    request = "launch",
                    program = function()
                        return vim.fn.input(
                            "Path to executable: ",
                            vim.fn.getcwd() .. "/",
                            "file"
                        )
                    end,
                    cwd = "${workspaceFolder}",
                    stopOnEntry = false,
                },
            }
            dap.configurations.c = dap.configurations.cpp

            -- JS/TS via js-debug-adapter (installed via mason)
            -- dapDebugServer.js (recommended) available since v1.77.0.
            dap.adapters["pwa-node"] = {
                type = "server",
                host = "localhost",
                port = "${port}",
                executable = {
                    command = "node",
                    args = {
                        vim.fn.stdpath("data")
                            .. "/mason/packages/js-debug-adapter/js-debug/src/dapDebugServer.js",
                        "${port}",
                    },
                },
            }
            dap.configurations.typescript = {
                {
                    type = "pwa-node",
                    request = "launch",
                    name = "Launch file",
                    program = "${file}",
                    cwd = "${workspaceFolder}",
                    sourceMaps = true, -- TS (default true)
                },
            }
            dap.configurations.javascript = dap.configurations.typescript
        end,
    },
    {
        "rcarriga/nvim-dap-ui",
        dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
        config = function()
            require("dapui").setup()
        end,
    },
    {
        "theHamsta/nvim-dap-virtual-text",
        dependencies = { "mfussenegger/nvim-dap" },
        config = function()
            require("nvim-dap-virtual-text").setup({})
        end,
    },
}
