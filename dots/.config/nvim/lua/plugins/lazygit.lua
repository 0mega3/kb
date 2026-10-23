-- --------------------------------------------------------------------------
-- Git Integration: Lazygit
-- Powerful terminal UI for git. Requires 'lazygit' binary (pacman -S lazygit).
-- --------------------------------------------------------------------------

-- nvim v0.8.0
return {
    "kdheepak/lazygit.nvim",
    -- lazy loading lazygit.nvim for telescope functionality is not supported
    lazy = true,
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },
    -- optional for floating window border decoration
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope.nvim",
    },
    -- setting the keybinding for LazyGit with 'keys' is recommended in
    -- order to load the plugin when the command is run for the first time
    keys = {
        { "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
    },

    config = function()
        local ok, telescope = pcall(require, "telescope") -- protection
        if ok then
            telescope.load_extension("lazygit")
        end
    end,
}
