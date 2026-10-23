-- --------------------------------------------------------------------------
-- Bufferline: Tabline / Buffer List
-- Shows open buffers and allows switching.
-- --------------------------------------------------------------------------

return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            mode = "buffers", -- Show buffers, not tabs
            numbers = "none", -- Show buffer numbers (1, 2, 3...)
            separator_style = "thin", -- Minimal separators
            show_buffer_icons = true,
            show_buffer_close_icons = false,
            show_close_icon = false,
            diagnostics = "nvim_lsp", -- Show LSP errors on buffers
            always_show_bufferline = true,

            -- Ignore buffers with no name
            custom_filter = function(buf_number)
                local buf_name = vim.api.nvim_buf_get_name(buf_number)
                if buf_name == "" then
                    return false -- don't show
                end
                return true
            end,
        },
    },
}
