return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").setup({
            highlight = { enable = true },
            indent = { enable = true },
        })

        require("nvim-treesitter").install({ -- async
            "c",
            "cpp",
            "make",
            "cmake",
            "doxygen",
            "typescript",
            "tsx",
            "jsdoc",
            "html",
            "css",
            "python",
            "erlang",
            "lua",
            "bash",
            "zsh",
            "json",
            "yaml",
            "markdown",
            "markdown_inline",
            "mermaid",
            "xml",
            "regex",
            "dockerfile",
            "gitignore",
            "xresources",
            "csv",
            "sql",
        })
    end,
}
