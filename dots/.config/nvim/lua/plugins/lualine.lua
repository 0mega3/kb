-- --------------------------------------------------------------------------
-- Lualine: Statusline
-- Provides a fast and customizable statusline.
-- --------------------------------------------------------------------------

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            theme = "gruvbox",
            component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { "branch", "diff" },
            lualine_c = { "filename" },
            lualine_x = { "diagnostics" }, -- Shows LSP errors/warnings
            lualine_y = {
                "progress",
                "filetype", -- Shows file type (cpp, lua, etc.)
                "fileformat", -- Shows [unix] or [dos]
            },
            lualine_z = {
                "location",
                -- Time display
                function()
                    return os.date("%H:%M")
                end,
            },
        },
    },
}
