return {
    -- ----------------------------------------------------------------------
    -- Mason: LSP Server Manager
    -- Manages installation of language servers.
    -- ----------------------------------------------------------------------
    {
        "mason-org/mason.nvim",
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗",
                },
            },
        },
    },

    -- ----------------------------------------------------------------------
    -- Mason-Lspconfig: Bridge between Mason and nvim-lspconfig
    -- Automatically installs and configures the specified servers.
    -- ----------------------------------------------------------------------
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = {
            { "mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
        },
        opts = {
            ensure_installed = {
                -- Language servers
                "clangd", -- C++
                "ts_ls", -- (aka typescript-language-server)
                "elp", -- Erlang Language Platform
                "lua_ls", -- Lua
            },
        },
    },

    -- ----------------------------------------------------------------------
    -- Mason Tool Installer
    -- Automatically installs and upgrades third party tools.
    -- ----------------------------------------------------------------------
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "mason-org/mason.nvim" },
        opts = {
            ensure_installed = {
                -- Formatters & Linters
                "clang-format",
                "prettier",
                "stylua",
                -- DAP
                "codelldb", -- C/C++/Rust
                "js-debug-adapter", -- JS/TS
            },
        },
    },

    -- ----------------------------------------------------------------------
    -- LazyDev: Lua-specific Completion Source
    -- Provides proper configuring of LuaLS for editing the Neovim config.
    -- ----------------------------------------------------------------------
    {
        "folke/lazydev.nvim",
        ft = "lua", -- only load on lua files
        opts = {
            library = {
                -- Load types for all lazy plugins (resolves plugin names to paths)
                { path = "lazy.nvim", words = { "LazySpec" } },
                -- Load luvit types when the `vim.uv` word is found (Libuv bindings)
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },

    -- ----------------------------------------------------------------------
    -- Blink.cmp Completion Engine
    -- ----------------------------------------------------------------------
    {
        "saghen/blink.cmp",
        dependencies = {
            -- optional: provides snippets for the snippet source
            "rafamadriz/friendly-snippets",
            -- optional: provides Lua-specific completion source
            "folke/lazydev.nvim",
        },

        -- use a release tag to download pre-built binaries
        version = "1.*",
        -- AND/OR build from source
        -- build = 'cargo build --release',
        -- If you use nix, you can build from source with:
        -- build = 'nix run .#build-plugin',

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            -- 'default' (recommended) for mappings similar to built-in
            -- completions (C-y to accept)
            -- 'super-tab' for mappings similar to vscode (tab to accept)
            -- 'enter' for enter to accept
            -- 'none' for no mappings
            --
            -- All presets have the following mappings:
            -- C-space: Open menu or open docs if already open
            -- C-n/C-p or Up/Down: Select next/previous item
            -- C-e: Hide menu
            -- C-k: Toggle signature help (if signature.enabled = true)
            --
            -- See :h blink-cmp-config-keymap for defining your own keymap
            keymap = { preset = "default" },

            appearance = {
                -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
                -- Adjusts spacing to ensure icons are aligned
                nerd_font_variant = "mono",
            },

            completion = { documentation = { auto_show = true } },

            -- Default list of enabled providers defined so that you can extend it
            -- elsewhere in your config, without redefining it, due to `opts_extend`
            sources = {
                default = { "lazydev", "lsp", "path", "snippets", "buffer" },
                providers = {
                    lazydev = { -- optional
                        name = "LazyDev",
                        module = "lazydev.integrations.blink",
                        -- make lazydev completions top priority (see `:h blink.cmp`)
                        score_offset = 100,
                    },
                },
            },

            -- (Default) Rust fuzzy matcher for typo resistance and
            -- significantly better performance
            -- You may use a lua implementation instead by using
            -- `implementation = "lua"` or fallback to the lua implementation,
            -- when the Rust fuzzy matcher is not available, by using
            -- `implementation = "prefer_rust"`
            --
            -- See the fuzzy documentation for more information
            fuzzy = { implementation = "prefer_rust_with_warning" },
        },
        opts_extend = { "sources.default" },
    },

    -- ----------------------------------------------------------------------
    -- Native LSP Configuration (Neovim 0.11+)
    -- Only override defaults or enable servers.
    -- ----------------------------------------------------------------------
    {
        "neovim/nvim-lspconfig",

        -- LSP configs (see :h lspconfig-all)
        config = function()
            -- Pass blink.cmp capabilities to all LSP servers (full support:
            -- snippets, resolve, etc.)
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            vim.lsp.config("clangd", {
                cmd = { "clangd", "--background-index", "--clang-tidy" },
            })

            -- Enables LSP support for plugins on runtime path (RTP)
            vim.lsp.config("lua_ls", {
                on_init = function(client)
                    if client.workspace_folders then
                        local path = client.workspace_folders[1].name
                        if
                            path ~= vim.fn.stdpath("config")
                            and (
                                vim.uv.fs_stat(path .. "/.luarc.json")
                                or vim.uv.fs_stat(path .. "/.luarc.jsonc")
                            )
                        then
                            return
                        end
                    end

                    client.config.settings.Lua = vim.tbl_deep_extend(
                        "force",
                        client.config.settings.Lua,
                        {
                            runtime = {
                                -- Tell the language server which Lua version
                                -- to use (LuaJIT for Neovim)
                                version = "LuaJIT",
                                -- Tell the language server how to find
                                -- Lua modules (see `:h lua-module-load`)
                                path = {
                                    "lua/?.lua",
                                    "lua/?/init.lua",
                                },
                            },
                            -- Make the server aware of Neovim runtime files
                            workspace = {
                                checkThirdParty = false,
                                library = {
                                    vim.env.VIMRUNTIME,
                                    -- For LSP Settings Type Annotations:
                                    -- https://github.com/neovim/nvim-lspconfig#lsp-settings-type-annotations
                                    vim.api.nvim_get_runtime_file(
                                        "lua/lspconfig",
                                        false
                                    )[1],
                                },
                                -- Or pull in all of 'runtimepath'.
                                -- NOTE: this is a lot slower and will cause issues when working on
                                -- your own configuration.
                                -- See https://github.com/neovim/nvim-lspconfig/issues/3189
                                -- library = vim.api.nvim_get_runtime_file('', true),
                            },
                        }
                    )
                end,
                settings = {
                    Lua = {},
                },
            })

            vim.lsp.enable({ "clangd", "ts_ls", "elp", "lua_ls" })

            -- Glogal diagnostics settings (see :h vim.diagnostic)
            vim.diagnostic.config({
                virtual_text = true,
            })
        end,
    },
}
