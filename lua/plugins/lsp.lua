
return {
    {
        "neovim/nvim-lspconfig",

        config = function()

            -- ========================================
            -- Diagnostic Configuration
            -- ========================================

            vim.diagnostic.config({
                virtual_text = {
                    spacing = 4,
                    prefix = "●",
                },

                signs = true,
                underline = true,
                update_in_insert = false,
                severity_sort = true,

                float = {
                    border = "rounded",
                    source = true,
                },
            })


            -- ========================================
            -- LSP Capabilities
            -- ========================================

            local capabilities =
                require("cmp_nvim_lsp").default_capabilities()


            -- ========================================
            -- Language Server Configuration
            -- ========================================

            -- C / C++
            vim.lsp.config("clangd", {
                capabilities = capabilities,
            })

            -- Python
            vim.lsp.config("pyright", {
                capabilities = capabilities,
            })

            -- Lua
            vim.lsp.config("lua_ls", {
                capabilities = capabilities,

                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                    },
                },
            })


            -- ========================================
            -- Enable Language Servers
            -- ========================================

            vim.lsp.enable({
                "clangd",
                "pyright",
                "lua_ls",
            })


            -- ========================================
            -- LSP Keybindings
            -- ========================================

            vim.api.nvim_create_autocmd("LspAttach", {
                callback = function(args)

                    local opts = {
                        buffer = args.buf,
                    }

                    -- Go to definition
                    vim.keymap.set("n", "gd",
                        vim.lsp.buf.definition, opts)

                    -- Find references
                    vim.keymap.set("n", "gr",
                        vim.lsp.buf.references, opts)

                    -- Show documentation
                    vim.keymap.set("n", "K",
                        vim.lsp.buf.hover, opts)

                    -- Rename variable
                    vim.keymap.set("n", "<leader>rn",
                        vim.lsp.buf.rename, opts)

                    -- Code actions / fixes
                    vim.keymap.set("n", "<leader>ca",
                        vim.lsp.buf.code_action, opts)

                    -- Show diagnostic details
                    vim.keymap.set("n", "<leader>d",
                        vim.diagnostic.open_float, opts)

                    -- Previous error
                    vim.keymap.set("n", "[d",
                        vim.diagnostic.goto_prev, opts)

                    -- Next error
                    vim.keymap.set("n", "]d",
                        vim.diagnostic.goto_next, opts)

                end,
            })

        end,
    },
}

