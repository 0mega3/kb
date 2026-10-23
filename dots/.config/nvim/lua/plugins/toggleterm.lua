-- --------------------------------------------------------------------------
-- Terminal: Toggleterm
-- Manages persistent terminal buffers with flexible layouts.
-- --------------------------------------------------------------------------
return {
    {
        "akinsho/toggleterm.nvim",
        version = "*",
        config = function()
            require("toggleterm").setup()

            -- Normal-mode mappings
            -- config(): ignores all args (no opts)
            -- config(_, opts): _ = plugin spec (unused by convention), opts = settings
            vim.keymap.set(
                "n",
                "<Leader>tt",
                "<cmd>ToggleTerm<CR>",
                { desc = "Toggle terminal" }
            )
            vim.keymap.set(
                "n",
                "<Leader>tf",
                "<cmd>ToggleTerm direction=float<CR>",
                { desc = "Float terminal" }
            )
            vim.keymap.set(
                "n",
                "<Leader>th",
                "<cmd>ToggleTerm direction=horizontal<CR>",
                { desc = "Horizontal terminal" }
            )
            vim.keymap.set(
                "n",
                "<Leader>tv",
                "<cmd>ToggleTerm direction=vertical<CR>",
                { desc = "Vertical terminal" }
            )

            -- Terminal-mode mappings
            -- _G: global table (function accessible from Vimscript)
            -- buffer = 0: current buffer (not false)
            -- wincmd: window command (not Win key)
            function _G.set_terminal_keymaps()
                local opts = { buffer = 0 }
                vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
                vim.keymap.set("t", "jk", [[<C-\><C-n>]], opts)
                vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
                vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
                vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
                vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
                vim.keymap.set("t", "<C-w>", [[<C-\><C-n><C-w>]], opts)
            end

            -- Vim-native
            -- vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")

            -- Lua-native
            vim.api.nvim_create_autocmd("TermOpen", {
                pattern = "term://*",
                callback = function()
                    set_terminal_keymaps()
                end,
            })
        end,
    },
}
