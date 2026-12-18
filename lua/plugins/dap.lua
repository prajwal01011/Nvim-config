

return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "julianolf/nvim-dap-lldb",
        },

        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            dap.providers.configs["dap.launch.json"] = nil

            require("dap-lldb").setup({
                configurations = {
                    cpp = {
                        {
                            name = "Debug Current Project",
                            type = "lldb",
                            request = "launch",

                            program = function()
                                -- Find project root using Makefile
                                local project_dir =
                                    vim.fs.root(0, "Makefile")

                                if not project_dir then
                                    error("Makefile not found!")
                                end

                                local project_name =
                                    vim.fn.fnamemodify(
                                        project_dir, ":t"
                                    )

                                -- Build project
                                local output = vim.fn.system({
                                    "make",
                                    "-C",
                                    project_dir,
                                    "clean",
                                })

                                if vim.v.shell_error ~= 0 then
                                    error("Clean failed:\n" .. output)
                                end

                                output = vim.fn.system({
                                    "make",
                                    "-C",
                                    project_dir,
                                    "BUILD_MODE=DEBUG",
                                })

                                if vim.v.shell_error ~= 0 then
                                    error("Build failed:\n" .. output)
                                end

                                return project_dir .. "/" .. project_name
                            end,

                            cwd = function()
                                return vim.fs.root(0, "Makefile")
                            end,

                            stopOnEntry = false,

                            env = {
                                __NV_PRIME_RENDER_OFFLOAD = "1",
                                __GLX_VENDOR_LIBRARY_NAME = "nvidia",
                            },

                            args = {},
                        },
                    },
                },
            })

            dapui.setup()

            dap.listeners.after.event_initialized["dapui"] =
                function()
                    dapui.open()
                end

            dap.listeners.before.event_terminated["dapui"] =
                function()
                    dapui.close()
                end

            dap.listeners.before.event_exited["dapui"] =
                function()
                    dapui.close()
                end

            -- Debugging keymaps
            vim.keymap.set("n", "<F5>", dap.continue)
            vim.keymap.set("n", "<F9>", dap.toggle_breakpoint)
            vim.keymap.set("n", "<F10>", dap.step_over)
            vim.keymap.set("n", "<F11>", dap.step_into)
            vim.keymap.set("n", "<F12>", dap.step_out)

            vim.keymap.set("n", "<leader>du", dapui.toggle)
        end,
    },
}

