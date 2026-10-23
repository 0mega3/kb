-- ---------------------------------------------------------------------------
-- Window Management: Maximizer
-- Toggle maximize/restore for the current window.
-- ---------------------------------------------------------------------------

return {
    "0x00-ketsu/maximizer.nvim",
    opts = {}, -- Initialize the plugin to store window state
    keys = {
        {
            "<F3>",
            "<cmd>lua require('maximizer').toggle()<CR>",
            desc = "Toggle maximize (vim-maximizer)",
        },
        {
            "mt",
            "<cmd>lua require('maximizer').toggle()<CR>",
            desc = "Toggle maximize",
        },
        {
            "mm",
            "<cmd>lua require('maximizer').maximize()<CR>",
            desc = "Maximize window",
        },
        {
            "mr",
            "<cmd>lua require('maximizer').restore()<CR>",
            desc = "Restore window",
        },
    },
}
