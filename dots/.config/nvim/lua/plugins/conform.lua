-- --------------------------------------------------------------------------
-- Formatting: Conform.nvim
-- Lightweight formatter that runs external tools (clang-format, prettier).
-- --------------------------------------------------------------------------

return {
    {
        "stevearc/conform.nvim",
        opts = {
            formatters_by_ft = {
                cpp = { "clang-format" },
                typescript = { "prettier" },
                markdown = { "prettier", "injected" },
                mermaid = { "mermaidfmt" },
                erlang = { "erlfmt" },
                lua = { "stylua" },
            },

            formatters = {
                mermaidfmt = {
                    command = "mermaidfmt",
                    args = { "-" },
                    stdin = true,
                },
                stylua = {
                    prepend_args = {
                        "--indent-type",
                        "Spaces",
                        "--indent-width",
                        "4",
                        "--column-width",
                        "80",
                    },
                },
            },

            format_on_save = {
                timeout_ms = 500,
                lsp_format = "fallback",
            },
        },

        keys = {
            {
                "=",
                function()
                    require("conform").format({ mode = "v" })
                end,
                mode = "v",
                desc = "Format selection",
            },
            {
                "==",
                function()
                    require("conform").format({ mode = "n" })
                end,
                mode = "n",
                desc = "Format buffer",
            },
        },
    },
}
