-- --------------------------------------------------------------------------
-- Global config
-- --------------------------------------------------------------------------

-- LEADER KEY SETTINGS - MUST BE DEFINED BEFORE ANY MAPPINGS!
-- These settings define the prefix keys for custom mappings.
vim.g.mapleader = ","
vim.g.maplocalleader = ","

-- Syntax and filetype
vim.cmd("syntax on")
vim.cmd("filetype plugin indent on")

-- UI
vim.o.number = true -- Show line numbers
vim.o.cursorline = true -- Highlight current line
vim.o.showcmd = true -- Show command in status line
vim.o.showmode = true -- Show mode (INSERT, etc.)
vim.o.colorcolumn = "80" -- Line length marker at 80 chars
-- vim.cmd([[match ErrorMsg '\\%>80v.\\+']])  -- Line length marker

-- Performance
vim.o.synmaxcol = 200 -- Max columns to syntax-highlight

-- Indentation
vim.o.tabstop = 4 -- A tab is 4 spaces
vim.o.softtabstop = 4 -- Insert 4 spaces when tab is pressed
vim.o.shiftwidth = 4 -- An indent is 4 spaces
vim.o.expandtab = true -- Always use spaces instead of tabs
vim.o.shiftround = true -- Round indent to nearest shiftwidth multiple

-- Search
vim.o.hlsearch = true -- Highlight all search matches
vim.o.incsearch = true -- Incremental search

-- Encoding
vim.o.encoding = "utf8" -- UTF-8 to show glyphs

-- Non-printable characters
-- In insert mode: ctrl-vuXXXX (hex) to enter Unicode; ctrl-vu00A0 for nbsp
vim.o.list = true
vim.opt.listchars = { trail = "·", tab = "»·", nbsp = "␣" }

-- Mouse
-- vim.o.mouse = "nv" -- Enable mouse in Normal and Visual modes

-- --------------------------------------------------------------------------
-- Tags
-- --------------------------------------------------------------------------
local tags_base = vim.fn.expand("$HOME") .. "/trunk/arch/proj/tags"
vim.o.tags = table.concat({
    "tags;",
    tags_base .. "/erlang/otp/lib/tags",
    tags_base .. "/c/glibc/tags",
}, ",")

-- --------------------------------------------------------------------------
-- Keymaps: Bufferline Navigation
-- Uses core commands (:bnext/:bd) to drive the bufferline UI.
-- --------------------------------------------------------------------------

vim.keymap.set("n", "<A-Right>", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<A-Left>", ":bprev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>x", ":bd<CR>", { desc = "Close buffer" })

-- --------------------------------------------------------------------------
-- C/C++ specific settings
-- --------------------------------------------------------------------------

vim.o.autoindent = true -- Use indent from previous line
vim.o.smartindent = true -- Recognize C syntax for indentation
local c_cpp_group = vim.api.nvim_create_augroup("c_cpp_group", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
    group = c_cpp_group,
    pattern = { "c", "cpp" },
    callback = function()
        vim.bo.cindent = true -- overrides smartindent (see :h 'cindent')
        -- Fine-tune cindent options
        --   :N  - case labels align with switch
        --   gN  - access specifiers align with class
        --   +N  - continuation lines align with start
        --   iN  - init list align with parent
        --   (N  - unclosed parentheses indent
        --   jN  - lambda formatting (1 = enable)
        vim.bo.cinoptions = ":0,g0,+0,i0,(0,j1"
    end,
})

local cpp_group = vim.api.nvim_create_augroup("cpp_group", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
    group = cpp_group,
    pattern = "cpp",
    callback = function()
        -- gc: visual comment
        vim.bo.commentstring = "// %s"
        -- zo=open, zc=close, zR=open all, zM=close all, za=toggle
        vim.wo.foldmethod = "syntax"
        -- Lua: vim.keymap.set(mode, lhs, rhs, opts) — lhs = trigger, rhs = action
        vim.keymap.set("n", "<Leader>b", function()
            vim.cmd("write")
            -- %:r = current file without extension (see :h 'filename-modifiers')
            vim.cmd(
                "!g++ -std=c++23 -Wall -Wextra -pedantic -o %:r *.cpp && ./%:r"
            )
        end, { buffer = true, desc = "Build and run C++" })
    end,
})
