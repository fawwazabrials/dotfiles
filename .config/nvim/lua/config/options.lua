vim.g.mapleader = " "         -- Space starts your own shortcuts

vim.o.number = true           -- show line numbers
-- vim.o.relativenumber = true   -- count from the cursor, so 5j is easy to aim

vim.o.expandtab = true        -- Tab inserts spaces
vim.o.shiftwidth = 2          -- indent by 2
vim.o.tabstop = 2             -- show a tab as 2 wide

vim.o.ignorecase = true       -- search ignores case
vim.o.smartcase = true        -- unless you type a capital

vim.o.scrolloff = 8           -- keep 8 lines visible around the cursor
vim.o.signcolumn = "yes"      -- left column for error and Git marks
vim.o.splitright = true       -- new splits open right
vim.o.splitbelow = true       -- and below
vim.o.winbar = "%=%m %f"      -- file name at the top right

vim.o.clipboard = "unnamedplus" -- share the system clipboard
vim.o.undofile = true           -- keep undo history after closing
