-- --------------------------------------------------------------------------
-- Task Runner: Overseer
-- Manages build tasks, linters, and long-running processes.
-- Custom templates are in lua/overseer/template/user/
-- --------------------------------------------------------------------------

return {
    "stevearc/overseer.nvim",
    opts = {
        task_list = {
            direction = "bottom",
        },
    },
    keys = {
        { "<leader>ob", "<cmd>OverseerRun<CR>", desc = "Run Build Task" },
        { "<leader>ot", "<cmd>OverseerToggle<CR>", desc = "Toggle Task List" },
    },
}
