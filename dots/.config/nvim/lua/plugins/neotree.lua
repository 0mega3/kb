-- --------------------------------------------------------------------------
-- File Explorer: Neo-tree
-- Modern file tree with git integration and icons.
-- --------------------------------------------------------------------------

return {
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
            "nvim-tree/nvim-web-devicons", -- optional, but recommended
        },
        lazy = false, -- neo-tree will lazily load itself
        config = function()
            vim.keymap.set(
                "n",
                "<C-n>",
                ":Neotree toggle<CR>",
                { desc = "Toggle Neo-tree" }
            )
            vim.keymap.set(
                "n",
                "<Leader>n",
                ":Neotree reveal<CR>",
                { desc = "Reveal current file in Neo-tree" }
            )
        end,
    },
}
