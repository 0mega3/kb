-- --------------------------------------------------------------------------
-- Git Integration: Neogit
-- Magit-like interface for git within Neovim.
-- --------------------------------------------------------------------------

return {
    "NeogitOrg/neogit",
    lazy = true,
    -- optional
    dependencies = {
        "sindrets/diffview.nvim",
        "m00qek/baleia.nvim", -- For a custom log pager
        "nvim-telescope/telescope.nvim",
    },
    cmd = "Neogit",
    keys = {
        { "<leader>gg", "<cmd>Neogit<cr>", desc = "Show Neogit UI" },
    },
}
