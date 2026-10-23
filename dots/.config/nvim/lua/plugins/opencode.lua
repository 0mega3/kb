-- --------------------------------------------------------------------------
-- AI Agent: OpenCode Bridge
-- Connects Neovim to the OpenCode CLI.
-- --------------------------------------------------------------------------

return {
    "sudo-tee/opencode.nvim",
    dependencies = {
        "nvim-telescope/telescope.nvim",
        "saghen/blink.cmp",
        {
            "MeanderingProgrammer/render-markdown.nvim",
            opts = {
                anti_conceal = { enabled = false },
                file_types = { "markdown", "opencode_output" },
            },
            ft = { "markdown", "opencode_output" },
        },
    },
    opts = {},
}
